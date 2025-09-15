# Makefile

# Silence any make output to avoid interfere with manifests apply.
MAKEFLAGS += -s

# General variables:
COMPOSE_FILE ?= "submodules/awesome-compose/nginx-golang-postgres/compose.yaml"
PODMAN_PROJECT_NAME ?= demo

# ---------------------------------------------------------
# Utility targets
# ---------------------------------------------------------

.PHONY: .confirm_clean
.confirm_clean:
	@echo "NOTE: Deleting generated K8s YAML in ./output cannot not be undone."
	@echo -n "Are you sure? [y/N] " && read ans && [ $${ans:-N} = y ]
	rm -f ./output/*.yml

# ---------------------------------------------------------
# General targets
# ---------------------------------------------------------

default: help

.PHONY: help
help: # Show help for each of the Makefile recipes.
	@grep -E '^[a-zA-Z0-9 -/]+:.*#'  Makefile | sort | while read -r l; do printf "\033[1;32m$$(echo $$l | cut -f 1 -d':')\033[00m:$$(echo $$l | cut -f 2- -d'#')\n"; done
 
.PHONY: init
init: # Describe how to initialize the project.
	@echo "NOTE: Manually ensure 'podman' and 'podman-compose' system packages are installed."
	dnf list --installed podman*
	@echo ">>> Testing Podman installation with 'hello-world'"
	podman run hello-world
	@echo "NOTE: If an error occurs see https://github.com/containers/podman/blob/main/docs/tutorials/rootless_tutorial.md."

.PHONY: compose-up
compose-up: # Create and start the entire stack or some of its services.
	@echo ">>> Creating and starting the entire stack or some of its services"
	podman compose -f $(COMPOSE_FILE) --project-name $(PODMAN_PROJECT_NAME) up --detach

.PHONY: compose-down
compose-down: # Tear down the entire stack.
	@echo ">>> Tearing down the entire stack"
	podman compose -f $(COMPOSE_FILE) --project-name $(PODMAN_PROJECT_NAME) down
	@echo ">>> Removing all related local volumes"
	podman volume rm $$(podman volume ls --filter name="$(PODMAN_PROJECT_NAME)_*" --format "{{.Name}}")

.PHONY: kube-generate
kube-generate: # Generate K8s spec from created/started stack.
	@echo ">>> Generating a K8s pod spec from created/started stack and writing to ./output"
	podman kube generate $(PODMAN_PROJECT_NAME) > output/$(PODMAN_PROJECT_NAME).yml

.PHONY: clean
clean: | .confirm_clean # Cleans up the project.

