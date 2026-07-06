# DinoDesk Phase 2 新线程交接说明

## 1. 当前项目目标

`DinoDesk` 是一款 macOS 恐龙主题桌面宠物应用。P0 目标不是复杂养成游戏，而是通过低打扰桌面恐龙、午饭/晚饭提醒、收藏和孵蛋反馈，帮助长期伏案创作者维持吃饭节奏。

当前开发阶段：Phase 2 公园窗口壳 + 设计系统组件。

当前线程已完成 Phase 2 的前三个可验证切片：

1. 设计 token / theme 与公园窗口顶部 Tab 空壳。
2. 基础组件第一组：按钮、设置行、稀有度标签、蛋进度条、纸片卡片。
3. 页面级组件空壳：餐食状态卡、恐龙图鉴卡、孵化蛋面板。

下一线程应继续 Phase 2，不进入 Phase 3+ 业务流程。

## 2. 必读文件

请按顺序阅读原文，不靠摘要：

1. `AGENTS.md`
2. `HANDOFF.md`
3. `Product-Spec.md`
4. `Design-Brief.md`
5. `DEV-PLAN.md`
6. `DinoDesk/Assets/Art/ART-PRODUCTION-PLAN.md`
7. 相关代码：
   - `DinoDesk/DinoDesk/Design/DesignTokens.swift`
   - `DinoDesk/DinoDesk/Design/DinoDeskTheme.swift`
   - `DinoDesk/DinoDesk/Views/Park/ParkWindowView.swift`
   - `DinoDesk/DinoDesk/Components/*.swift`
   - `DinoDesk/DinoDeskTests/ParkPhase2ShellTests.swift`
   - `DinoDesk/DinoDeskTests/ParkComponentFoundationTests.swift`
   - `DinoDesk/DinoDeskTests/ParkPageComponentTests.swift`

## 3. 已完成状态

### Phase 1

- SwiftPM 包已创建，入口为 `DinoDesk/Package.swift`。
- `DinoDeskApp` 可执行入口已补齐。
- SwiftData 模型已完成：用户设置、恐龙物种、恐龙实例、吃饭记录、蛋状态、碎片钱包、提醒计划。
- `SpeciesCatalog` 已包含 10 种恐龙。
- `BootstrapService` 已实现默认数据初始化，重复运行幂等。
- `DinoDeskSmoke` 已可输出初始化报告。

### 美术资产

- 本地素材包已补齐。
- 10 个角色 state sheet、9 张页面 PNG、6 张组件 PNG 已落盘。
- `ART-PRODUCTION-PLAN.md` 中生产状态为 25 个 Accepted，无 Pending / Rejected / Missing。
- 禁止随机生成新设计图或覆盖现有 PNG。

### Phase 2 已完成切片

已新增或更新：

- `DinoDesk/DinoDesk/Design/DesignTokens.swift`
- `DinoDesk/DinoDesk/Design/DinoDeskTheme.swift`
- `DinoDesk/DinoDesk/Components/DDTopTabs.swift`
- `DinoDesk/DinoDesk/Components/DDButton.swift`
- `DinoDesk/DinoDesk/Components/SettingRowView.swift`
- `DinoDesk/DinoDesk/Components/RarityTagView.swift`
- `DinoDesk/DinoDesk/Components/EggProgressView.swift`
- `DinoDesk/DinoDesk/Components/PaperCard.swift`
- `DinoDesk/DinoDesk/Components/MealStatusCardView.swift`
- `DinoDesk/DinoDesk/Components/DinoCardView.swift`
- `DinoDesk/DinoDesk/Components/HatchEggPanelView.swift`
- `DinoDesk/DinoDesk/Views/Park/ParkShellDescriptor.swift`
- `DinoDesk/DinoDesk/Views/Park/ParkSettingsShellDescriptor.swift`
- `DinoDesk/DinoDesk/Views/Park/ParkPageShellDescriptors.swift`
- `DinoDesk/DinoDesk/Views/Park/ParkWindowView.swift`

