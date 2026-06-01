import router from '@ohos.router'

interface NotifItem {
  id: string
  type: string
  title: string
  body: string
  time: string
  read: boolean
  actionUrl: string
}

const MOCK_NOTIFS: NotifItem[] = [
  { id: 'n1', type: 'exam_remind', read: false, title: '⏰ 考试提醒', body: '数据库原理期末考试还有 3 天，今日复习任务：事务管理章节', time: '刚刚', actionUrl: 'pages/StudyPlanPage' },
  { id: 'n2', type: 'ai', read: false, title: '🤖 AI预测更新', body: 'AI已根据最新真题更新考点预测，事务管理命中概率提升至 92%', time: '10分钟前', actionUrl: 'pages/Index' },
  { id: 'n3', type: 'like', read: false, title: '👍 有人点赞了你', body: '你上传的「数据库原理2023期末」获得了 5 个新点赞，已获得 +10 学习币', time: '1小时前', actionUrl: 'pages/Index' },
  { id: 'n4', type: 'comment', read: true, title: '💬 新评论', body: '李学姐 评论了你的真题：这份超有用！事务那题今年原题重现！', time: '3小时前', actionUrl: 'pages/Index' },
  { id: 'n5', type: 'coin', read: true, title: '🪙 学习币到账', body: '你的资料被下载 10 次，获得奖励 +20 学习币，当前余额 148 币', time: '昨天', actionUrl: 'pages/MemberPage' },
  { id: 'n6', type: 'system', read: true, title: '🌟 系统公告', body: '考点星球 v1.2.0 更新：新增 AI 对话搭子功能！', time: '3天前', actionUrl: '' },
]

@Entry
@Component
struct NotificationPage {
  @State notifs: NotifItem[] = MOCK_NOTIFS
  @State filterType: string = 'all'

  get unreadCount(): number {
    return this.notifs.filter(n => !n.read).length
  }

  get displayNotifs(): NotifItem[] {
    if (this.filterType === 'all') return this.notifs
    return this.notifs.filter(n => n.type === this.filterType)
  }

  markAllRead() {
    const updated: NotifItem[] = []
    for (let i = 0; i < this.notifs.length; i++) {
      const n = this.notifs[i]
      const item: NotifItem = { id: n.id, type: n.type, title: n.title, body: n.body, time: n.time, read: true, actionUrl: n.actionUrl }
      updated.push(item)
    }
    this.notifs = updated
  }

  markRead(id: string) {
    const updated: NotifItem[] = []
    for (let i = 0; i < this.notifs.length; i++) {
      const n = this.notifs[i]
      if (n.id === id) {
        const item: NotifItem = { id: n.id, type: n.type, title: n.title, body: n.body, time: n.time, read: true, actionUrl: n.actionUrl }
        updated.push(item)
      } else {
        updated.push(n)
      }
    }
    this.notifs = updated
  }

  typeIcon(type: string): string {
    if (type === 'exam_remind') return '⏰'
    if (type === 'ai') return '🤖'
    if (type === 'like') return '👍'
    if (type === 'comment') return '💬'
    if (type === 'coin') return '🪙'
    return '🌟'
  }

  typeBg(type: string): string {
    if (type === 'exam_remind') return '#FFF0EC'
    if (type === 'ai') return '#E6F1FB'
    if (type === 'comment') return '#EAF3DE'
    if (type === 'coin') return '#FFF8EC'
    return '#F0EAF5'
  }

  build() {
    Column() {
      Row() {
        Stack() {
          Circle().width(36).height(36).fill('rgba(255,255,255,0.15)')
          Text('←').fontSize(18).fontColor(Color.White)
        }
        .onClick(() => { router.back() })

        Column({ space: 2 }) {
          Text('消息通知').fontSize(17).fontWeight(FontWeight.Bold).fontColor(Color.White)
          if (this.unreadCount > 0) {
            Text(this.unreadCount + ' 条未读').fontSize(12).fontColor('rgba(255,255,255,0.7)')
          }
        }
        .layoutWeight(1).alignItems(HorizontalAlign.Center)

        Text('全部已读').fontSize(13).fontColor('rgba(255,255,255,0.8)')
          .onClick(() => { this.markAllRead() })
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 12, bottom: 16 })
      .backgroundColor('#2D5A27')
      .borderRadius({ bottomLeft: 24, bottomRight: 24 })

      // 筛选标签
      Scroll() {
        Row({ space: 8 }) {
          ForEach(
            ['all', 'exam_remind', 'ai', 'like', 'coin', 'system'],
            (typeKey: string) => {
              Text(typeKey === 'all' ? '全部' : typeKey === 'exam_remind' ? '⏰ 考试' : typeKey === 'ai' ? '🤖 AI' : typeKey === 'like' ? '👍 互动' : typeKey === 'coin' ? '🪙 学习币' : '🌟 系统')
                .fontSize(12)
                .padding({ left: 12, right: 12, top: 6, bottom: 6 })
                .backgroundColor(this.filterType === typeKey ? '#E8734A' : Color.White)
                .fontColor(this.filterType === typeKey ? Color.White : '#555555')
                .borderRadius(20)
                .onClick(() => { this.filterType = typeKey })
            }
          )
        }
        .padding({ left: 16, right: 16, top: 12, bottom: 8 })
      }
      .scrollable(ScrollDirection.Horizontal)
      .scrollBar(BarState.Off)

      List({ space: 8 }) {
        ForEach(this.displayNotifs, (notif: NotifItem) => {
          ListItem() {
            Row({ space: 12 }) {
              Stack() {
                Circle().width(44).height(44).fill(this.typeBg(notif.type))
                Text(this.typeIcon(notif.type)).fontSize(20)
                if (!notif.read) {
                  Circle().width(10).height(10).fill('#E8734A').position({ x: 32, y: 0 })
                }
              }
              .width(44).height(44)

              Column({ space: 4 }) {
                Row() {
                  Text(notif.title)
                    .fontSize(14)
                    .fontWeight(notif.read ? FontWeight.Normal : FontWeight.Bold)
                    .fontColor('#1a1a1a').layoutWeight(1).maxLines(1)
                  Text(notif.time).fontSize(11).fontColor('#AAAAAA')
                }
                Text(notif.body)
                  .fontSize(13).fontColor(notif.read ? '#888888' : '#333333')
                  .lineHeight(20).maxLines(2)
              }
              .layoutWeight(1).alignItems(HorizontalAlign.Start)
            }
            .width('100%').padding(14)
            .backgroundColor(notif.read ? Color.White : '#FFFBF7')
            .borderRadius(14)
            .border({ width: notif.read ? 0 : 1, color: '#FFE4D0' })
            .onClick(() => {
              this.markRead(notif.id)
              if (notif.actionUrl.length > 0) {
                router.pushUrl({ url: notif.actionUrl })
              }
            })
          }
        })
        ListItem() { Column().height(24) }
      }
      .width('100%').layoutWeight(1)
      .padding({ left: 16, right: 16, top: 4 })
    }
    .width('100%').height('100%').backgroundColor('#F5F0E8')
  }
}
