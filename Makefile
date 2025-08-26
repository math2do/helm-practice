RELEASE_NAME := practice-release
CHART_DIR := ./
NAMESPACE := practice
DEBUG_FILE := ./debug.yaml
DASHBOARD_PORT := 8443
POSTGRES_PORT := 5432
REDIS_PORT := 6379

.PHONY: install uninstall list upgrade update debug dashboard postgres redis help

default: help

install:
	helm install $(RELEASE_NAME) $(CHART_DIR) -n $(NAMESPACE) --create-namespace

list:
	helm list -A

upgrade:
	helm upgrade $(RELEASE_NAME) $(CHART_DIR) -n $(NAMESPACE)

uninstall:
	helm uninstall $(RELEASE_NAME) -n $(NAMESPACE)
	kubectl delete namespace $(NAMESPACE) || true

update:
	helm dependency update

debug:
	helm install --debug --dry-run $(RELEASE_NAME) $(CHART_DIR) > $(DEBUG_FILE)

dashboard:
	kubectl -n $(NAMESPACE) port-forward svc/$(RELEASE_NAME)-kong-proxy $(DASHBOARD_PORT):443

postgres:
	kubectl -n $(NAMESPACE) port-forward svc/$(RELEASE_NAME)-postgres $(POSTGRES_PORT):$(POSTGRES_PORT)

redis:
	kubectl -n $(NAMESPACE) port-forward svc/$(RELEASE_NAME)-redis $(REDIS_PORT):$(REDIS_PORT)

help:
	@echo "Available commands:"
	@echo "  install   - Install the Helm chart with namespace creation"
	@echo "  list      - List all Helm releases across all namespaces"
	@echo "  upgrade   - Upgrade the Helm release with latest chart changes"
	@echo "  uninstall - Uninstall the Helm release and delete the namespace"
	@echo "  update    - Update the dependencies"
	@echo "  debug     - Perform a dry-run install with debug output saved to $(DEBUG_FILE)"
	@echo "  dashboard - Exposes dashboard UI in port $(DASHBOARD_PORT)"
	@echo "  postgres  - Exposes postgres service in port $(POSTGRES_PORT)"
	@echo "  redis     - Exposes redis service in port $(REDIS_PORT)"
	@echo "  help      - Show this help message"