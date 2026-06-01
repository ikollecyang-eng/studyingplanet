// 考点星球 - 真题详情页
// 功能：试卷封面、AI考点分析、高频题型、操作按钮

interface TopicItem {
  name: string
  percent: number
  color: string
}

interface FreqItem {
  title: string
  count: number
  type: string
}

interface CommentItem {
  avatar: string
  name: string
  time: string
  content: string
  likes: number
}

const TOPICS: TopicItem[] = [
  { name: '事务管理', percent: 35, color: '#E8734A' },
  { name: 'SQL查询', percent: 28, color: '#2D5A27' },
  { name: '范式理论', percent: 22, color: '#F2C84B' },
  { name: '索引优化', percent: 15, color: '#8BAF7C' },
]

const FREQ_ITEMS: FreqItem[] = [
  { title: '事务ACID特性证明', count: 4, type: '大题' },
  { title: 'SQL多表连接查询', count: 3, type: '综合' },
  { title: '第三范式判断与分解', count: 3, type: '计算' },
  { title: 'B+树索引查找过程', count: 2, type: '简答' },
]

const COMMENTS: CommentItem[] = [
  { avatar: '李', name: '李学姐', time: '3天前', content: '这份真题超级有用！事务那道大题今年原题重现，强烈推荐！', likes: 28 },
  { avatar: '张', name: '张同学', time: '5天前', content: 'AI分析的考点分布很准，按这个复习感觉稳了', likes: 15 },
]

@Entry
@Component
struct PaperDetailPage {
  @State isFavorite: boolean = false
  @State activeTab: number = 0
  private tabs: string[] = ['考点分析', '高频题型', '评论']

