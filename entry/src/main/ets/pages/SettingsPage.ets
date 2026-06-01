import router from '@ohos.router'

@Entry
@Component
struct SettingsPage {
  @State notifExam: boolean = true
  @State notifPlan: boolean = true
  @State notifCommunity: boolean = false
  @State notifSystem: boolean = true
  @State darkMode: boolean = false

  build() {
    Column() {
      Row() {
        Stack() {
          Circle().width(36).height(36).fill('rgba(255,255,255,0.15)')
          Text('←').fontSize(18).fontColor(Color.White)
        }
        .onClick(() => { router.back() })
        Text('设置').fontSize(17).fontWeight(FontWeight.Bold).fontColor(Color.White)
          .layoutWeight(1).textAlign(TextAlign.Center)
        Column().width(36)
      }
      .width('100%').padding({ left: 16, right: 16, top: 12, bottom: 16 })
      .backgroundColor('#2D5A27').borderRadius({ bottomLeft: 24, bottomRight: 24 })

      Scroll() {
        Column({ space: 14 }) {
          Text('👤 个人信息').fontSize(12).fontColor('#888888').width('100%')
          Column() {
            this.ArrowRow('🏫', '学校', '南京大学', false)
            this.ArrowRow('🎓', '专业', '计算机科学与技术', false)
            this.ArrowRow('✏️', '修改昵称', '', true)
          }
          .width('100%').backgroundColor(Color.White).borderRadius(14)

          Text('🔔 消息通知').fontSize(12).fontColor('#888888').width('100%')
          Column() {
            this.ToggleRow('⏰', '考试提醒', this.notifExam, (v: boolean) => { this.notifExam = v }, false)
            this.ToggleRow('📅', '复习计划提醒', this.notifPlan, (v: boolean) => { this.notifPlan = v }, false)
            this.ToggleRow('👥', '社区互动', this.notifCommunity, (v: boolean) => { this.notifCommunity = v }, false)
            this.ToggleRow('🌙', '深色模式', this.darkMode, (v: boolean) => { this.darkMode = v }, true)
          }
          .width('100%').backgroundColor(Color.White).borderRadius(14)

          Text('🔒 账号安全').fontSize(12).fontColor('#888888').width('100%')
          Column() {
            this.ArrowRow('📱', '绑定手机号', '138****5678', false)
            this.ArrowRow('🔒', '修改密码', '', true)
          }
          .width('100%').backgroundColor(Color.White).borderRadius(14)

          Text('📃 关于').fontSize(12).fontColor('#888888').width('100%')
          Column() {
            this.ArrowRow('📦', '当前版本', 'v1.2.0', false)
            this.ArrowRow('💬', '意见反馈', '', false)
            this.ArrowRow('⭐', '去评分', '', true)
          }
          .width('100%').backgroundColor(Color.White).borderRadius(14)

          Button('退出登录')
            .width('100%').height(50).fontSize(16)
            .fontColor('#E8734A').backgroundColor(Color.White)
            .borderRadius(14).border({ width: 1, color: '#FFCFBF' })
            .onClick(() => { router.replaceUrl({ url: 'pages/LoginPage' }) })

          Column().height(20)
        }
        .padding({ left: 20, right: 20, top: 16 })
      }
      .scrollBar(BarState.Off).layoutWeight(1).backgroundColor('#F5F0E8')
    }
    .width('100%').height('100%').backgroundColor('#F5F0E8')
  }

  @Builder
  ArrowRow(icon: string, label: string, value: string, isLast: boolean) {
    Row() {
      Text(icon).fontSize(18).width(28).textAlign(TextAlign.Center)
      Text(label).fontSize(14).fontColor('#1a1a1a').layoutWeight(1).margin({ left: 10 })
      if (value.length > 0) { Text(value).fontSize(13).fontColor('#AAAAAA').margin({ right: 6 }) }
      Text('›').fontSize(18).fontColor('#CCCCCC')
    }
    .width('100%').padding({ left: 14, right: 14, top: 13, bottom: 13 })
    .border({ width: { bottom: isLast ? 0 : 1 }, color: '#f5f0e8' })
  }

  @Builder
  ToggleRow(icon: string, label: string, toggled: boolean, onToggle: (v: boolean) => void, isLast: boolean) {
    Row() {
      Text(icon).fontSize(18).width(28).textAlign(TextAlign.Center)
      Text(label).fontSize(14).fontColor('#1a1a1a').layoutWeight(1).margin({ left: 10 })
      Toggle({ type: ToggleType.Switch, isOn: toggled })
        .selectedColor('#2D5A27').switchPointColor(Color.White)
        .onChange(v => { onToggle(v) })
    }
    .width('100%').padding({ left: 14, right: 14, top: 10, bottom: 10 })
    .border({ width: { bottom: isLast ? 0 : 1 }, color: '#f5f0e8' })
  }
}
