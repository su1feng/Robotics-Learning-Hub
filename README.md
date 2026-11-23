# Robotics Learning Hub

为机器人软件工程师（系统与应用软件方向）求职准备的学习目录：7 周（2026-11-23 至 2027-01-09），用 ROS 2 Humble 把泳池清洁机器人上做过的架构用标准组件重做一遍，并补上 ros2_control、MoveIt 2、Nav2、物理仿真、测试与 CI 这些空白。

## 仓库说明

- 本仓库收录学习计划、实践笔记、阅读路线和 WSL 环境安装脚本。
- 本地使用的 10 个上游仓库仅用于阅读与运行，已通过 `.gitignore` 排除，不会提交到本仓库。
- 上游项目的代码和文档归各自项目所有，使用时请遵循其许可证；本仓库原创内容采用 [MIT License](LICENSE)。

## 文档

| 文档 | 内容 |
|---|---|
| [PLAN.md](PLAN.md) | 学习计划：7 周日程（细到每天）、各仓库阅读顺序与练习、作品场景、时间控制、仓库选型记录 |
| [已有经验.md](已有经验.md) | 已有技术栈和泳池机器人项目，以及它们和 ROS 2 标准做法的对照表 |
| [第1周_ROS2迁移与Panthera.md](第1周_ROS2迁移与Panthera.md) | 第 1 周按天的练习和验收 |
| [学习路线图.md](学习路线图.md) | 早期 8 周版本，已被 PLAN.md 取代 |

## 仓库

学习时在本地使用以下 10 个仓库，并保持官方原样，自己的作品放在单独仓库中开发。除 Panthera 和宇树三件套外，其余使用浅克隆（`--depth 1`）。这些上游仓库不包含在本仓库的 Git 提交中。

| 优先级 | 目录 | 公司/组织 | 分支 | 是干什么的 | 用在哪 |
|---|---|---|---|---|---|
| 主线 | `Panthera-HT_ROS2` | 高擎机电 | `humble` | 六轴机械臂的 ROS 2 软件包：MoveIt 2、ros2_control、Gazebo Sim | 第 1～2 周 |
| 伴读 | `ros2_control_demos` | ros-controls（官方） | `humble` | ros2_control 官方示例（`example_1`～`example_15`） | 第 1～2 周 |
| 主线 | `navigation2` | Nav2 社区 | `humble` | ROS 2 移动机器人导航框架，含 Lifecycle Manager、BT Navigator、各类任务服务器 | 第 4 周 |
| 主线 | `opennav_docking` | Open Navigation | `humble` | Nav2 的自动回充对接 | 第 4 周 |
| 主线 | `opennav_coverage` | Open Navigation | `humble` | Nav2 的全覆盖任务（清扫式路径） | 第 4 周 |
| 主线 | `unitree_sdk2` | 宇树科技 | `main` | C++ SDK，基于 DDS 的高层 Client 与底层控制 | 第 5 周 |
| 主线 | `unitree_mujoco` | 宇树科技 | `main` | MuJoCo 仿真器，只支持底层消息（LowCmd/LowState） | 第 5 周 |
| 主线 | `unitree_ros2` | 宇树科技 | `master` | 宇树消息的 ROS 2 封装与示例 | 第 5 周 |
| 加分 | `ros-mcp-server` | robotmcp（开源社区） | `main` | 通过 rosbridge 让大模型以 MCP 工具的形式操作 ROS | 第 6 周 |
| 阅读 | `AimRT` | 智元机器人 | `main` | 智元自研的 C++ 机器人运行时框架，插件化通信后端 | 第 7 周 |

为什么选这些、删掉了哪些，见 [PLAN.md 附录](PLAN.md#附录仓库选型记录github-调研2026-11-23)。

## 环境

- WSL `Ubuntu-22.04` + ROS 2 Humble，安装脚本：`scripts/setup_humble_wsl.sh`。
- 练习工作空间 `~/ros2_ws`，Panthera 工作空间 `~/Panthera-HT_ROS2`（见第 1 周计划）。
