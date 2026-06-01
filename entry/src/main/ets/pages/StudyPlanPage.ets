// 考点星球 - 7天专属复习计划页
// 功能：AI生成每日任务、进度追踪、完成打卡

interface DayPlan {
  day: number
  date: string
  title: string
  tasks: TaskItem[]
  isToday: boolean
  isDone: boolean
}

interface TaskItem {
  id: string
  content: string
  duration: number   // 分钟
  type: string       // 刷题/看视频/背知识点/做真题
  done: boolean
}

const STUDY_PLAN: DayPlan[] = [
  {
    day: 1, date: '今天', title: '事务管理专项',
    isToday: true, isDone: false,
    tasks: [
      { id: 't1', content: '复习ACID特性原理', duration: 30, type: '知识点', done: true },
      { id: 't2', content: '练习2021年事务大题', duration: 40, type: '刷题', done: true },
      { id: 't3', content: '并发控制习题×10', duration: 25, type: '刷题', done: false },
      { id: 't4', content: 'AI生成模拟题5道', duration: 20, type: 'AI练习', done: false },
    ]
  },
  {
    day: 2, date: '明天', title: 'SQL高级查询',
    isToday: false, isDone: false,
    tasks: [
      { id: 't5', content: '多表JOIN练习', duration: 35, type: '刷题', done: false },
      { id: 't6', content: '子查询与嵌套查询', duration: 30, type: '知识点', done: false },
      { id: 't7', content: '2022年SQL综合题', duration: 45, type: '真题', done: false },
    ]
  },
  {
    day: 3, date: '后天', title: '范式理论攻克',
    isToday: false, isDone: false,
    tasks: [
      { id: 't8', content: '1NF/2NF/3NF定义记忆', duration: 20, type: '知识点', done: false },
      { id: 't9', content: '函数依赖分析练习', duration: 40, type: '刷题', done: false },
      { id: 't10', content: '历年范式判断题×8', duration: 35, type: '真题', done: false },
    ]
  },
  {
    day: 4, date: '第4天', title: '索引与查询优化',
    isToday: false, isDone: false,
    tasks: [
      { id: 't11', content: 'B+树结构图示记忆', duration: 25, type: '知识点', done: false },
      { id: 't12', content: '索引类型对比总结', duration: 20, type: '知识点', done: false },
      { id: 't13', content: '查询优化综合题', duration: 40, type: '刷题', done: false },
    ]
  },
  {
    day: 5, date: '第5天', title: '综合冲刺训练',
    isToday: false, isDone: false,
    tasks: [
      { id: 't14', content: '2023年完整模拟卷', duration: 90, type: '真题', done: false },
      { id: 't15', content: '错题分析与总结', duration: 30, type: '复习', done: false },
    ]
  },
  {
    day: 6, date: '第6天', title: '查漏补缺',
    isToday: false, isDone: false,
    tasks: [
      { id: 't16', content: 'AI预测考点精讲', duration: 40, type: 'AI练习', done: false },
      { id: 't17', content: '薄弱考点专项突破', duration: 50, type: '刷题', done: false },
    ]
  },
  {
    day: 7, date: '考前一天', title: '轻松回顾',
    isToday: false, isDone: false,
    tasks: [
      { id: 't18', content: '知识框架思维导图回顾', duration: 30, type: '复习', done: false },
      { id: 't19', content: '高频考点速览', duration: 20, type: '知识点', done: false },
      { id: 't20', content: '放松休息，保持状态', duration: 0, type: '提醒', done: false },
    ]
  },
]

@Entry
@Component
struct StudyPlanPage {
  @State planData: DayPlan[] = STUDY_PLAN
  @State expandedDay: number = 1
  @State totalDone: number = 2
  @State totalTasks: number = 20

  typeColor(type: string): string {
    const map: Record<string, string> = {
      '知识点': '#EAF3DE',
      '刷题': '#FFF0EC',
      '真题': '#FFF8EC',
      'AI练习': '#E6F1FB',
      '复习': '#F0EAF5',
      '提醒': '#F5F5F5',
    }
    return map[type] ?? '#F5F5F5'
  }

  typeTextColor(type: string): string {
    const map: Record<string, string> = {
      '知识点': '#3B6D11',
      '刷题': '#993C1D',
      '真题': '#854F0B',
      'AI练习': '#185FA5',
      '复习': '#6B3A8A',
      '提醒': '#888888',
    }
    return map[type] ?? '#888888'
  }