  build() {
    Column() {
      // 封面区域
      Stack({ alignContent: Alignment.TopStart }) {
        // 背景插画区
        Column() {
          Text('🗃️')
            .fontSize(72)
            .margin({ top: 40 })
          Blank().height(20)
        }
        .width('100%')
        .height(220)
        .backgroundColor('#ffd6b0')
        .alignItems(HorizontalAlign.Center)
        .justifyContent(FlexAlign.Center)
        .borderRadius({ bottomLeft: 24, bottomRight: 24 })

        // 返回 + 收藏
        Row() {
          Stack() {
            Circle()
              .width(36)
              .height(36)
              .fill('rgba(255,255,255,0.8)')
            Text('←')
              .fontSize(18)
              .fontColor('#1a1a1a')
          }
          .onClick(() => { /* router.back() */ })

          Blank()

          Stack() {
            Circle()
              .width(36)
              .height(36)
              .fill(this.isFavorite ? '#E8734A' : 'rgba(255,255,255,0.8)')
            Text(this.isFavorite ? '♥' : '♡')
              .fontSize(16)
              .fontColor(this.isFavorite ? Color.White : '#1a1a1a')
          }
          .onClick(() => { this.isFavorite = !this.isFavorite })
        }
        .width('100%')
        .padding({ left: 16, right: 16, top: 48 })
      }
      .width('100%')

      Scroll() {
        Column({ space: 0 }) {
          // 标题信息
          Column({ space: 6 }) {
            Row({ space: 8 }) {
              Text('数据库原理')
                .fontSize(20)
                .fontWeight(FontWeight.Bold)
                .fontColor('#1a1a1a')
              Text('2023期末')
                .fontSize(12)
                .fontColor('#E8734A')
                .padding({ left: 8, right: 8, top: 3, bottom: 3 })
                .backgroundColor('#FFF0EC')
                .borderRadius(6)
            }

            Row({ space: 6 }) {
              Text('🏫')
              Text('南京大学 · 软件学院')
                .fontSize(13)
                .fontColor('#666666')
            }

            Row({ space: 16 }) {
              Row({ space: 4 }) {
                Text('⭐').fontSize(13)
                Text('4.8').fontSize(13).fontColor('#1a1a1a').fontWeight(FontWeight.Medium)
              }
              Row({ space: 4 }) {
                Text('👁').fontSize(13)
                Text('2,341次浏览').fontSize(13).fontColor('#888888')
              }
              Row({ space: 4 }) {
                Text('⬇').fontSize(13)
                Text('876次下载').fontSize(13).fontColor('#888888')
              }
            }

            // 上传者信息
            Row({ space: 8 }) {
              Stack() {
                Circle().width(32).height(32).fill('#F2C84B')
                Text('李').fontSize(13).fontColor('#2D5A27').fontWeight(FontWeight.Bold)
              }
              Column({ space: 2 }) {
                Text('By 李学姐').fontSize(13).fontColor('#1a1a1a').fontWeight(FontWeight.Medium)
                Text('2022级计算机专业').fontSize(11).fontColor('#888888')
              }
              .alignItems(HorizontalAlign.Start)
              .layoutWeight(1)

              Text('关注')
                .fontSize(12)
                .fontColor('#2D5A27')
                .padding({ left: 12, right: 12, top: 4, bottom: 4 })
                .border({ width: 1, color: '#2D5A27' })
                .borderRadius(10)
            }
          }
          .width('100%')
          .padding({ left: 20, right: 20, top: 16, bottom: 16 })
          .backgroundColor(Color.White)

          // 三个操作按钮
          Row({ space: 10 }) {
            ActionBtn({ icon: '🎫', label: '查看试卷', isPrimary: true })
            ActionBtn({ icon: '🏨', label: '下载PDF', isPrimary: false })
            ActionBtn({ icon: '🍽', label: 'AI解析', isPrimary: false })
          }
          .width('100%')
          .padding({ left: 20, right: 20, top: 12, bottom: 12 })
          .backgroundColor(Color.White)
          .border({ width: { top: 1 }, color: '#f5f0e8' })

          // Tab切换
          Row() {
            ForEach(this.tabs, (tab: string, index: number) => {
              Column() {
                Text(tab)
                  .fontSize(14)
                  .fontColor(this.activeTab === index ? '#E8734A' : '#888888')
                  .fontWeight(this.activeTab === index ? FontWeight.Bold : FontWeight.Normal)
                  .padding({ top: 10, bottom: 10 })
                if (this.activeTab === index) {
                  Divider()
                    .strokeWidth(2)
                    .color('#E8734A')
                    .width(24)
                    .borderRadius(1)
                    .margin({ bottom: 2 })
                }
              }
              .layoutWeight(1)
              .alignItems(HorizontalAlign.Center)
              .onClick(() => { this.activeTab = index })
            })
          }
          .width('100%')
          .backgroundColor(Color.White)
          .border({ width: { top: 1, bottom: 1 }, color: '#f5f0e8' })

          // Tab内容
          if (this.activeTab === 0) {
            TopicAnalysisTab({ topics: TOPICS })
          } else if (this.activeTab === 1) {
            FreqTab({ items: FREQ_ITEMS })
          } else {
            CommentTab({ comments: COMMENTS })
          }

          Blank().height(24)
        }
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

// 操作按钮
@Component
struct ActionBtn {
  @Prop icon: string
  @Prop label: string
  @Prop isPrimary: boolean

  build() {
    Column({ space: 4 }) {
      Text(this.icon).fontSize(20)
      Text(this.label)
        .fontSize(12)
        .fontColor(this.isPrimary ? Color.White : '#555555')
    }
    .layoutWeight(1)
    .padding({ top: 10, bottom: 10 })
    .alignItems(HorizontalAlign.Center)
    .backgroundColor(this.isPrimary ? '#E8734A' : '#F5F0E8')
    .borderRadius(12)
  }
}

// 考点分析Tab
@Component
struct TopicAnalysisTab {
  topics: TopicItem[] = []

  build() {
    Column({ space: 12 }) {
      // 环形图占位 + 图例
      Row({ space: 20 }) {
        // 模拟饼图（用色块堆叠示意）
        Stack() {
          Circle().width(100).height(100).fill('#f0ece4')
          // 色块分段模拟饼图
          Column() {
            ForEach(this.topics, (t: TopicItem) => {
              Row()
                .width(100)
                .height(t.percent)
                .backgroundColor(t.color)
                .opacity(0.85)
            })
          }
          .width(100)
          .height(100)
          .clip(true)
          .borderRadius(50)

          Circle().width(54).height(54).fill(Color.White)
          Text('考点\n分布')
            .fontSize(11)
            .fontColor('#888888')
            .textAlign(TextAlign.Center)
        }
        .width(100)
        .height(100)

        // 图例
        Column({ space: 8 }) {
          ForEach(this.topics, (t: TopicItem) => {
            Row({ space: 8 }) {
              Row()
                .width(10)
                .height(10)
                .backgroundColor(t.color)
                .borderRadius(2)
              Text(t.name)
                .fontSize(13)
                .fontColor('#1a1a1a')
                .layoutWeight(1)
              Text(`${t.percent}%`)
                .fontSize(13)
                .fontColor(t.color)
                .fontWeight(FontWeight.Bold)
            }
            .width('100%')
          })
        }
        .layoutWeight(1)
        .alignItems(HorizontalAlign.Start)
      }
      .width('100%')

      // 进度条详情
      Column({ space: 10 }) {
        ForEach(this.topics, (t: TopicItem) => {
          Column({ space: 4 }) {
            Row() {
              Text(t.name).fontSize(13).fontColor('#1a1a1a').layoutWeight(1)
              Text(`${t.percent}%`).fontSize(12).fontColor(t.color).fontWeight(FontWeight.Bold)
            }
            Stack({ alignContent: Alignment.Start }) {
              Row().width('100%').height(8).backgroundColor('#f0ece4').borderRadius(4)
              Row().width(`${t.percent}%`).height(8).backgroundColor(t.color).borderRadius(4)
            }
          }
          .width('100%')
        })
      }
      .width('100%')
    }
    .width('100%')
    .padding(20)
    .margin({ top: 12, left: 20, right: 20 })
    .backgroundColor(Color.White)
    .borderRadius(16)
  }
}

// 高频题型Tab
@Component
struct FreqTab {
  items: FreqItem[] = []

  build() {
    Column({ space: 0 }) {
      Column() {
        ForEach(this.items, (item: FreqItem, index: number) => {
          Row({ space: 12 }) {
            Column() {
              Text(`${index + 1}`)
                .fontSize(13)
                .fontColor(index < 3 ? '#E8734A' : '#AAAAAA')
                .fontWeight(FontWeight.Bold)
                .width(24)
                .textAlign(TextAlign.Center)
            }

            Column({ space: 4 }) {
              Text(item.title)
                .fontSize(14)
                .fontColor('#1a1a1a')
                .fontWeight(FontWeight.Medium)
              Row({ space: 8 }) {
                Text(item.type)
                  .fontSize(11)
                  .fontColor('#E8734A')
                  .padding({ left: 6, right: 6, top: 2, bottom: 2 })
                  .backgroundColor('#FFF0EC')
                  .borderRadius(4)
                Text(`出现${item.count}次`)
                  .fontSize(11)
                  .fontColor('#888888')
              }
            }
            .layoutWeight(1)
            .alignItems(HorizontalAlign.Start)

            Column({ space: 2 }) {
              ForEach(Array.from({ length: item.count }), () => {
                Row()
                  .width(6)
                  .height(6)
                  .backgroundColor('#E8734A')
                  .borderRadius(3)
              })
            }
          }
          .width('100%')
          .padding({ top: 14, bottom: 14 })
          .border({ width: { bottom: index < this.items.length - 1 ? 1 : 0 }, color: '#f5f0e8' })
        })
      }
      .width('100%')
      .padding({ left: 16, right: 16 })
      .backgroundColor(Color.White)
      .borderRadius(16)
    }
    .padding({ left: 20, right: 20 })
    .margin({ top: 12 })
  }
}

// 评论Tab
@Component
struct CommentTab {
  comments: CommentItem[] = []

  build() {
    Column({ space: 0 }) {
      Column() {
        ForEach(this.comments, (c: CommentItem, index: number) => {
          Row({ space: 10 }) {
            Stack() {
              Circle().width(36).height(36).fill('#8BAF7C')
              Text(c.avatar).fontSize(14).fontColor(Color.White).fontWeight(FontWeight.Bold)
            }
            Column({ space: 6 }) {
              Row() {
                Text(c.name).fontSize(13).fontWeight(FontWeight.Bold).fontColor('#1a1a1a').layoutWeight(1)
                Text(c.time).fontSize(11).fontColor('#AAAAAA')
              }
              Text(c.content).fontSize(13).fontColor('#444444').lineHeight(20)
              Row({ space: 4 }) {
                Text('👍').fontSize(13)
                Text(`${c.likes}`).fontSize(12).fontColor('#888888')
              }
            }
            .layoutWeight(1)
            .alignItems(HorizontalAlign.Start)
          }
          .width('100%')
          .padding({ top: 14, bottom: 14 })
          .border({ width: { bottom: index < this.comments.length - 1 ? 1 : 0 }, color: '#f5f0e8' })
          .alignItems(VerticalAlign.Top)
        })
      }
      .width('100%')
      .padding({ left: 16, right: 16 })
      .backgroundColor(Color.White)
      .borderRadius(16)

      // 写评论输入框
      Row({ space: 10 }) {
        TextInput({ placeholder: '写下你的复习心得...' })
          .fontSize(13)
          .backgroundColor('#F5F0E8')
          .borderRadius(20)
          .layoutWeight(1)
          .border({ width: 0 })
        Text('发送')
          .fontSize(13)
          .fontColor(Color.White)
          .padding({ left: 16, right: 16, top: 8, bottom: 8 })
          .backgroundColor('#E8734A')
          .borderRadius(20)
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 12 })
    }
    .padding({ left: 20, right: 20 })
    .margin({ top: 12 })
  }
}
