<div align="center">

<img src="https://img.shields.io/badge/HarmonyOS-API%2011-2D5A27?style=for-the-badge&logo=huawei&logoColor=white" />
<img src="https://img.shields.io/badge/ArkTS-语言-E8734A?style=for-the-badge" />
<img src="https://img.shields.io/badge/AI大模型-GLM%20%2F%20DeepSeek-F2C84B?style=for-the-badge&logoColor=black" />
<img src="https://img.shields.io/badge/鸿蒙创新赛-参赛项目-2D5A27?style=for-the-badge" />

<br /><br />

# 🌟 考点星球

### 基于鸿蒙生态的 AI 智能复习与校园真题共享平台

> 让每一个大学生在期末都能拥有一个懂自己的 AI 学习搭子

<br />

[功能演示](#-功能演示) · [快速开始](#-快速开始) · [页面清单](#-页面清单) · [技术架构](#-技术架构) · [商业模式](#-商业模式)

</div>

---

## 📖 项目背景

每到期末备考季，大学生面临三大痛点：

| 痛点 | 现状 |
|------|------|
| 📄 **找不到真题** | 学长学姐的真题靠群里问，散乱无序 |
| 🎯 **不知道考什么** | 复习范围广，无法判断重点优先级 |
| 📅 **计划难坚持** | 自制力有限，缺乏个性化指导 |

**考点星球** 的定位：`AI复习` + `真题共享` + `考前预测` ，类似「大学版小红书 × Quizlet × AI家教」，**专注大学期末考试场景**。

---

## ✨ 核心功能

### 📚 校园真题库
- 学生上传真题（PDF / 图片 / Word）
- **AI 自动识别**课程名称、年份、题型分布
- 按学校 → 专业 → 课程三级分类浏览
- 搜索 + 多维筛选（年份 / 学期 / 标签 / 排序）

### 🎯 AI 考点预测
- 基于**历年真题规律**分析考点分布
- 结合教学大纲输出 **★ 星级命中概率**
- 可视化柱状图展示近3年考点频次
- 一键生成考前重点速览

### 🤖 AI 学习搭子
- 支持多轮对话，理解上下文
- **快捷指令**：制定计划 / 预测考点 / 出模拟题 / 解释概念 / 重点速记
- 接入智谱 GLM-4 / 文心一言 / DeepSeek 等大模型
- 回复风格像学长学姐，简洁有针对性

### 📝 AI 模拟卷生成
- 自选考点 + 题型 + 数量
- AI 出题 → 计时答题 → 自动批改 → 错题解析
- 完整闭环练习体验

### 🏫 校园共享社区
- 学校专区 / 专业专区 / 课程专区
- **学习币激励机制**：上传 +10币，获赞 +2币
- 贡献排行榜，每日签到赚币
- 学习币可兑换：AI预测 / 模拟卷 / 下载真题

### 📅 7天专属复习计划
- AI 根据考试日期和薄弱环节定制
- 任务按类型色标分类（知识点 / 刷题 / 真题 / AI练习）
- 折叠卡片 + 打卡勾选 + 进度条
- 原子服务卡片桌面提醒

---

## 🖼 功能演示

```
┌─────────────────────────────────────────────────────────┐
│  首页                    │  AI预测页                     │
│  ┌──────┐ ┌──────┐       │  ┌─────────────────────────┐ │
│  │高数A │ │数据库│       │  │  距考试还有  7  天       │ │
│  │⭐4.9 │ │⭐4.8 │       │  └─────────────────────────┘ │
│  └──────┘ └──────┘       │  事务管理    ██████████ ★★★★★ │
│  🎯AI预测 · 事务管理★★★★★│  SQL查询     ████████   ★★★★★ │
│  🪙学习币：128    去兑换  │  范式理论    ██████     ★★★★☆ │
└─────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────┐
│  AI对话搭子                │  模拟卷答题页                │
│  🤖 我还有7天考数据库      │  1/4题  ⏱ 18:32   交卷     │
│  ────────────────────      │  ───────────────────────── │
│  📅 7天复习计划建议：      │  1. ACID特性说法正确的是？  │
│  第1-2天：事务管理 87%     │  ● C. 持久性指提交后永久保存│
│  第3天：SQL高级查询        │  ○ A.  ○ B.  ○ D.         │
│  第4天：范式理论...        │  ──────────────────────────│
│  > 生成详细打卡计划吗？    │  [上一题]    [下一题 →]    │
└─────────────────────────────────────────────────────────┘
```

---

## 🚀 快速开始

### 环境要求

| 工具 | 版本要求 |
|------|---------|
| DevEco Studio | 4.1 或更高 |
| HarmonyOS SDK | API 11+ |
| Node.js | 16+ |
| 开发语言 | ArkTS |

### 安装步骤

**第一步：克隆仓库**

```bash
git clone https://github.com/yourname/kaodianxingqiu.git
cd kaodianxingqiu
```

**第二步：用 DevEco Studio 打开**

```
File → Open → 选择项目根目录
等待 hvigor 同步依赖（约1-2分钟）
```

**第三步：生成图标资源**

```bash
cd entry/src/main/resources/base/media

python3 -c "
import struct, zlib
def png(path,r,g,b,s=192):
    def chunk(n,d):
        c=zlib.crc32(n+d)&0xffffffff
        return struct.pack('>I',len(d))+n+d+struct.pack('>I',c)
    raw=b''.join(b'\x00'+bytes([r,g,b])*s for _ in range(s))
    open(path,'wb').write(b'\x89PNG\r\n\x1a\n'+chunk(b'IHDR',struct.pack('>IIBBBBB',s,s,8,2,0,0,0))+chunk(b'IDAT',zlib.compress(raw))+chunk(b'IEND',b''))
png('icon.png',45,90,39)
png('startIcon.png',45,90,39)
print('图标生成完毕')
"
```

**第四步：接入 AI 大模型（可选）**

打开 `entry/src/main/ets/utils/AIService.ets`，修改以下配置：

```typescript
const AI_BASE_URL = 'https://open.bigmodel.cn/api/paas/v4'  // 智谱GLM
// 或 'https://api.deepseek.com/v1'                          // DeepSeek
// 或 'https://aip.baidubce.com/...'                         // 文心一言

const AI_API_KEY = 'YOUR_API_KEY_HERE'   // ← 替换为你的 Key
const AI_MODEL   = 'glm-4'
```

> 未配置 API Key 时，对话功能将使用内置模拟回复，不影响其他功能正常运行。

**第五步：运行**

```
连接鸿蒙设备或启动模拟器
点击 DevEco 右上角 ▶ Run
```

---

## 📋 页面清单

```
entry/src/main/ets/
├── entryability/
│   └── EntryAbility.ets          # 应用入口，沉浸式状态栏
│
├── pages/                        # 路由页面（15个）
│   ├── Index.ets                 # 主入口 + 底部 TabBar
│   ├── LoginPage.ets             # 登录/注册（手机/邮箱/华为账号）
│   ├── PaperListPage.ets         # 真题列表（搜索+筛选+排序）
│   ├── PaperDetailPage.ets       # 真题详情（饼图+高频题型+评论）
│   ├── StudyPlanPage.ets         # 7天复习计划（打卡+进度条）
│   ├── AIChatPage.ets            # AI学习搭子对话
│   ├── MemberPage.ets            # 会员套餐+学习币充值
│   ├── CheckInPage.ets           # 每日签到（连续奖励+日历）
│   ├── NotificationPage.ets      # 消息通知中心
│   ├── SettingsPage.ets          # 设置（通知/账号/关于）
│   ├── MockExamPage.ets          # AI模拟卷（出题→答题→批改）
│   └── TabletHomePage.ets        # 平板横屏双栏自适应布局
│
├── views/                        # TabBar 子页面组件
│   ├── HomePage.ets              # 首页（热门真题/AI预测预览）
│   ├── AIPredictPage.ets         # AI预测（倒计时/柱状图/概率列表）
│   ├── UploadPage.ets            # 上传真题（AI识别/学习币奖励）
│   ├── CommunityPage.ets         # 校园社区（学校专区/排行榜）
│   └── ProfilePage.ets           # 个人主页（学习币/上传记录）
│
├── components/
│   └── CommonComponents.ets      # 公共组件（空状态/骨架屏/Toast）
│
├── widget/
│   └── ExamWidget.ets            # 原子服务桌面卡片（2×2 / 4×2）
│
├── models/
│   └── DataModels.ets            # 全部数据接口定义
│
└── utils/
    ├── HttpUtil.ets              # HTTP 封装 + 本地存储
    └── AIService.ets             # 大模型接入（对话/预测/出题）
```

---

## 🏗 技术架构

```
┌─────────────────────────────────────────────────────────────┐
│                        表现层 (UI)                           │
│   ArkUI 声明式组件  ·  响应式状态管理  ·  动画与交互         │
├─────────────────────────────────────────────────────────────┤
│                        业务层                                │
│   真题管理  ·  AI预测引擎  ·  复习计划  ·  学习币系统        │
├──────────────────────┬──────────────────────────────────────┤
│      AI服务层         │           数据层                      │
│  GLM-4 / DeepSeek    │  @ohos.data.preferences (本地)        │
│  文心一言 API         │  @ohos.net.http (网络请求)            │
│  Prompt Engineering  │  REST API (后端服务)                  │
├──────────────────────┴──────────────────────────────────────┤
│                     鸿蒙系统能力                              │
│   FormExtensionAbility  ·  UIAbility  ·  DeviceManager      │
└─────────────────────────────────────────────────────────────┘
```

### 技术选型

| 分层 | 技术 | 说明 |
|------|------|------|
| UI框架 | ArkUI + ArkTS | 鸿蒙原生声明式UI，类型安全 |
| 状态管理 | `@State` / `@Prop` / `@Link` | ArkTS 内置响应式系统 |
| 网络请求 | `@ohos.net.http` | 封装为统一 HttpUtil 工具类 |
| 本地存储 | Map 内存 + 可扩展为 Preferences | 轻量级 KV 存储 |
| AI接入 | REST API（流式/非流式） | 兼容多家大模型，一键切换 |
| 桌面卡片 | FormExtensionAbility | 2×2 倒计时 + 4×2 预测宽卡 |
| 多端适配 | mediaQuery 断点 | 手机竖屏 / 平板横屏双栏 |

---

## 📱 鸿蒙生态特色

### 原子服务桌面卡片

用户无需打开App，桌面即可看到考试倒计时和AI预测考点：

```
┌─────────────────────────────────────────┐
│  数据库原理              │ 数据库原理    │
│                          │ ─────────── │
│       7                  │ 🎯 AI预测考点│
│                          │ 事务管理 ★★★★★│
│     天后考试             │ SQL查询  ★★★★★│
│  预测：事务管理 ★★★★★   │ 范式理论 ★★★★☆│
└──────────────────────────┴─────────────┘
     2×2 小卡片                4×2 宽卡片
```

### 平板双栏响应式布局

```
手机（< 600vp）           平板（≥ 600vp）
┌──────────┐             ┌────────┬────────────────────┐
│  内容区  │             │ 导航栏 │    内容区          │
│          │             │ 🏠首页 │                    │
│          │    →        │ 🤖AI  │    动态切换        │
│          │             │ 👥社区 │                    │
├──────────┤             └────────┴────────────────────┘
│ 底部导航 │
└──────────┘
```

---

## 💰 商业模式

### 免费功能
- 上传真题资料 / 浏览真题
- 每日签到赚学习币
- 社区互动与排行榜
- 基础 AI 问答（10次/天）

### 会员权益

| 套餐 | 价格 | 权益 |
|------|------|------|
| 月会员 | ¥9.9/月 | 无限AI总结、考点预测、智能出卷、专属复习计划 |
| 季会员 | ¥24.9/季 | 月会员全部权益 + 优先客服 |
| 年会员 | ¥79.9/年 | 季会员全部权益 + 专属勋章 |

### 学习币体系

```
获取途径                    消耗途径
─────────────────────       ─────────────────────
上传真题      +10 币         解锁AI预测    20 币
上传笔记       +5 币         生成模拟卷    15 币
获得点赞       +2 币         下载真题       5 币
每日签到       +1 币
连续7天        +5 币（额外）
```

---

## 🗺 产品定位

```
                    AI能力强
                        ↑
                        │          ★ 考点星球
                        │         /
  校园真题少 ───────────┼─────────────────── 校园真题多
       夸克/知乎 ←      │      → Quizlet/考研帮
                        │
                    AI能力弱
```

> 考点星球是目前**唯一同时具备** AI大模型能力 × 校园真题共享 × 鸿蒙原生生态 的产品。

---

## 🔧 开发计划

- [x] 登录注册页面
- [x] 首页 + 真题列表 + 详情
- [x] AI 考点预测
- [x] 7天复习计划打卡
- [x] AI 对话搭子
- [x] AI 模拟卷生成与批改
- [x] 校园社区 + 学习币
- [x] 每日签到
- [x] 消息通知中心
- [x] 会员 + 学习币充值
- [x] 鸿蒙原子服务桌面卡片
- [x] 平板横屏双栏适配
- [ ] 后端 API 服务搭建
- [ ] 华为支付 SDK 对接
- [ ] 消息推送（考试前3天提醒）
- [ ] 分布式多设备流转

---

## 📁 项目结构

```
KaoDianXingQiu/
├── entry/
│   ├── src/main/
│   │   ├── ets/                  # ArkTS 源码
│   │   ├── resources/
│   │   │   └── base/
│   │   │       ├── element/      # string.json / color.json
│   │   │       ├── media/        # 图标资源
│   │   │       └── profile/      # main_pages.json
│   │   └── module.json5          # 模块配置
│   └── build-profile.json5
├── build-profile.json5
├── hvigorfile.ts
└── README.md
```

---

## 🤝 贡献指南

欢迎提交 Issue 和 Pull Request！

```bash
# Fork 本仓库后
git checkout -b feature/your-feature-name
git commit -m "feat: 添加XXX功能"
git push origin feature/your-feature-name
# 然后提交 Pull Request
```

**Commit 规范：**
- `feat:` 新功能
- `fix:` Bug修复
- `ui:` 界面调整
- `docs:` 文档更新
- `refactor:` 代码重构

---

## 📄 许可证

本项目基于 [MIT License](LICENSE) 开源。

---

<div align="center">

**考点星球** · 让备考不再迷茫

Made with ❤️ for HarmonyOS

⭐ 如果这个项目对你有帮助，请给一个 Star！

</div>
