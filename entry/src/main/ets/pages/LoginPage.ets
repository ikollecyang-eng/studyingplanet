import router from '@ohos.router'

@Entry
@Component
struct LoginPage {
  @State mode: string = 'phone'
  @State phone: string = ''
  @State smsCode: string = ''
  @State email: string = ''
  @State password: string = ''
  @State nickname: string = ''
  @State university: string = ''
  @State agreed: boolean = false
  @State loading: boolean = false
  @State smsCooldown: number = 0
  @State errorMsg: string = ''
  private smsTimer: number = -1

  aboutToDisappear() {
    if (this.smsTimer !== -1) {
      clearInterval(this.smsTimer)
    }
  }

  startSmsCountdown() {
    this.smsCooldown = 60
    this.smsTimer = setInterval(() => {
      this.smsCooldown -= 1
      if (this.smsCooldown <= 0) {
        clearInterval(this.smsTimer)
        this.smsTimer = -1
      }
    }, 1000)
  }

  async handleLogin() {
    if (!this.agreed) {
      this.errorMsg = '请先同意用户协议和隐私政策'
      return
    }
    this.loading = true
    this.errorMsg = ''
    try {
      await new Promise<void>(resolve => setTimeout(resolve, 1200))
      router.replaceUrl({ url: 'pages/Index' })
    } catch (e) {
      this.errorMsg = '登录失败，请重试'
    } finally {
      this.loading = false
    }
  }

