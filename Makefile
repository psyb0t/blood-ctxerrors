.DEFAULT_GOAL := help

DEV_IMAGE := blood-ctxerrors-dev
DOCS_IMAGE := blood-ctxerrors-docs
DOCS_TOOLS_IMAGE := blood-ctxerrors-docs-tools
UID := $(shell id -u)
GID := $(shell id -g)
DEV_RUN := docker run --rm --init --network none --user $(UID):$(GID) \
	--cap-drop ALL --security-opt no-new-privileges -e HOME=/tmp \
	-v "$(CURDIR):/work" -w /work $(DEV_IMAGE)

DEV_BLOOD := $(DEV_RUN) bash -ec 'cp -R "$$BLOOD_PKG_CACHE" /tmp/blood-pkgs; \
	export BLOOD_PKG_CACHE=/tmp/blood-pkgs; exec blood --frozen "$$@"' blood

.PHONY: help dev-image check lint test build example sec docs-tools docs-lock docs-image docs-build docs-audit version check-release-tag

help: ## List supported operations
	@awk 'BEGIN {FS = ":.*## "}; /^[a-zA-Z0-9_.-]+:.*## / {printf "%-16s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

dev-image: ## Build the pinned Blood development image
	docker build --target dev -f Dockerfile.dev -t $(DEV_IMAGE) .

check: dev-image ## Type-check the library and example
	$(DEV_BLOOD) check

lint: dev-image ## Lint the Blood workspace
	$(DEV_BLOOD) lint
	$(DEV_RUN) actionlint .github/workflows/*.yml

test: dev-image ## Run the tests on both Blood engines
	$(DEV_BLOOD) test ctxerrors/src/report_tests.blood --engine vm
	$(DEV_BLOOD) test --engine native

build: dev-image ## Build the database adapter example
	mkdir -p .build
	$(DEV_BLOOD) build database_example.main -o .build/database-example

example: build ## Run the database adapter example
	$(DEV_RUN) .build/database-example

sec: dev-image ## Scan source for secrets and write sec.sarif
	$(DEV_RUN) python3 scripts/security.py

docs-tools: ## Build the pinned documentation toolchain
	docker build --target docs-tools -f Dockerfile.dev -t $(DOCS_TOOLS_IMAGE) .

docs-lock: docs-tools ## Refresh the documentation dependency lockfile
	docker run --rm --init --user $(UID):$(GID) -e HOME=/tmp -e COREPACK_HOME=/tmp/corepack \
		--cap-drop ALL --security-opt no-new-privileges -v "$(CURDIR)/website:/site" \
		-w /site $(DOCS_TOOLS_IMAGE) pnpm install --lockfile-only --ignore-scripts

docs-image: ## Install frozen documentation dependencies
	docker build --target docs -f Dockerfile.dev -t $(DOCS_IMAGE) .

docs-build: docs-image ## Build Docusaurus and its Markdown indexes
	docker run --rm --init --network none --user $(UID):$(GID) \
		--cap-drop ALL --security-opt no-new-privileges -e HOME=/tmp \
		-v "$(CURDIR):/work" -w /work $(DOCS_IMAGE) python3 scripts/build-docs.py

docs-audit: docs-image ## Audit the documentation dependencies
	docker run --rm --cap-drop ALL --security-opt no-new-privileges $(DOCS_IMAGE) \
		sh -ec 'cd /opt/docs-deps && pnpm audit --audit-level high'

export V RELEASE_TAG
version: ## Read or update the package version with V=X.Y.Z
	@bash scripts/version.sh

check-release-tag: ## Check that the release tag matches the package version
	@bash scripts/version.sh --check-tag
