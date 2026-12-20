# One Dockerfile for every machine. The base image is chosen at build time:
#   - Mac / laptop dev:  ros:humble                       (official image)
#   - Jetson:            a dustynv/ros:humble-... tag that matches the host's L4T/JetPack
# See docker/README.md for how to pick the tag.
ARG BASE_IMAGE=ros:humble
FROM ${BASE_IMAGE}

ARG ROS_DISTRO=humble
# Install opencv from pip? 1 on laptops, 0 on Jetsons (use the CUDA OpenCV that ships with the Jetson image)
ARG PIP_OPENCV=1

ENV DEBIAN_FRONTEND=noninteractive \
    ROS_DISTRO=${ROS_DISTRO} \
    ROBOSUB_ROOT=/home/inspiration/robosub_2026 \
    PYTHONPATH=/home/inspiration/robosub_2026 \
    PYTHONUNBUFFERED=1

RUN apt-get update && apt-get install -y --no-install-recommends \
      build-essential python3-dev python3-pip git jq screen lsb-release \
      usbutils udev libusb-1.0-0 \
    && rm -rf /var/lib/apt/lists/*

# MAVROS (Pixhawk bridge). Not every base image can install it via apt,
# so a failure here is reported but does not stop the build.
RUN apt-get update && ( apt-get install -y --no-install-recommends \
      ros-${ROS_DISTRO}-mavros ros-${ROS_DISTRO}-mavros-extras \
    || echo "WARNING: mavros not installable via apt on this base image; build it from source" ) \
    && rm -rf /var/lib/apt/lists/*

COPY docker/requirements.txt /tmp/requirements.txt
RUN pip3 install --no-cache-dir -r /tmp/requirements.txt \
    && if [ "${PIP_OPENCV}" = "1" ]; then pip3 install --no-cache-dir opencv-python-headless; fi

COPY docker/entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# The repo is copied in for standalone use; compose mounts your working copy over this path for live editing.
COPY . ${ROBOSUB_ROOT}
WORKDIR ${ROBOSUB_ROOT}

ENTRYPOINT ["/entrypoint.sh"]
CMD ["bash"]
