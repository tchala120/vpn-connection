.PHONY: help ## Show available make commands
help:
	@echo "VPN Connection"
	@echo "Available commands:"
	@grep -E '^.PHONY:\s+[^#]*(##.*)?' $(MAKEFILE_LIST) | sort | cut -d ':' -f 2 | awk 'BEGIN {FS = "##"}; {printf "\033[36m%-30s\033[0m %s\n", $$1, $$2}'

.PHONY: connect ## Establish a VPN connection
connect:
	@chmod +x ./scripts/connect.sh && ./scripts/connect.sh

.PHONY: disconnect ## Terminate the active VPN connection
disconnect:
	@chmod +x ./scripts/disconnect.sh && ./scripts/disconnect.sh

.PHONY: toggle ## Toggle VPN connection on or off
toggle:
	@chmod +x ./scripts/toggle.sh && ./scripts/toggle.sh

.PHONY: status ## Check the current VPN connection status
status:
	@chmod +x ./scripts/status.sh && ./scripts/status.sh