  get progressPercent(): number {
    return Math.round(this.totalDone / this.totalTasks * 100)
  }

  build() {
    Column() {
      // Header
      Row() {
        Stack() {
          Circle().width(36).height(36).fill('rgba(255,255,255,0.15)')
          Text('←').fontSize(18).fontColor(Color.White)
        }
        .onClick(() => { /* router.back() */ })

        Column() {
          Text('7天专属复习计划')
            .fontSize(17)
            .fontWeight(FontWeight.Bold)
            .fontColor(Color.White)
            .textAlign(TextAlign.Center)
          Text('数据库原理 · AI定制')
            .fontSize(12)
            .fontColor('rgba(255,255,255,0.7)')
            .textAlign(TextAlign.Center)
        }
        .layoutWeight(1)
        .alignItems(HorizontalAlign.Center)

        Stack() {
          Circle().width(36).height(36).fill('#F2C84B')
          Text('王').fontSize(14).fontColor('#2D5A27').fontWeight(FontWeight.Bold)
        }
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 12, bottom: 16 })
      .backgroundColor('#2D5A27')

      // 总进度卡片
      Column({ space: 10 }) {
        Row() {
          Column({ space: 4 }) {
            Text('总体进度')
              .fontSize(13)
              .fontColor('rgba(255,255,255,0.7)')
            Text(`${this.progressPercent}%`)
              .fontSize(32)
              .fontWeight(FontWeight.Bold)
              .fontColor(Color.White)
          }
          .alignItems(HorizontalAlign.Start)
          .layoutWeight(1)

          Column({ space: 6 }) {
            Row({ space: 4 }) {
              Text('✅').fontSize(13)
              Text(`已完成 ${this.totalDone}/${this.totalTasks} 个任务`)
                .fontSize(12)
                .fontColor('rgba(255,255,255,0.8)')
            }
            Row({ space: 4 }) {
              Text('⏰').fontSize(13)
              Text('距考试还剩 7 天')
                .fontSize(12)
                .fontColor('#F2C84B')
            }
          }
          .alignItems(HorizontalAlign.End)
        }
        .width('100%')

        // 进度条
        Stack({ alignContent: Alignment.Start }) {
          Row()
            .width('100%')
            .height(8)
            .backgroundColor('rgba(255,255,255,0.2)')
            .borderRadius(4)
          Row()
            .width(`${this.progressPercent}%`)
            .height(8)
            .backgroundColor('#F2C84B')
            .borderRadius(4)
        }
        .width('100%')
      }
      .width('100%')
      .padding({ left: 20, right: 20, top: 14, bottom: 18 })
      .backgroundColor('#2D5A27')
      .borderRadius({ bottomLeft: 24, bottomRight: 24 })

      // 7天计划列表
      Scroll() {
        Column({ space: 10 }) {
          ForEach(this.planData, (day: DayPlan) => {
            DayPlanCard({
              plan: day,
              isExpanded: this.expandedDay === day.day,
              typeColor: (t: string) => this.typeColor(t),
              typeTextColor: (t: string) => this.typeTextColor(t),
              onToggle: () => {
                this.expandedDay = this.expandedDay === day.day ? -1 : day.day
              },
              onTaskDone: (taskId: string) => {
                // 切换任务完成状态
                this.planData = this.planData.map((d: DayPlan) => {
                  if (d.day === day.day) {
                    d.tasks = d.tasks.map((t: TaskItem) => {
                      if (t.id === taskId) {
                        const wasDone = t.done
                        t.done = !t.done
                        this.totalDone += t.done ? 1 : -1
                      }
                      return t
                    })
                  }
                  return d
                })
              }
            })
          })

          Blank().height(24)
        }
        .padding({ left: 20, right: 20, top: 14 })
      }
      .scrollBar(BarState.Off)
      .layoutWeight(1)
      .backgroundColor('#F5F0E8')
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F0E8')
  }
}

// 单天计划卡片
@Component
struct DayPlanCard {
  plan: DayPlan = { day: 0, date: '', title: '', tasks: [], isToday: false, isDone: false }
  isExpanded: boolean = false
  typeColor: (t: string) => string = () => '#F5F5F5'
  typeTextColor: (t: string) => string = () => '#888888'
  onToggle: () => void = () => {}
  onTaskDone: (taskId: string) => void = () => {}

  get doneTasks(): number {
    return this.plan.tasks.filter((t: TaskItem) => t.done).length
  }

