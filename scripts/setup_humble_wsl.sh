#!/usr/bin/env bash
set -euo pipefail

TARGET_USER="${TARGET_USER:-su1feng}"
TARGET_UID="${TARGET_UID:-1000}"
UBUNTU_MIRROR="${UBUNTU_MIRROR:-https://mirrors.aliyun.com/ubuntu}"
ROS2_MIRROR="${ROS2_MIRROR:-https://mirrors.tuna.tsinghua.edu.cn/ros2/ubuntu}"
ROSDISTRO_INDEX_URL="${ROSDISTRO_INDEX_URL:-https://mirrors.tuna.tsinghua.edu.cn/rosdistro/index-v4.yaml}"
ROSDEP_RAW_MIRROR="${ROSDEP_RAW_MIRROR:-https://mirrors.tuna.tsinghua.edu.cn/github-raw/ros/rosdistro/master}"

apt_direct() {
  env -u http_proxy -u https_proxy -u HTTP_PROXY -u HTTPS_PROXY apt-get "$@"
}

if [ "$(id -u)" -ne 0 ]; then
  echo "请以 root 运行：wsl.exe -d Ubuntu-22.04 -u root -- bash -s < setup_humble_wsl.sh" >&2
  exit 1
fi

. /etc/os-release
if [ "${VERSION_CODENAME}" != "jammy" ]; then
  echo "ROS 2 Humble 二进制包需要 Ubuntu 22.04 (jammy)，当前为 ${VERSION_CODENAME}" >&2
  exit 1
fi

if ! id "${TARGET_USER}" >/dev/null 2>&1; then
  useradd -m -u "${TARGET_UID}" -s /bin/bash -G sudo,adm,dialout,video "${TARGET_USER}"
  passwd -l "${TARGET_USER}" >/dev/null
fi

cat > /etc/wsl.conf <<EOF
[boot]
systemd=true

[user]
default=${TARGET_USER}
EOF

export DEBIAN_FRONTEND=noninteractive
if [ ! -f /etc/apt/sources.list.orig ]; then
  cp /etc/apt/sources.list /etc/apt/sources.list.orig
fi
cat > /etc/apt/sources.list <<EOF
deb ${UBUNTU_MIRROR} jammy main restricted universe multiverse
deb ${UBUNTU_MIRROR} jammy-updates main restricted universe multiverse
deb ${UBUNTU_MIRROR} jammy-backports main restricted universe multiverse
deb ${UBUNTU_MIRROR} jammy-security main restricted universe multiverse
EOF

apt_direct update
apt_direct install -y locales curl gnupg lsb-release ca-certificates
locale-gen en_US.UTF-8 zh_CN.UTF-8
update-locale LANG=en_US.UTF-8

if [ ! -s /usr/share/keyrings/ros-archive-keyring.gpg ]; then
  curl -fsSL --retry 5 --retry-all-errors --retry-delay 2 \
    https://raw.githubusercontent.com/ros/rosdistro/master/ros.key \
    -o /usr/share/keyrings/ros-archive-keyring.gpg
fi
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/ros-archive-keyring.gpg] ${ROS2_MIRROR} jammy main" > /etc/apt/sources.list.d/ros2.list

apt_direct update
apt_direct upgrade -y
apt_direct install -y \
  ros-humble-desktop \
  ros-dev-tools \
  python3-rosdep \
  python3-colcon-common-extensions \
  python3-vcstool \
  build-essential cmake git gdb clang-format \
  ros-humble-rmw-cyclonedds-cpp \
  ros-humble-behaviortree-cpp \
  ros-humble-navigation2 \
  ros-humble-nav2-bringup \
  ros-humble-turtlebot3-gazebo \
  ros-humble-moveit \
  ros-humble-ros2-control \
  ros-humble-ros2-controllers \
  ros-humble-gazebo-ros-pkgs \
  ros-humble-ros-gz \
  ros-humble-ign-ros2-control \
  ros-humble-pinocchio \
  ros-humble-xacro \
  ros-humble-diagnostic-updater \
  ros-humble-rqt-common-plugins

if [ ! -f /etc/ros/rosdep/sources.list.d/20-default.list ]; then
  rosdep init
fi
sed -i "s#https://raw.githubusercontent.com/ros/rosdistro/master#${ROSDEP_RAW_MIRROR}#g" /etc/ros/rosdep/sources.list.d/20-default.list
sed -i "/releases\/fuerte.yaml/d" /etc/ros/rosdep/sources.list.d/20-default.list

BASHRC="/home/${TARGET_USER}/.bashrc"
grep -q "/opt/ros/humble/setup.bash" "${BASHRC}" || cat >> "${BASHRC}" <<EOF

source /opt/ros/humble/setup.bash
export ROS_DOMAIN_ID=0
export TURTLEBOT3_MODEL=waffle
[ -f /usr/share/colcon_argcomplete/hook/colcon-argcomplete.bash ] && source /usr/share/colcon_argcomplete/hook/colcon-argcomplete.bash
EOF
grep -q "ROSDISTRO_INDEX_URL" "${BASHRC}" || echo "export ROSDISTRO_INDEX_URL=${ROSDISTRO_INDEX_URL}" >> "${BASHRC}"
chown "${TARGET_USER}:${TARGET_USER}" "${BASHRC}"

sudo -u "${TARGET_USER}" -H env ROSDISTRO_INDEX_URL="${ROSDISTRO_INDEX_URL}" rosdep update

echo "ROS 2 Humble 安装完成"
