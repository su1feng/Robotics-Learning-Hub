# 第 1 周：ROS 2 迁移与 Panthera 启动（11/23–11/28）

总计划见 [PLAN.md](PLAN.md)，已有基础见 [已有经验.md](已有经验.md)。

## 本周目标

已有 ROS 1、C++17 和 BehaviorTree.CPP v4 经验，所以 ROS 2 迁移压缩到 3 天，只学和 ROS 1 不同的部分；后 3 天编译并启动 Panthera。

- 在 Ubuntu 22.04 中用 ROS 2 Humble 写 C++ 节点。
- 掌握 ROS 1 到 ROS 2 的主要变化：DDS 发现、QoS、Executor、Lifecycle、Component、参数、Python launch、TF2、rosbag2。
- 搞清楚行为树节点怎么调用 ROS 2 Action，并读懂 Nav2 的行为树。
- 编译 Panthera，跑通 MoveIt 和 Gazebo Sim 仿真。

## 环境

| 项目 | 内容 |
|---|---|
| WSL 发行版 | `Ubuntu-22.04`，与原来的 `Ubuntu-24.04` 并存 |
| 进入方式 | Windows 终端执行 `wsl -d Ubuntu-22.04` |
| ROS | ROS 2 Humble，`~/.bashrc` 已自动 source |
| 练习工作空间 | `~/ros2_ws` |
| Panthera 工作空间 | `~/Panthera-HT_ROS2` |
| 安装脚本 | `scripts/setup_humble_wsl.sh` |

首次使用前设置 Ubuntu 22.04 用户密码，用于后续 `sudo`：

```powershell
wsl -d Ubuntu-22.04 -u root passwd su1feng
```

## Day 1：命令行、C++ 节点、接口与 launch

ROS 1 → ROS 2 对照，重点看差异：

- 没有 `roscore`，节点靠 DDS 自动发现，用 `ROS_DOMAIN_ID` 隔离。
- `colcon` + `ament_cmake` 替代 `catkin`；`rclcpp_action` 替代 `actionlib`。
- 参数归属于节点，必须先声明，可以注册参数回调。
- launch 改用 Python 编写：`Node`、`DeclareLaunchArgument`、`IncludeLaunchDescription`、命名空间和重映射。

快速过一遍命令行：

```bash
ros2 run demo_nodes_cpp talker
ros2 run demo_nodes_cpp listener
ros2 topic list
ros2 topic info /chatter -v
ros2 doctor
```

练习：在 `~/ros2_ws/src` 中创建 `learning_interfaces` 和 `learning_cpp` 两个包。

- 自定义 `RobotTask.action`：目标为任务名，反馈为进度，结果为成功标志和错误码。
- 实现任务 Action Server：支持执行、反馈、取消和超时。
- 实现命令行 Action Client。
- 编写 launch 文件和参数 YAML。

验收：

- 能说明 ROS 1 Master 与 ROS 2 DDS 发现机制的差异。
- 执行中的任务可以被取消，服务端正确返回取消结果。
- 修改 YAML 参数后，不用重新编译就能改变任务耗时。

## Day 2：Executor、QoS、Lifecycle、Component、TF2 与 rosbag2

这一天是 ROS 2 最大的新增内容，要学透。

学习内容：

- `SingleThreadedExecutor`、`MultiThreadedExecutor`、Callback Group。
- QoS：Reliable/Best Effort、Volatile/Transient Local、History Depth、Deadline、Liveliness。
- Lifecycle Node：unconfigured、inactive、active、finalized，以及出错时的状态转移。对照泳池机器人中 `RobotComponent` 的 init/update/destroy。
- Component 与进程内通信。
- TF2 静态变换、动态变换和坐标查询。
- rosbag2 录制、回放和查看信息。

练习：

- 构造一个阻塞的服务回调，观察单线程 Executor 卡住；再用 MultiThreadedExecutor 加互斥 Callback Group 修复。
- 让发布端和订阅端使用不兼容的 QoS，观察无法通信；再改成兼容配置。
- 把任务服务端改成 Lifecycle Node，只有 active 状态才接收任务。
- 录制任务话题并回放。

验收：

- 能解释 ROS 2 中回调死锁和 QoS 不兼容的排查方法。
- 能用 `ros2 lifecycle` 切换节点状态。
- 能说清 LifecycleNode 比自研组件生命周期多了什么（标准状态机、外部可管理、和 launch 的集成），少了什么。

