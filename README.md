# Demo: Migrating from Compose to Kubernetes spec

Demo repo for migrating from the Compose to Kubernetes specs using Podman.

## Steps

1. Ensure all project dependencies are installed.

   ```shell
   make init
   ```

1. Optionally choose a specific an example from `submodules/awesome-compose`:

   ```shell
   export COMPOSE_FILE="submodules/awesome-compose/portainer/compose.yaml"
   ```

   or try the default described in the `Makefile`.

1. Create and start the entire stack or some of its services.

   ```shell
   make compose-up
   ```

   **NOTE:** May examples assume `docker` with root privileges. This may result in permissions errors, disallowed port ranges, etc. since we are using a rootless `podman` installation.

1. Generate a Kubernetes spec and write the result to `./output`.

   ```shell
   make kube-generate
   ```

1. Tear down the entire stack.

   ```shell
   make compose-down
   ```

1. Clean up the project.

   ```shell
   make clean
   ```

## Resources

* [GitHub: awesome-compose](https://github.com/docker/awesome-compose.git)
* [Moving from docker-compose to Podman pods](https://www.redhat.com/en/blog/compose-podman-pods)
