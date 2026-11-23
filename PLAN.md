# 学习计划

## 目标与边界

- 目标岗位：机器人软件工程师（系统与应用软件方向）。
- 学习重点：ROS 2 Humble、DDS/QoS、Lifecycle、ros2_control、MoveIt 2、Nav2、Gazebo Sim、MuJoCo、测试与 CI、Docker。
- 不投入：控制算法、SLAM、强化学习、VLA、模型训练。遇到时只需了解接口，不推导算法。
- 最终作品：基于 ROS 2 的机器人任务运行时（设备抽象 + 行为树 + 故障管理 + 诊断录包），在自己的新仓库中开发。官方仓库保持原样。
- 起点：已有 C++17、ROS 1、BT.CPP v4 和泳池清洁机器人项目经验，详见[已有经验](已有经验.md)。已经会的只学差异。

## 总体安排

每天 6～8 小时，每周 6 天，共 7 周（2026-11-23 至 2027-01-09）。

| 周 | 日期 | 主题 | 用到的仓库 | 周末检查点 |
|---|---|---|---|---|
| 1 | 11/23–11/28 | ROS 2 迁移（3 天）+ Panthera 跑通（3 天） | `ros2_control_demos`、`Panthera-HT_ROS2` | 能写 C++ ROS 2 节点；Panthera 在 Gazebo 中能动 |
| 2 | 11/30–12/05 | Panthera 控制链路 + 作品仓库骨架与 CI | `Panthera-HT_ROS2`、`ros2_control_demos` | 代码能控制仿真机械臂；作品仓库有设备抽象和模拟设备，CI 变绿 |
| 3 | 12/07–12/12 | 场景 1、2、3 | 作品仓库 | **形成可展示版本，开始投递** |
| 4 | 12/14–12/19 | 场景 6 + Nav2 回充对接 | 作品仓库、`navigation2`、`opennav_docking`、`opennav_coverage` | 场景 6 跑通；TB3 仿真中完成回充对接 |
| 5 | 12/21–12/26 | 宇树三件套 + 场景 4、5 | 作品仓库、`unitree_sdk2`、`unitree_mujoco`、`unitree_ros2` | 6 个核心场景全部跑通 |
| 6 | 12/28–01/02 | 工程化 + 大模型指令接入 | 作品仓库、`ros-mcp-server` | Docker、CI 场景测试、时延测试、MCP 接入完成 |
| 7 | 01/04–01/09 | AimRT 架构阅读 + 求职材料 + 缓冲 | `AimRT`、作品仓库 | 能在 10 分钟内讲清项目，以及它和泳池机器人架构的对比 |

## 每周安排

### 第 1 周（11/23–11/28）：ROS 2 迁移与 Panthera 跑通

按天的练习和验收见[第 1 周计划](第1周_ROS2迁移与Panthera.md)。

| 天 | 内容 |
|---|---|
| 1 | ROS 2 命令行、C++ 节点、自定义 Action、参数、Python launch |
| 2 | Executor、QoS、Lifecycle、Component、TF2、rosbag2 |
| 3 | 上午：BT 节点调用 ROS 2 Action、Nav2 行为树；下午：ros2_control 概念 + `ros2_control_demos/example_1` |
| 4 | 编译 Panthera，跑 MoveIt 演示 |
| 5 | Panthera Gazebo Sim |
| 6 | Panthera 控制链路阅读，写 mock `SystemInterface` |

### 第 2 周（11/30–12/05）：控制链路与作品骨架

| 天 | 内容 |
|---|---|
| 1 | `ros2_control_demos/example_2`（差速底盘）；精读 `panthera_hardware_interface.cpp`；机器人模型（半天，见下文“机器人模型”） |
| 2 | 用 `MoveGroupInterface` 写任务代码：回零 → 规划 → 夹爪开合 → 回零；故意停掉控制器，记录排查过程 |
| 3 | 新建作品仓库：包结构、colcon、GoogleTest、clang-tidy、GitHub Actions（CI 写法可参考 ROBOTIS `ai_worker` 的 `.github/workflows`） |
| 4 | 设备抽象接口 + 模拟设备 + 单元测试 |
| 5 | 任务运行时骨架：Lifecycle 节点承载 BT.CPP v4，写第一个调用 Action 的节点 |
| 6 | 缓冲；整理 ROS 1 与 ROS 2 对照笔记、Panthera 控制链路图 |