  get totalMin(): number {
    return this.plan.tasks.reduce((s: number, t: TaskItem) => s + t.duration, 0)
  }

  build() {
    Column() {
      // 卡片头部（点击展开/收起）
      Row({ space: 10 }) {
        // 天数圆圈
        Stack() {
          Circle()
            .width(40)
            .height(40)
            .fill(this.plan.isToday ? '#E8734A' : (this.doneTasks === this.plan.tasks.length ? '#2D5A27' : '#f0ece4'))
          Text(`${this.plan.day}`)
            .fontSize(15)
            .fontWeight(FontWeight.Bold)
            .fontColor(this.plan.isToday || this.doneTasks === this.plan.tasks.length ? Color.White : '#AAAAAA')
        }

        Column({ space: 4 }) {
          Row({ space: 6 }) {
            Text(this.plan.date)
              .fontSize(11)
              .fontColor(this.plan.isToday ? '#E8734A' : '#AAAAAA')
              .fontWeight(this.plan.isToday ? FontWeight.Bold : FontWeight.Normal)
            if (this.plan.isToday) {
              Text('今日')
                .fontSize(10)
                .fontColor(Color.White)
                .padding({ left: 6, right: 6, top: 2, bottom: 2 })
                .backgroundColor('#E8734A')
                .borderRadius(4)
            }
          }
          Text(this.plan.title)
            .fontSize(15)
            .fontWeight(FontWeight.Bold)
            .fontColor('#1a1a1a')
        }
        .layoutWeight(1)
        .alignItems(HorizontalAlign.Start)

        Column({ space: 4 }) {
          Text(`${this.doneTasks}/${this.plan.tasks.length}`)
            .fontSize(12)
            .fontColor(this.doneTasks > 0 ? '#2D5A27' : '#AAAAAA')
            .fontWeight(FontWeight.Bold)
          Text(this.totalMin > 0 ? `${this.totalMin}分钟` : '轻松')
            .fontSize(11)
            .fontColor('#AAAAAA')
        }
        .alignItems(HorizontalAlign.End)

        Text(this.isExpanded ? '▲' : '▼')
          .fontSize(12)
          .fontColor('#AAAAAA')
      }
      .width('100%')
      .padding({ left: 14, right: 14, top: 14, bottom: this.isExpanded ? 10 : 14 })
      .onClick(() => { this.onToggle() })

      // 展开的任务列表
      if (this.isExpanded) {
        Divider().strokeWidth(1).color('#f5f0e8').margin({ left: 14, right: 14 })

        Column() {
          ForEach(this.plan.tasks, (task: TaskItem, index: number) => {
            Row({ space: 10 }) {
              // 勾选框
              Stack() {
                Circle()
                  .width(22)
                  .height(22)
                  .fill(task.done ? '#2D5A27' : 'transparent')
                  .border({ width: task.done ? 0 : 1.5, color: '#CCCCCC' })
                if (task.done) {
                  Text('✓').fontSize(12).fontColor(Color.White)
                }
              }
              .onClick(() => { this.onTaskDone(task.id) })

              Column({ space: 4 }) {
                Text(task.content)
                  .fontSize(13)
                  .fontColor(task.done ? '#AAAAAA' : '#1a1a1a')
                  .decoration({ type: task.done ? TextDecorationType.LineThrough : TextDecorationType.None, color: '#AAAAAA' })
                Row({ space: 6 }) {
                  Text(task.type)
                    .fontSize(10)
                    .fontColor(this.typeTextColor(task.type))
                    .padding({ left: 6, right: 6, top: 2, bottom: 2 })
                    .backgroundColor(this.typeColor(task.type))
                    .borderRadius(4)
                  if (task.duration > 0) {
                    Text(`${task.duration}分钟`)
                      .fontSize(11)
                      .fontColor('#AAAAAA')
                  }
                }
              }
              .layoutWeight(1)
              .alignItems(HorizontalAlign.Start)
            }
            .width('100%')
            .padding({ top: 10, bottom: 10 })
            .border({ width: { bottom: index < this.plan.tasks.length - 1 ? 1 : 0 }, color: '#f5f0e8' })
            .alignItems(VerticalAlign.Center)
          })
        }
        .width('100%')
        .padding({ left: 14, right: 14, bottom: 12 })
      }
    }
    .width('100%')
    .backgroundColor(Color.White)
    .borderRadius(16)
    .shadow({ radius: 6, color: 'rgba(0,0,0,0.05)', offsetX: 0, offsetY: 2 })
  }
}