已覆盖测试：

- `ParkPhase2ShellTests`
- `ParkComponentFoundationTests`
- `ParkPageComponentTests`

### Git 状态

- 本地 Git 仓库已初始化。
- 初始提交已创建并推送到 GitHub：
  - repo: `git@github.com:jianbaoonearth/codex-DinoDesk.git`
  - commit: `14a5e3d chore: initialize DinoDesk repository`
- 本地 `main` 已追踪 `origin/main`。
- 当前远端仓库：`https://github.com/jianbaoonearth/codex-DinoDesk`

## 4. 最近验证证据

最近一次完整验证：

```bash
cd DinoDesk && swift test
cd DinoDesk && swift run DinoDeskSmoke
cd DinoDesk && swift build --product DinoDeskApp
cd DinoDesk && swift run DinoDeskApp
```

结果：

- `swift test`：17 tests，0 failures。
- `swift run DinoDeskSmoke`：输出 `DinoDeskSmoke species=10 settings=1 eggStates=1`。
- `swift build --product DinoDeskApp`：通过。
- `swift run DinoDeskApp`：构建完成并进入运行态，随后手动停止。

最近一次 code-reviewer 审查：

- Phase 2 页面级组件空壳审查通过。
- Stage 1 Spec Compliance：PASS。
- Stage 2 Code Quality：PASS。
- HIGH / MEDIUM / LOW：无发现项。

## 5. 下一步最小任务

建议新线程名：

`DinoDesk Phase 2：提醒气泡组件空壳`

下一步只做一个可验证切片：

创建 `ReminderBubbleView` 提醒气泡组件空壳，覆盖 `Design-Brief.md` 中 CMP-002 的视觉和结构要求。

范围：

1. 创建 `DinoDesk/DinoDesk/Components/ReminderBubbleView.swift`。
2. 定义提醒气泡 descriptor / action descriptor，支持最多两个动作。
3. 文案只用 Phase 2 示例状态，不接真实提醒调度。
4. 新增测试，锁住：
   - 提醒气泡最多两个动作。
   - 默认吃饭提醒文案存在。
   - 不实现 MealRecord 写入、不调 ReminderService。
5. 可选：在 `ParkWindowView` 今日页以示例状态展示一枚提醒气泡，必须明确是组件空壳。

## 6. 禁止事项

下一线程不要做这些：

- 不要改 `Product-Spec.md` 产品范围。
- 不要改 `Design-Brief.md` 的 V2 视觉方向。
- 不要覆盖任何 `DinoDesk/Assets/Art/**/*.png`。
- 不要新增随机设计图、moodboard 或新风格探索。
- 不要实现 Phase 5 的吃饭提醒业务闭环。
- 不要写 `MealRecordService`。
- 不要实现通知调度、声音播放、稍后提醒、跳过记录。
- 不要实现收藏上桌、孵化随机、扣蛋、碎片兑换。
- 不要创建 `.xcodeproj` 或签名 `.app` bundle；当前不是最小任务。

## 7. 验证要求

开发新切片时至少运行：

```bash
cd DinoDesk && swift test --filter ReminderBubble
cd DinoDesk && swift test
cd DinoDesk && swift run DinoDeskSmoke
cd DinoDesk && swift build --product DinoDeskApp
```

成功标准：

- 新增 ReminderBubble 相关测试先红后绿。
- 全量 `swift test` 仍为 0 failures。
- smoke 仍输出 `species=10 settings=1 eggStates=1`。
- `DinoDeskApp` 产品构建通过。
- code-reviewer 两阶段审查 PASS 后再提交。

## 8. 新线程启动后第一条输出要求

新线程启动后请先输出：

- 项目进度检测。
- 读到的当前状态。
- 下一步最小任务。
- 准备执行的简短计划。

然后等待用户明确说“开始执行”再动代码。
