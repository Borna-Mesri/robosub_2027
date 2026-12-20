# Docker environments

One Dockerfile, three ways to build it:

| Where | Command |
|---|---|
| Mac / laptop (no hardware) | `docker compose -f docker/compose.dev.yml up -d --build` |
| Graey | `docker compose --env-file docker/env/graey.env -f docker/compose.jetson.yml up -d --build` |
| Onyx | `docker compose --env-file docker/env/onyx.env -f docker/compose.jetson.yml up -d --build` |

Then open a shell: `... exec dev bash` (laptop) or `... exec auv bash` (Jetson).

## Choosing BASE_IMAGE for a Jetson
1. On the sub: `cat /etc/nv_tegra_release` -> note the release, e.g. `R35 (release), REVISION: 4.1` = L4T r35.4.1.
2. Pick a `dustynv/ros:humble-ros-base-l4t-rXX.Y.Z` tag with the same rXX (ideally the same rXX.Y.Z) from Docker Hub.
3. Put it in `docker/env/<sub>.env`.
An image built for a newer L4T major (e.g. r36) will not work with the GPU on an older host (r35).