### 第 3 周（12/07–12/12）：可展示版本

| 天 | 内容 |
|---|---|
| 1～2 | Panthera 适配器（MoveIt + 夹爪），**场景 1** 机械臂取放 |
| 3 | **场景 2** 取消、抢占、急停 |
| 4～5 | **场景 3** 故障注入与恢复，接入 `diagnostic_updater` |
| 6 | 录演示视频、写作品 README 和架构图，**开始投递** |

### 第 4 周（12/14–12/19）：诊断录包与 Nav2 回充

| 天 | 内容 |
|---|---|
| 1～2 | **场景 6**：故障时自动录包（rosbag2），调试页面显示行为树和设备状态（Foxglove 或自建） |
| 3 | 场景 6 的回放与自动化测试 |
| 4 | Nav2 TB3 仿真；读 `nav2_lifecycle_manager`、`nav2_bt_navigator` |
| 5 | 读 `opennav_docking`，在 TB3 仿真中跑通 `SimpleChargingDock` |
| 6 | 读 `opennav_coverage`；作品中写回充行为树（**加分场景 3**） |

### 第 5 周（12/21–12/26）：宇树与多环境切换

| 天 | 内容 |
|---|---|
| 1 | 编译 `unitree_sdk2`，读 Channel 封装和 Go2 示例 |
| 2 | 编译 `unitree_mujoco`，跑 `stand_go2`；配置 `unitree_ros2` 连本机仿真 |
| 3～4 | 宇树适配器，**场景 5** 四足安全监督：Lifecycle、命令超时看门狗、急停 |
| 5 | **场景 4** 多环境切换：同一棵树跑在模拟设备、Panthera Gazebo、宇树 MuJoCo 上 |
| 6 | 补测试，录演示视频 |

### 第 6 周（12/28–01/02）：工程化与大模型接入

| 天 | 内容 |
|---|---|
| 1～2 | Docker 多架构镜像；launch_testing；CI 中无界面运行故障场景测试 |
| 3 | 命令链路时延测量，比较不同 QoS 配置（**加分场景 2**） |
| 4 | 读 `ros-mcp-server`，通过 rosbridge 连上仿真跑通 |
| 5～6 | **加分场景 1**：MCP 指令接入，加参数校验、二次确认和危险指令拒绝 |

### 第 7 周（01/04–01/09）：架构对比与求职材料

| 天 | 内容 |
|---|---|
| 1～2 | AimRT 架构阅读，跑示例，写三方对比（AimRT / ROS 2 / dreame `libbiz`） |
| 3 | 补全状态图、时序图和问题排查记录 |
| 4 | 剪辑总演示视频 |
| 5 | 简历项目描述、面试讲解提纲 |
| 6 | 缓冲：处理遗留问题，按面试反馈修改 |

## 各仓库怎么学

### 1. Panthera-HT_ROS2 + ros2_control_demos（第 1～2 周）

目标：把 MoveIt 2 → ros2_control → 仿真/硬件这条链路吃透，作为作品里机械臂适配器的蓝本。这条链路对应泳池机器人里的 HWA 层。

先跑 `ros2_control_demos` 的 `example_1`（RRBot）和 `example_2`（差速底盘）建立概念，再读 Panthera。编译和启动命令见[第 1 周计划](第1周_ROS2迁移与Panthera.md)的 Day 4～5。

Panthera 阅读顺序（路径相对 `src/`）：

1. `panthera_ht_description/urdf/panthera_ht_ros_description.xacro`：连杆、关节和限位。
2. `panthera_moveit_config/config/panthera_ht_ros_description.ros2_control.xacro`、`panthera_ht_hardware.ros2_control.xacro`：仿真和硬件两套 `<ros2_control>` 怎么切换。可以对比泳池机器人中 `sim_hwa` 和真实 HWA 是怎么切换的。
3. `panthera_gazebo/config/gazebo_ros2_control.xacro`、`ros2_controllers.yaml`：控制器类型和关节分组。
4. `panthera_moveit_config/config/moveit_controllers_sim.yaml` 与 `moveit_controllers_hardware.yaml`：MoveIt 对接的 Action 名。
5. `panthera_moveit_config/config/panthera_ht_ros_description.srdf`、`joint_limits*.yaml`、`kinematics.yaml`。
6. `panthera_hardware/src/panthera_hardware_interface.cpp`：`on_init/on_activate/read/write` 生命周期，**重点**。
7. `panthera_moveit_commander/src/commander_template.cpp`：用 `MoveGroupInterface` 写任务代码。
8. `panthera_interfaces/srv/*.srv`、`panthera_sdk_control/src/arm_control_node.cpp`：不经过 MoveIt、直接暴露服务的另一种做法。
9. `panthera_bringup/launch/robot.launch.py`、`spawn_controllers.launch.py`：launch 组织方式。

