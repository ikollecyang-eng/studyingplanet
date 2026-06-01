import router from '@ohos.router'

@Component
export struct ProfilePage {
  @State coins: number = 128
  @State uploadCount: number = 12
  @State likeCount: number = 48

  build() {
    Column() {
      Row() {
        Column() {
          Text('个人中心')
            .fontSize(11).fontColor('rgba(255,255,255,0.7)')
          Text('我的学习档案')
            .fontSize(18).fontWeight(FontWeight.Bold).fontColor(Color.White)
        }
        .alignItems(HorizontalAlign.Start)
        .layoutWeight(1)

        Stack() {
          Circle().width(48).height(48).fill('#F2C84B')
          Text('王').fontSize(20).fontColor('#2D5A27').fontWeight(FontWeight.Bold)
        }
      }
      .width('100%')
      .padding({ left: 20, right: 20, top: 12, bottom: 20 })
      .backgroundColor('#2D5A27')
      .borderRadius({ bottomLeft: 24, bottomRight: 24 })

      Scroll() {
        Column({ space: 12 }) {
          Row() {
            Column({ space: 4 }) {
              Text(this.coins.toString())
                .fontSize(24).fontWeight(FontWeight.Bold).fontColor('#E8734A')
              Text('学习币').fontSize(12).fontColor('#888888')
            }
            .layoutWeight(1).alignItems(HorizontalAlign.Center)

            Divider().vertical(true).height(40).strokeWidth(1).color('#f5f0e8')

            Column({ space: 4 }) {
              Text(this.uploadCount.toString())
                .fontSize(24).fontWeight(FontWeight.Bold).fontColor('#2D5A27')
              Text('上传资料').fontSize(12).fontColor('#888888')
            }
            .layoutWeight(1).alignItems(HorizontalAlign.Center)

            Divider().vertical(true).height(40).strokeWidth(1).color('#f5f0e8')

            Column({ space: 4 }) {
              Text(this.likeCount.toString())
                .fontSize(24).fontWeight(FontWeight.Bold).fontColor('#F2C84B')
              Text('获赞次数').fontSize(12).fontColor('#888888')
            }
            .layoutWeight(1).alignItems(HorizontalAlign.Center)
          }
          .width('100%')
          .backgroundColor(Color.White)
          .borderRadius(16)
          .padding({ top: 16, bottom: 16 })

          Row() {
            Column({ space: 4 }) {
              Text('当前身份').fontSize(12).fontColor('rgba(255,255,255,0.7)')
              Text('普通用户').fontSize(16).fontWeight(FontWeight.Bold).fontColor(Color.White)
              Text('升级会员 · 解锁AI预测').fontSize(12).fontColor('#F2C84B')
            }
            .alignItems(HorizontalAlign.Start)
            .layoutWeight(1)

            Text('9.9元/月')
              .fontSize(13).fontWeight(FontWeight.Bold).fontColor('#2D5A27')
              .padding({ left: 16, right: 16, top: 8, bottom: 8 })
              .backgroundColor('#F2C84B')
              .borderRadius(10)
              .onClick(() => {
                router.pushUrl({ url: 'pages/MemberPage' })
              })
          }
          .width('100%')
          .padding(16)
          .backgroundColor('#2D5A27')
          .borderRadius(16)

          Column() {
            ProfileMenuItem({ icon: '📁', title: '我上传的资料', onTap: () => {} })
            ProfileMenuItem({ icon: '🪙', title: '学习币记录', onTap: () => {} })
            ProfileMenuItem({ icon: '📅', title: '复习计划', onTap: () => {
              router.pushUrl({ url: 'pages/StudyPlanPage' })
            }})
            ProfileMenuItem({ icon: '✅', title: '每日签到', onTap: () => {
              router.pushUrl({ url: 'pages/CheckInPage' })
            }})
            ProfileMenuItem({ icon: '⚙️', title: '设置', isLast: true, onTap: () => {
              router.pushUrl({ url: 'pages/SettingsPage' })
            }})
          }
          .backgroundColor(Color.White)
          .borderRadius(16)
          .width('100%')

          Column().height(20)
        }
        .padding({ left: 20, right: 20, top: 14 })
      }
      .scrollBar(BarState.Off)
      .layoutWeight(1)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F0E8')
  }
}

@Component
struct ProfileMenuItem {
  @Prop icon: string
  @Prop title: string
  @Prop isLast: boolean = false
  onTap: () => void = () => {}

  build() {
    Row() {
      Text(this.icon).fontSize(18).margin({ right: 12 })
      Text(this.title).fontSize(14).fontColor('#1a1a1a').layoutWeight(1)
      Text('›').fontSize(18).fontColor('#AAAAAA')
    }
    .width('100%')
    .padding({ left: 16, right: 16, top: 14, bottom: 14 })
    .border({ width: { bottom: this.isLast ? 0 : 1 }, color: '#f5f0e8' })
    .onClick(() => { this.onTap() })
  }
}
