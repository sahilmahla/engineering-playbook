.PHONY: help fmt lint test build scan check

help: ## Show available targets
	@grep -E '^[a-zA-Z_-]+:.*?## ' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  %-10s %s\n", $$1, $$2}'

fmt: ## Format code (uncomment stack lines)
	@echo "TODO: configure formatter for this service"
	# gofmt -w .
	# uv run ruff format .

lint: ## Lint code (uncomment stack lines)
	@echo "TODO: configure linter for this service"
	# go vet ./...
	# uv run ruff check .

test: ## Run tests (uncomment stack lines)
	@echo "TODO: configure tests for this service"
	# go test -race ./...
	# uv run pytest

build: ## Build artifact (uncomment stack lines)
	@echo "TODO: configure build for this service"
	# go build -o bin/service ./cmd/service

scan: ## Run local secret & script scan
	@~/Developer/shared/scripts/security-scan.sh .

check: lint test build scan ## Run standard verification checks