动手练习：

- 在 Gazebo 中用代码依次执行回零 → 规划到目标位姿 → 夹爪闭合 → 回零。
- 运行时停掉 `joint_trajectory_controller`，观察 MoveIt 报什么错，记下排查过程。
- 照着 `panthera_hardware_interface.cpp` 写一个最小的 mock `SystemInterface`，用 `ros2 control list_hardware_interfaces` 确认导出了哪些接口。

验收：

- 能画出 MoveIt → `FollowJointTrajectory` Action → `joint_trajectory_controller` → `controller_manager` → `gz_ros2_control` / 硬件接口 → 关节的完整链路图。
- 能讲清 `command_interface` 和 `state_interface` 的区别、控制器的生命周期，以及仿真和实机切换时要改哪些文件。
- 能对比说明：ros2_control 的周期性 `read/write` 模型，和泳池机器人里 MCU 消息透传的事件驱动模型，各自有什么优劣。

### 2. 机器人模型（第 2 周 Day 1，半天）

- `Panthera-HT_ROS2/src/panthera_ht_description/urdf/`：对照 `.xacro` 和展开后的 `.urdf`，看连杆、关节、惯量、碰撞体怎么写；再对照 `panthera_moveit_config/config/*.srdf`，看 MoveIt 额外需要哪些语义信息。
- `unitree_mujoco/unitree_robots/go2/go2.xml`、`scene.xml`：MJCF 写法；actuator 和 sensor 的顺序决定了 SDK 的电机编号。G1 可参考 `g1/g1_joint_index_dds.md`。
- 练习：在 RViz 用 `robot_state_publisher` + `joint_state_publisher_gui` 加载 Panthera URDF；用 MuJoCo `simulate` 加载 Go2 的 `scene.xml`。
- 验收：能解释 URDF、xacro、SRDF、MJCF 各自的用途；能排查“关节顺序不一致导致动作错乱”这类问题。

### 3. Nav2 回充对接与全覆盖（第 4 周 Day 4～6）

目标：用 ROS 2 标准组件复现清洁机器人最核心的两个业务，即回充和全覆盖清扫，并接入作品的行为树。三个仓库都是 `humble` 分支。

阅读顺序：

1. `navigation2/nav2_lifecycle_manager`：一组 Lifecycle 节点怎么统一启动、关闭和做 bond 心跳。可以对比 dreame 里 `RobotComponentSystem` 管理组件的做法。
2. `navigation2/nav2_bt_navigator` 和默认导航树 XML：任务服务器 + BT 的分层方式，重点看插件怎么注册。
3. `opennav_docking/opennav_docking/src/docking_server.cpp`、`controller.cpp`、`dock_database.cpp`、`simple_charging_dock.cpp`：对接状态机（导航到预对接点 → 检测坞站 → 靠近 → 确认充电 → 失败重试），以及 `ChargingDock` 插件接口（`opennav_docking_core`）。
4. `opennav_docking/opennav_docking_bt/src/dock_robot.cpp`、`undock_robot.cpp`：`DockRobot`/`UndockRobot` 这两个 BT 节点怎么封装 Action。
5. `opennav_coverage/opennav_coverage_bt/behavior_trees/navigate_w_basic_complete_coverage.xml` 和 `opennav_coverage_navigator`：全覆盖任务怎么做成新的 Navigator。路径规划算法（Fields2Cover）不深入。

动手练习：

- 在 TB3 仿真中配置 `SimpleChargingDock`，不接真实检测器，直接用数据库中的坞站位姿，跑通对接和脱离。
- 在作品中写一棵行为树：模拟电量下降 → 中止当前任务 → 调用 `DockRobot` → 充满后 `UndockRobot` → 恢复任务。

验收：