## Day 3：行为树接入 ROS 2 与 Nav2（半天）+ ros2_control 概念（半天）

BT.CPP v4 本身已经熟悉，跳过基础节点类型，只看 ROS 2 集成部分。

上午：

- Nav2 的 BT Navigator、行为树 XML 和插件节点。注意：Humble 中 Nav2 用的是 BehaviorTree.CPP v3，自己的新项目用 v4。整理一份 v3 与 v4 的差异清单（`AsyncActionNode` 改名为 `ThreadedAction`，`SequenceStar` 改名为 `SequenceWithMemory`，新增脚本语言和 `_skipIf` 等前置条件，XML 需要声明 `BTCPP_format="4"`）。
- 用 v4 写一个 `StatefulActionNode`，调用 Day 1 的任务 Action，处理成功、失败、取消和超时；行为树被 halt 时要取消正在执行的 Action。

```bash
ros2 launch nav2_bringup tb3_simulation_launch.py headless:=False
```

- 在 RViz 中设置初始位姿并发送导航目标；读 Nav2 默认导航行为树 XML，画出重规划、恢复和失败路径。

下午：

- 读 ros2_control 官方文档：`controller_manager`、`SystemInterface`、`command_interface`/`state_interface`、控制器生命周期。然后跑本地 `ros2_control_demos`（`humble` 分支）的 `example_1`（RRBot），为 Day 5～6 读 Panthera 做准备。

验收：

- 能把泳池机器人中“行为树节点调用 ROS 1 actionlib”的做法，迁移到 ROS 2 Action + BT.CPP v4。
- 行为树停止时能取消正在执行的 Action。

## Day 4：编译 Panthera

```bash
cd ~
git clone -b humble https://github.com/HighTorque-Robotics/Panthera-HT_ROS2.git
cd ~/Panthera-HT_ROS2
sudo apt install -y libyaml-cpp-dev libserialport-dev qt6-base-dev
rosdep install --from-paths src --ignore-src -r -y
colcon build --symlink-install \
  --packages-skip moveit_calibration_gui moveit_calibration_plugins \
  --cmake-args -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF \
  -DPython3_EXECUTABLE=/usr/bin/python3
source install/setup.bash
```

先运行纯 MoveIt 演示：

```bash
ros2 launch panthera_moveit_config demo.launch.py
```

验收：

- 工作空间编译成功。
- RViz 中可以拖动末端标记并完成 Plan & Execute。

## Day 5：Panthera Gazebo Sim

终端 1：

```bash
cd ~/Panthera-HT_ROS2
source install/setup.bash
ros2 launch panthera_gazebo gazebo_moveit.launch.py
```

终端 2：

```bash
cd ~/Panthera-HT_ROS2
source install/setup.bash
ros2 control list_controllers
ros2 run panthera_moveit_commander test_moveit
ros2 run panthera_moveit_commander test_gripper
```

验收：

- 三个控制器都是 `active`。
- 机械臂和夹爪测试程序能在 Gazebo 中执行。

## Day 6：Panthera 控制链路

阅读顺序：

1. `src/panthera_moveit_config/config/*.urdf.xacro` 与 `*.ros2_control.xacro`
2. `src/panthera_gazebo/config/gazebo_ros2_control.xacro`
3. `src/panthera_gazebo/config/ros2_controllers.yaml`
4. `src/panthera_moveit_config/config/moveit_controllers_sim.yaml`
5. `src/panthera_hardware/src/panthera_hardware_interface.cpp`
6. `src/panthera_moveit_commander/src/commander_template.cpp`

练习：

- 照着 `panthera_hardware_interface.cpp` 写一个最小的 mock `SystemInterface`，用 `ros2 control list_hardware_interfaces` 确认导出了哪些接口。

验收：

- 能画出链路：MoveIt → `FollowJointTrajectory` Action → `joint_trajectory_controller` → `controller_manager` → `gz_ros2_control` → Gazebo 关节。
- 能对比 ros2_control 硬件接口和泳池机器人 HWA 层在职责划分上的异同。

## 本周产出

- `~/ros2_ws` 中的 ROS 2 练习代码：自定义 Action、Lifecycle 节点、launch、参数、调用 Action 的 BT.CPP v4 节点。
- 一份 ROS 1 与 ROS 2 对照笔记，按泳池机器人中实际用到的写法逐项对照。
- 一份 BT.CPP v3 与 v4 的差异清单。
- 一张 Panthera 控制链路图。
- 一份环境问题排查记录。
