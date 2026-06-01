import router from '@ohos.router'

interface RewardItem {
  days: number
  coin: number
  label: string
}

const REWARDS: RewardItem[] = [
  { days: 1, coin: 1, label: '第1天' },
  { days: 3, coin: 2, label: '第3天' },
  { days: 5, coin: 3, label: '第5天' },
  { days: 7, coin: 5, label: '第7天' },
]

const WEEK_LABELS: string[] = ['周一', '周二', '周三', '周四', '周五', '周六', '周日']

@Entry
@Component
struct CheckInPage {
  @State checkedToday: boolean = false
  @State userCoins: number = 128
  @State streak: number = 6
  @State showAnim: boolean = false
  @State tab: number = 0

  get todayReward(): number {
    return this.streak >= 7 ? 5 : 1
  }

  doCheckIn() {
    if (this.checkedToday) return
    this.showAnim = true
    this.checkedToday = true
    this.streak += 1
    this.userCoins += this.todayReward
    setTimeout(() => { this.showAnim = false }, 1500)
  }

  build() {
    Stack({ alignContent: Alignment.TopStart }) {
      Column() {
        Row() {
          Stack() {
            Circle().width(36).height(36).fill('rgba(255,255,255,0.15)')
            Text('←').fontSize(18).fontColor(Color.White)
          }
          .onClick(() => { router.back() })

          Text('每日签到')
            .fontSize(17).fontWeight(FontWeight.Bold).fontColor(Color.White)
            .layoutWeight(1).textAlign(TextAlign.Center)

          Column().width(36)
        }
        .width('100%').padding({ left: 16, right: 16, top: 12 })

        Row() {
          Column({ space: 4 }) {
            Text(this.streak.toString()).fontSize(40).fontWeight(FontWeight.Bold).fontColor(Color.White)
            Text('连续签到天数').fontSize(12).fontColor('rgba(255,255,255,0.7)')
          }
          .layoutWeight(1).alignItems(HorizontalAlign.Center)

          Divider().vertical(true).height(50).strokeWidth(1).color('rgba(255,255,255,0.2)')

          Column({ space: 4 }) {
            Text(this.userCoins.toString()).fontSize(40).fontWeight(FontWeight.Bold).fontColor('#F2C84B')
            Text('我的学习币').fontSize(12).fontColor('rgba(255,255,255,0.7)')
          }
          .layoutWeight(1).alignItems(HorizontalAlign.Center)
        }
        .width('100%').padding({ top: 16, bottom: 20 })

        Scroll() {
          Column({ space: 14 }) {
            // 签到按钮
            Column({ space: 8 }) {
              Text(this.checkedToday ? '🎉' : '🌟').fontSize(44)
              Text(this.checkedToday ? '今日已签到！' : '点击签到')
                .fontSize(17).fontWeight(FontWeight.Bold)
                .fontColor(this.checkedToday ? '#2D5A27' : Color.White)
              Text(this.checkedToday ? '已获得 +' + this.todayReward + ' 学习币' : '签到得 +' + this.todayReward + ' 学习币')
                .fontSize(13).fontColor(this.checkedToday ? '#8BAF7C' : 'rgba(255,255,255,0.8)')
            }
            .width('100%').padding({ top: 26, bottom: 26 })
            .backgroundColor(this.checkedToday ? '#EAF3DE' : '#E8734A')
            .borderRadius(20).alignItems(HorizontalAlign.Center)
            .border({ width: this.checkedToday ? 2 : 0, color: '#8BAF7C' })
            .onClick(() => { this.doCheckIn() })

            // 连续签到奖励
            Column({ space: 10 }) {
              Text('🎁 连续签到奖励').fontSize(14).fontWeight(FontWeight.Bold).fontColor('#1a1a1a').width('100%')
              Row({ space: 6 }) {
                ForEach(REWARDS, (item: RewardItem) => {
                  Column({ space: 4 }) {
                    Stack() {
                      Circle().width(36).height(36).fill(this.streak >= item.days ? '#F2C84B' : '#f0ece4')
                      Text(this.streak >= item.days ? '✓' : item.days.toString())
                        .fontSize(13).fontColor(this.streak >= item.days ? '#2D5A27' : '#AAAAAA').fontWeight(FontWeight.Bold)
                    }
                    Text(item.label).fontSize(10).fontColor('#888888')
                    Text('+' + item.coin + '币').fontSize(11).fontColor('#E8734A').fontWeight(FontWeight.Bold)
                  }
                  .layoutWeight(1).alignItems(HorizontalAlign.Center)
                  .padding({ top: 10, bottom: 10 })
                  .backgroundColor(this.streak >= item.days ? '#FFF8EC' : Color.White)
                  .borderRadius(12)
                  .border({ width: 1, color: this.streak >= item.days ? '#F2C84B' : '#f0ece4' })
                })
              }
              .width('100%')
            }
            .width('100%').padding(16).backgroundColor(Color.White).borderRadius(16)

            // 本周签到
            Column({ space: 12 }) {
              Row() {
                Text('本周').fontSize(13).fontColor(this.tab === 0 ? '#E8734A' : '#888888')
                  .fontWeight(this.tab === 0 ? FontWeight.Bold : FontWeight.Normal)
                  .onClick(() => { this.tab = 0 })
                Text('  ').fontSize(13)
                Text('本月').fontSize(13).fontColor(this.tab === 1 ? '#E8734A' : '#888888')
                  .fontWeight(this.tab === 1 ? FontWeight.Bold : FontWeight.Normal)
                  .onClick(() => { this.tab = 1 })
              }
              .width('100%')

              if (this.tab === 0) {
                Row({ space: 6 }) {
                  ForEach(WEEK_LABELS, (label: string, idx: number) => {
                    Column({ space: 5 }) {
                      Stack() {
                        Circle().width(36).height(36)
                          .fill(idx === 5 && this.checkedToday ? '#2D5A27' : idx < 5 ? '#EAF3DE' : '#f5f0e8')
                        Text(idx <= 5 || (idx === 5 && !this.checkedToday) ? '✓' : '')
                          .fontSize(14).fontColor('#2D5A27').fontWeight(FontWeight.Bold)
                      }
                      Text(label).fontSize(10).fontColor(idx === 5 ? '#E8734A' : '#888888')
                    }
                    .layoutWeight(1).alignItems(HorizontalAlign.Center)
                  })
                }
                .width('100%')
              }
            }
            .width('100%').padding(16).backgroundColor(Color.White).borderRadius(16)

            Row({ space: 10 }) {
              Text('💡').fontSize(16)
              Text('学习币可兑换 AI预测、模拟卷生成等权益').fontSize(13).fontColor('#7a5a00').layoutWeight(1)
              Text('去兑换').fontSize(12).fontColor(Color.White)
                .padding({ left: 10, right: 10, top: 5, bottom: 5 })
                .backgroundColor('#E8734A').borderRadius(8)
                .onClick(() => { router.pushUrl({ url: 'pages/MemberPage' }) })
            }
            .width('100%').padding(14)
            .backgroundColor('#FFF8EC').border({ width: 1, color: '#F2C84B' }).borderRadius(16)

            Column().height(24)
          }
          .padding({ left: 20, right: 20, top: 16 })
        }
        .scrollBar(BarState.Off)
        .layoutWeight(1)
        .backgroundColor('#F5F0E8')
      }
      .width('100%').height('100%')
      .backgroundColor('#2D5A27')

      if (this.showAnim) {
        Column({ space: 10 }) {
          Text('🎉').fontSize(64)
          Text('+' + this.todayReward + ' 学习币').fontSize(24).fontWeight(FontWeight.Bold).fontColor('#E8734A')
          Text('签到成功！').fontSize(16).fontColor('#1a1a1a')
        }
        .width('100%').height('100%')
        .backgroundColor('rgba(255,255,255,0.92)')
        .justifyContent(FlexAlign.Center).alignItems(HorizontalAlign.Center)
      }
    }
    .width('100%').height('100%')
  }
}