- 能画出对接状态机，讲清每个失败分支怎么重试或上报。
- 能对比 Nav2 的 `ChargingDock` 插件和泳池机器人中出水、上岸流程的设计差异。

### 4. 宇树三件套（第 5 周 Day 1～2，之后写适配器）

目标：理解厂商 SDK 直接走 DDS 的做法和 ROS 2 有什么不同，在 MuJoCo 中实现四足的安全监督。

建议顺序：`unitree_sdk2` → `unitree_mujoco` → `unitree_ros2`。

**unitree_sdk2**

- 编译：`mkdir build && cd build && cmake .. -DCMAKE_INSTALL_PREFIX=/opt/unitree_robotics && sudo make install`。
- 阅读顺序：
  1. `example/helloworld`：最小的 Publisher/Subscriber。
  2. `include/unitree/robot/channel/`：`ChannelFactory`、`ChannelPublisher`、`ChannelSubscriber` 怎么封装 CycloneDDS。
  3. `example/go2/go2_low_level.cpp`、`go2_stand_example.cpp`：底层 LowCmd 与 CRC 校验。可以和泳池机器人 MCU 协议的校验方式对比。
  4. `example/go2/go2_sport_client.cpp`、`include/unitree/robot/go2/sport/`：高层请求/响应式 Client。
  5. `example/state_machine/`：`state_machine.hpp`、`robot_interface.hpp`。这里用 FSM 编排任务，可以和用行为树编排机器人模式的做法对比，面试时常被问到怎么选。
- 能讲：DDS 话题 `rt/lowcmd`、`rt/lowstate` 的作用；为什么底层命令要做 CRC；高层 Client 的 RPC 是怎么实现在 DDS 之上的。

**unitree_mujoco**

- 编译和启动见 `readme_zh.md`（需要把 MuJoCo 软链接到 `simulate/mujoco`）。配置文件是 `simulate/config.yaml`，其中 `domain_id: 1`、`interface: "lo"` 要和控制程序保持一致。
- 阅读：`simulate/src/unitree_sdk2_bridge.h`，看清 MuJoCo `sensordata` 和 LowState 的对应关系、LowCmd 如何写进 `ctrl`。
- 跑通：`./unitree_mujoco -r go2 -s scene_terrain.xml`，再运行 `example/cpp/stand_go2.cpp` 让 Go2 站起来。
- 注意：仿真只支持底层消息。站立和趴下要参照 `stand_go2.cpp`，自己用关节 PD 插值实现，不能调 SportClient。

**unitree_ros2**

- Humble 可以跳过 CycloneDDS 的编译步骤。按 `setup_local.sh` 的方式配置成连本机仿真。
- 阅读 `example/src/src/` 下的 `read_low_state.cpp`、`low_level_ctrl.cpp`、`record_bag.cpp`、`go2/go2_stand_example.cpp`。
- 对照同样的功能，比较 SDK2 和 ROS 2 两种写法在 QoS、话题命名、消息定义（`cyclonedds_ws/src/unitree/unitree_go/msg`）上的差异。

动手练习（对应场景 5）：

- 写一个 ROS 2 Lifecycle 节点，经 `unitree_ros2` 控制 MuJoCo 中的 Go2：激活后站起来，停用时趴下。
- 加命令超时看门狗：上游超过 N 毫秒没发命令，就切到阻尼模式。再加急停服务。
- 用 rosbag2 录下故障前后的 LowState，然后回放。

验收：

- Go2 在 MuJoCo 中能完成站立、趴下，超时或急停时能安全停下。
- 能讲清 `ROS_DOMAIN_ID`/网卡配置不一致导致收不到消息的排查方法。

### 5. ros-mcp-server（第 6 周 Day 4）

目标：为加分场景 1（大模型指令接入）找一个现成的参照。

- 阅读：`README.md` 了解整体结构（MCP Server ↔ rosbridge ↔ ROS 2），再读 `ros_mcp/tools/`（暴露给大模型的工具怎么定义）、`ros_mcp/main.py`、`robot_specifications/`（怎么描述一台机器人的能力）。
- 关注：工具的参数校验、危险操作如何约束、话题和服务怎么映射成工具。这几点正是作品里要补强的部分。
- 练习：用 rosbridge 连上 TB3 或 Panthera 仿真，让 Claude 通过它查询状态、发一个导航或运动指令。
- 作品中的做法：不直接暴露任意话题，只暴露作品的高层任务接口（取放、回充、急停），并加上二次确认和危险指令拒绝。

