#!/usr/bin/env bash
set -e
if [ -f "/opt/ros/${ROS_DISTRO}/setup.bash" ]; then
  source "/opt/ros/${ROS_DISTRO}/setup.bash"
fi
echo "ROS_DISTRO=${ROS_DISTRO}  SUB=${SUB:-unset}  host=$(hostname)"
exec "$@"
