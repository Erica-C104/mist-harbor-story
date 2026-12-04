# 雾港的最后一封信

HarmonyOS 交互式剧情探索应用 · 课程期末大作业（主题一：交互式剧情探索与多分支决策系统）

玩家在雾港的灯塔与码头之间做出选择，线索与信任的累积决定最终走向三个不同结局。

## 功能

- 11 个剧情节点、多分支选择与条件判断（道具 / 线索 / 信任门槛）
- 三种结局：真相大白、沉默的共犯、雾中失踪
- 每次选择自动存档，冷启动可继续上次进度
- 深色沉浸式阅读界面，属性与道具实时展示

## 页面截图

![首页](docs/images/01-home.png)

![剧情页](docs/images/02-story.png)

![结局页](docs/images/03-ending.png)

## 剧情分支
┌─ n1a 灯塔门口 ─┐

n0 序章 ── 直奔灯塔 ─┤                 ├─ n2 塔顶日志 ─ n3 底舱录音带 ─ n4 对峙 ─ n5 最终抉择
└─ n1b 码头 ─────┘
│
n5 ── 报警・交出全部证据（线索≥3 且 信任≥2）─────────→ n6a 真相大白
├── 报警・隐去名字（线索≥2）─────────────────→ n6b 沉默的共犯
├── 独自出海 ────────────────────────────────→ n6c 雾中失踪
└── 烧掉信与日志 ────────────────────────────→ n6b 沉默的共犯

同一类选择会因当前属性不同走向不同结局，分支由状态计算得出，不是预设页面跳转。

## 核心实现

- **分支引擎**：`GameEngine.canChoose()` 校验道具与线索/信任门槛；`choose()` 依次完成属性累加、道具记录、节点跳转，并根据目标节点写入结局类型。
- **数据契约**：`StoryNode` / `Choice` / `GameState` 三个接口定义剧本、选项与一局状态。
- **存档**：每次选择后把 `GameState` 序列化为 JSON 写入 Preferences（键 `save_v1`），冷启动读取恢复；JSON 损坏时返回 null，首页退化为“无存档”。
- **界面**：页面只负责渲染与事件转发，`@State` 持有 GameState，引擎返回新对象后整体赋值触发刷新。

## 目录结构

mist-harbor-story/
├── AppScope/
│   └── app.json5
├── entry/
│   ├── src/main/
│   │   ├── ets/
│   │   │   ├── entryability/
│   │   │   │   └── EntryAbility.ets
│   │   │   ├── pages/
│   │   │   │   ├── Index.ets          首页：开始新旅程 / 继续 / 查看结局
│   │   │   │   ├── Game.ets           剧情页：正文、属性条、选项按钮
│   │   │   │   └── Ending.ets         结局页：结局文案与统计
│   │   │   ├── model/
│   │   │   │   ├── StoryTypes.ets     接口与枚举定义
│   │   │   │   └── GameEngine.ets     分支与结局判定引擎
│   │   │   ├── data/
│   │   │   │   └── StoryData.ets      剧本节点与选项数据
│   │   │   └── service/
│   │   │       └── SaveService.ets    Preferences 存档读写
│   │   └── resources/
│   │       ├── base/media/            图标与图片资源
│   │       ├── base/profile/
│   │       │   └── main_pages.json    页面路由注册
│   │       └── base/element/          颜色与字符串
│   └── oh-package.json5
├── docs/
│   ├── 需求说明书.md
│   └── images/                        运行截图
├── build-profile.json5
├── hvigorfile.ts
├── oh-package.json5
└── README.md


## 开发环境

- DevEco Studio 5.0.5，Compatible SDK 5.0.5(17)，Stage 模型
- 运行设备：Phone 模拟器 / HarmonyOS 真机

## 运行方式

1. DevEco Studio 打开工程根目录，等待 Sync 完成
2. 选择 Phone 模拟器或真机，点击 Run
3. 首页点击“开始新旅程”

## 演示录屏

[点击观看运行录屏](https://b23.tv/UqL7hhj)

## 更新记录

- 初始化 DevEco 工程与页面框架
- 剧情节点、数据模型与分支引擎
- 首页、剧情页、结局页与选项交互
- 存档读写与冷启动恢复
- 补充需求说明书、README 与运行截图
- 补充演示录屏链接

## 作者

24物联1 陈怡（20240313108）· 物联网工程（华为班）· 独立完成