### 6. AimRT（第 7 周 Day 1～2）

不接入作品，只编译跑示例，出一页架构图和一张与 dreame、作品的对比表。

- 阅读：`src/runtime/core/` 下的 `module`（模块生命周期）、`executor`（执行器）、`channel`、`rpc`、`plugin`，理清一个模块从加载、初始化、启动到关闭的流程。
- 跑示例：`src/examples/cpp/helloworld`、`executor`，再看 `src/examples/cpp/ros2_chn`（经 ros2_plugin 与 ROS 2 互通）和 `src/examples/plugins/record_playback_plugin`（录制回放）。
- 对比：AimRT 的 Module/Executor/Channel、ROS 2 的 Node/Executor/Topic、dreame `libbiz` 的 `RobotComponent`/事件系统，三者在生命周期、线程模型、通信后端可替换性上的取舍。

## 作品

### 定位

作品不是从零学设备抽象和行为树，而是**把泳池机器人上验证过的架构，用 ROS 2 的标准组件重做一遍**，并补上原项目缺的测试和 CI：

- 组件生命周期用 LifecycleNode 实现，硬件抽象用 ros2_control 和厂商 SDK 适配器实现，故障上报用 diagnostics 实现，模拟硬件换成 Gazebo/MuJoCo 物理仿真。
- 每个场景先写测试，CI 中无界面运行。
- 面试时讲清两件事：原项目这样设计的原因，以及换成 ROS 2 后哪些地方变好了、代价是什么。

### 核心场景

| 场景 | 内容 | 完成时间 |
|---|---|---|
| 1. 机械臂取放 | 回零、规划、移动、夹爪开合、放置、回零（Panthera Gazebo） | 第 3 周 |
| 2. 取消、抢占、急停 | 停止动作并释放资源 | 第 3 周 |
| 3. 故障注入与恢复 | 规划失败、控制器超时、关节越限、仿真节点退出 | 第 3 周 |
| 4. 设备抽象与环境切换 | 同一棵行为树可以跑在模拟设备、Panthera Gazebo、宇树 MuJoCo 上 | 第 5 周 |
| 5. 四足安全监督 | 站立、趴下、命令超时、急停、Lifecycle 状态切换 | 第 5 周 |
| 6. 诊断、录包与回放 | 出故障时自动录包，调试页面显示行为树和设备状态 | 第 4 周 |

### 加分场景

| 场景 | 内容 | 完成时间 |
|---|---|---|
| 1. 大模型指令接入 | 自然语言转成 MCP 工具调用，包含参数校验、二次确认和危险指令拒绝 | 第 6 周 |
| 2. 性能与 CI 回归 | 测量命令链路时延，比较不同 QoS 配置，在 CI 中无界面运行故障场景测试 | 第 6 周 |
| 3. 移动底盘回充对接 | TB3 仿真中用 opennav_docking 完成“电量低 → 导航到充电座 → 对接 → 充电完成后脱离”，由作品的行为树统一调度 | 第 4 周 |

计划里三个加分场景都安排了。进度落后时，先砍场景 2，再砍场景 1；场景 3 和清洁机器人背景最相关，要保留。

每个场景要交付：一段演示视频、一个自动化测试、一张状态图或时序图、一条问题排查记录。

## 每日节奏

| 时长 | 内容 |
|---|---|
| 1～2 小时 | 读官方文档、源码和配置 |
| 3～4 小时 | 写代码、跑仿真、调试 |
| 1 小时 | 测试、提交代码、录屏或截图 |
| 0.5～1 小时 | 记录问题、原因、解决方法，以及面试时怎么讲 |

## 时间控制

- 环境问题单次排查超过半天，先记下来换方案，不要卡住整体进度。
- 第 3 周必须有可展示版本，不要等全部功能做完再投递。最晚推到第 4 周。
- 宇树部分出问题时，场景 4、5 可以先用模拟设备顶上，不影响前 3 周的主线。
- 行为树和设备抽象有经验，不要在这两块过度设计，时间留给测试、CI 和仿真。
- AimRT 架构阅读放在最后，时间不够就砍掉。

## 附录：仓库选型记录（GitHub 调研，2026-11-23）