  build() {
    Column() {
      Stack({ alignContent: Alignment.BottomStart }) {
        Column()
          .width('100%').height(260)
          .backgroundColor('#2D5A27')
          .borderRadius({ bottomLeft: 36, bottomRight: 36 })

        Circle().width(180).height(180).fill('rgba(242,200,75,0.12)').position({ x: -40, y: 40 })
        Circle().width(120).height(120).fill('rgba(255,255,255,0.07)').position({ x: '65%', y: 20 })

        Column({ space: 8 }) {
          Text('🌟').fontSize(52)
          Text('考点星球').fontSize(28).fontWeight(FontWeight.Bold).fontColor(Color.White)
          Text('AI复习 · 真题共享 · 考前预测').fontSize(13).fontColor('rgba(255,255,255,0.65)')
        }
        .width('100%').alignItems(HorizontalAlign.Center).padding({ bottom: 30 })
      }
      .width('100%').height(260)

      Column({ space: 0 }) {
        Row() {
          LoginTabBtn({ label: '手机登录', isActive: this.mode === 'phone', onTabTap: () => { this.mode = 'phone'; this.errorMsg = '' } })
          LoginTabBtn({ label: '邮箱登录', isActive: this.mode === 'email', onTabTap: () => { this.mode = 'email'; this.errorMsg = '' } })
          LoginTabBtn({ label: '新用户注册', isActive: this.mode === 'register', onTabTap: () => { this.mode = 'register'; this.errorMsg = '' } })
        }
        .width('100%').margin({ bottom: 24 })

        if (this.mode === 'phone') {
          Column({ space: 14 }) {
            Column({ space: 4 }) {
              Text('手机号').fontSize(12).fontColor('#888888')
              TextInput({ placeholder: '请输入手机号', text: this.phone })
                .type(InputType.Number).fontSize(14).height(48)
                .backgroundColor('#F5F0E8').borderRadius(12)
                .onChange(v => { this.phone = v })
            }
            .alignItems(HorizontalAlign.Start)

            Row({ space: 10 }) {
              TextInput({ placeholder: '短信验证码', text: this.smsCode })
                .type(InputType.Number).fontSize(14).height(48)
                .backgroundColor('#F5F0E8').borderRadius(12).layoutWeight(1)
                .onChange(v => { this.smsCode = v })

              Button(this.smsCooldown > 0 ? this.smsCooldown + 's' : '获取验证码')
                .height(48).fontSize(13)
                .fontColor(this.smsCooldown > 0 ? '#AAAAAA' : '#2D5A27')
                .backgroundColor(this.smsCooldown > 0 ? '#F0F0F0' : '#EAF3DE')
                .borderRadius(12).padding({ left: 14, right: 14 })
                .enabled(this.smsCooldown === 0 && this.phone.length === 11)
                .onClick(() => { this.startSmsCountdown() })
            }
          }
        }

        if (this.mode === 'email') {
          Column({ space: 14 }) {
            Column({ space: 4 }) {
              Text('学校邮箱').fontSize(12).fontColor('#888888')
              TextInput({ placeholder: '请输入学校邮箱', text: this.email })
                .type(InputType.Email).fontSize(14).height(48)
                .backgroundColor('#F5F0E8').borderRadius(12)
                .onChange(v => { this.email = v })
            }
            .alignItems(HorizontalAlign.Start)

            Column({ space: 4 }) {
              Text('密码').fontSize(12).fontColor('#888888')
              TextInput({ placeholder: '请输入密码', text: this.password })
                .type(InputType.Password).fontSize(14).height(48)
                .backgroundColor('#F5F0E8').borderRadius(12)
                .onChange(v => { this.password = v })
            }
            .alignItems(HorizontalAlign.Start)
          }
        }

        if (this.mode === 'register') {
          Column({ space: 14 }) {
            Column({ space: 4 }) {
              Text('昵称').fontSize(12).fontColor('#888888')
              TextInput({ placeholder: '给自己起个名字', text: this.nickname })
                .fontSize(14).height(48).backgroundColor('#F5F0E8').borderRadius(12)
                .onChange(v => { this.nickname = v })
            }
            .alignItems(HorizontalAlign.Start)

            Column({ space: 4 }) {
              Text('学校').fontSize(12).fontColor('#888888')
              TextInput({ placeholder: '请输入学校名称', text: this.university })
                .fontSize(14).height(48).backgroundColor('#F5F0E8').borderRadius(12)
                .onChange(v => { this.university = v })
            }
            .alignItems(HorizontalAlign.Start)

            Column({ space: 4 }) {
              Text('密码').fontSize(12).fontColor('#888888')
              TextInput({ placeholder: '设置密码（至少6位）', text: this.password })
                .type(InputType.Password).fontSize(14).height(48)
                .backgroundColor('#F5F0E8').borderRadius(12)
                .onChange(v => { this.password = v })
            }
            .alignItems(HorizontalAlign.Start)
          }
        }

        if (this.errorMsg !== '') {
          Row({ space: 6 }) {
            Text('⚠️').fontSize(13)
            Text(this.errorMsg).fontSize(13).fontColor('#E8734A')
          }
          .width('100%').margin({ top: 10 })
        }

        Row({ space: 8 }) {
          Checkbox()
            .select(this.agreed)
            .selectedColor('#2D5A27')
            .onChange(v => { this.agreed = v })
          Text('已阅读并同意《用户协议》和《隐私政策》')
            .fontSize(12).fontColor('#888888')
        }
        .width('100%').margin({ top: 16 })

        Button(this.loading ? '处理中...' : (this.mode === 'register' ? '立即注册' : '登录'))
          .width('100%').height(52).fontSize(16).fontWeight(FontWeight.Bold)
          .fontColor(Color.White).backgroundColor('#E8734A').borderRadius(14).margin({ top: 18 })
          .enabled(!this.loading)
          .onClick(() => { this.handleLogin() })
      }
      .width('100%')
      .padding({ left: 28, right: 28, top: 28, bottom: 32 })
      .backgroundColor(Color.White)
      .borderRadius({ topLeft: 28, topRight: 28 })
      .margin({ top: -24 })
      .layoutWeight(1)
    }
    .width('100%').height('100%').backgroundColor('#F5F0E8')
  }
}

@Component
struct LoginTabBtn {
  @Prop label: string
  @Prop isActive: boolean
  onTabTap: () => void = () => {}

  build() {
    Column() {
      Text(this.label)
        .fontSize(13)
        .fontColor(this.isActive ? '#1a1a1a' : '#AAAAAA')
        .fontWeight(this.isActive ? FontWeight.Bold : FontWeight.Normal)
        .padding({ top: 6, bottom: 10 })
      Divider()
        .strokeWidth(this.isActive ? 2 : 0)
        .color('#E8734A')
        .width(this.isActive ? 28 : 0)
        .borderRadius(1)
    }
    .layoutWeight(1)
    .alignItems(HorizontalAlign.Center)
    .onClick(() => { this.onTabTap() })
  }
}