筛选条件：近 3 个月（2026-08-23 之后）有更新；排除模型、算法、硬件方向；优先考虑公司或组织的知名度，以及和已有经验的互补程度。星数取自调研当天。

### 已选用

| 项目 | 星数 | 选用理由 |
|---|---|---|
| `navigation2` + `opennav_docking` + `opennav_coverage` | 5.1k；183；321 | 移动机器人的 ROS 2 工业标准；回充和全覆盖和清洁机器人业务一一对应；Lifecycle Manager + pluginlib + BT Navigator 的架构，正好补任务编排的 ROS 2 写法 |
| `ros2_control_demos` | 875 | 官方最小示例，先看它再看 Panthera 更容易 |
| `ros-mcp-server` | 1.5k | 把 Agent 经验和机器人连起来，作为加分场景最有区分度 |
| `AimRT` | 1.4k | 智元的纯系统软件项目，可以和 dreame `libbiz` 的组件系统对比；`agibot_x1_infer`（1.8k）就是基于它构建的 |
| `Panthera-HT_ROS2`、宇树三件套 | 77；`unitree_sdk2` 1.5k、`unitree_mujoco` 1.3k | 前者是能在 Humble 上直接跑通 MoveIt + Gazebo 的完整机械臂样板；后者是具身行业认知度最高的厂商 SDK 和仿真 |

### 已删除或不选

| 项目 | 原因 |
|---|---|
| `agibot_x2_urdf`（智元） | 只是模型文件；学模型格式用 Panthera 自带的 URDF 和宇树 `go2.xml` 就够了 |
| `mengyuan-wang-humanoid-robotics-notes`（个人） | 入门部分有 ROS 1 经验用不上；其余是 SLAM、强化学习、YOLO 等算法内容 |
| `genie_sim`（智元） | 偏仿真平台和模型评测，依赖 NVIDIA 仿真平台和显卡，和系统软件岗关系不大；智元改看 AimRT |
| `unitree_model`（宇树） | 只有 USD 文件且是 LFS 指针，官方已弃用 |
| `nasa-jpl/rosa` | 和 `ros-mcp-server` 同类，保留一个就够 |
| 小米 `cyberdog_ros2` | 2023 年后没再更新，基于移植到 Ubuntu 18.04 的旧版 ROS 2 |
| 乐聚 `kuavo-ros-opensource` | 基于 ROS Noetic，核心是 OCS2 全身控制（算法方向） |
| 傅利叶、逐际动力、云深处、众擎、宇树 RL 系列，以及智元 `agibot_x1_train` | 以强化学习训练和部署为主，属于算法方向 |
| 阿里达摩院 Rynn 系列、智元 GE 系列、`RLinf` | 模型或训练基础设施 |
| 众擎 `engineai_ros2_workspace` | 和 `unitree_ros2` 内容重复 |
| 大象、越疆、松灵、睿尔曼的机械臂 ROS 包 | 驱动层，和 Panthera 内容重复 |
| 地瓜机器人 `hobot_*`、DJI SDK | 前者偏感知和芯片部署；后者主要是无人机 SDK |
| `makerspet/oomwoo` | 社区项目，仓库里只有文档和 BOM，还不能构建 |
| `dora-rs`、`OpenMind/OM1` | 前者是 Rust 小众中间件；后者已归档 |

### 需要时再看（不克隆）

| 项目 | 说明 |
|---|---|
| [ROBOTIS-GIT/ai_worker](https://github.com/ROBOTIS-GIT/ai_worker) | 搭作品仓库 CI 时参考它的 `.github/workflows`（ros-ci、ros-lint、docker-publish）。注意它用的是 Jazzy |
| [ros2/rosbag2](https://github.com/ros2/rosbag2)、[PlotJuggler](https://github.com/PlotJuggler/PlotJuggler)、[foxglove-sdk](https://github.com/foxglove/foxglove-sdk) | 作品里直接用的工具，会用就行，不读源码 |
| [UniversalRobots/Universal_Robots_ROS2_Driver](https://github.com/UniversalRobots/Universal_Robots_ROS2_Driver) | 投机械臂方向时，拿来对比工业级 ros2_control 驱动 |
| [open-rmf/rmf](https://github.com/open-rmf/rmf) | 投服务机器人或清洁机器人集群方向时再看 |
