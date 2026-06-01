import router from '@ohos.router'
import { AIService, AIMessage } from '../utils/AIService'

interface ChatMsg {
  id: string
  isUser: boolean
  content: string
  time: string
  loading: boolean
}

interface QuickCmd {
  emoji: string
  label: string
  prompt: string
}

const QUICK_CMDS: QuickCmd[] = [
  { emoji: '📅', label: '制定计划', prompt: '我还有7天考数据库，帮我制定复习计划' },
  { emoji: '🎯', label: '预测考点', prompt: '根据历年真题，预测今年数据库考什么' },
  { emoji: '📝', label: '出模拟题', prompt: '帮我出5道数据库事务管理的练习题' },
  { emoji: '🔍', label: '解释概念', prompt: '用简单易懂的方式解释什么是数据库范式' },
  { emoji: '⚡', label: '重点速记', prompt: '给我数据库期末最核心知识点清单' },
]

@Entry
@Component
struct AIChatPage {
  @State messages: ChatMsg[] = [
    { id: 'w1', isUser: false, content: '👋 你好！我是你的 AI 学习搭子 🤖\n\n我可以帮你：\n• 分析历年真题，预测考点\n• 制定个性化复习计划\n• 解答课程疑难问题\n• 生成练习题和模拟卷\n\n你现在在复习哪门课？', time: '刚刚', loading: false }
  ]
  @State inputText: string = ''
  @State sending: boolean = false
  @State showQuick: boolean = true
  private msgCounter: number = 10

  nowTime(): string {
    const d = new Date()
    return d.getHours().toString().padStart(2, '0') + ':' + d.getMinutes().toString().padStart(2, '0')
  }

  async sendMsg(text: string) {
    if (!text.trim() || this.sending) return
    this.showQuick = false
    this.sending = true
    this.msgCounter++

    const userMsg: ChatMsg = { id: this.msgCounter.toString(), isUser: true, content: text.trim(), time: this.nowTime(), loading: false }
    const newMessages: ChatMsg[] = []
    for (let i = 0; i < this.messages.length; i++) newMessages.push(this.messages[i])
    newMessages.push(userMsg)
    this.messages = newMessages
    this.inputText = ''

    this.msgCounter++
    const loadingId = this.msgCounter.toString()
    const loadingMsg: ChatMsg = { id: loadingId, isUser: false, content: '', time: this.nowTime(), loading: true }
    const msgs2: ChatMsg[] = []
    for (let i = 0; i < this.messages.length; i++) msgs2.push(this.messages[i])
    msgs2.push(loadingMsg)
    this.messages = msgs2

    try {
      await new Promise<void>(resolve => setTimeout(resolve, 1000))
      const reply = AIService.mockReply(text)
      const final: ChatMsg[] = []
      for (let i = 0; i < this.messages.length; i++) {
        const m = this.messages[i]
        if (m.id === loadingId) {
          const updated: ChatMsg = { id: m.id, isUser: false, content: reply, time: m.time, loading: false }
          final.push(updated)
        } else {
          final.push(m)
        }
      }
      this.messages = final
    } catch (e) {
      const errMsgs: ChatMsg[] = []
      for (let i = 0; i < this.messages.length; i++) {
        const m = this.messages[i]
        if (m.id === loadingId) {
          const updated: ChatMsg = { id: m.id, isUser: false, content: '网络出了点问题，请稍后重试 🙏', time: m.time, loading: false }
          errMsgs.push(updated)
        } else {
          errMsgs.push(m)
        }
      }
      this.messages = errMsgs
    } finally {
      this.sending = false
    }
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
          Text('AI 学习搭子').fontSize(16).fontWeight(FontWeight.Bold).fontColor(Color.White)
          Row({ space: 4 }) {
            Circle().width(7).height(7).fill('#4CAF50')
            Text('在线 · 随时为你解答').fontSize(11).fontColor('rgba(255,255,255,0.65)')
          }
        }
        .layoutWeight(1).alignItems(HorizontalAlign.Center)

        Stack() {
          Circle().width(36).height(36).fill('#F2C84B')
          Text('🤖').fontSize(18)
        }
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 12, bottom: 16 })
      .backgroundColor('#2D5A27')
      .borderRadius({ bottomLeft: 24, bottomRight: 24 })

      Scroll() {
        Column({ space: 12 }) {
          if (this.showQuick) {
            Column({ space: 10 }) {
              Text('💡 快捷指令').fontSize(13).fontColor('#888888').width('100%').textAlign(TextAlign.Center)
              Grid() {
                ForEach(QUICK_CMDS, (cmd: QuickCmd) => {
                  GridItem() {
                    Row({ space: 6 }) {
                      Text(cmd.emoji).fontSize(16)
                      Text(cmd.label).fontSize(13).fontColor('#333333').fontWeight(FontWeight.Medium)
                    }
                    .width('100%').padding({ left: 12, right: 12, top: 10, bottom: 10 })
                    .backgroundColor(Color.White).borderRadius(12)
                    .onClick(() => { this.sendMsg(cmd.prompt) })
                  }
                })
              }
              .columnsTemplate('1fr 1fr').columnsGap(8).rowsGap(8).width('100%')
            }
            .padding({ left: 16, right: 16, top: 16 })
          }

          ForEach(this.messages, (msg: ChatMsg) => {
            if (msg.isUser) {
              Row() {
                Column({ space: 4 }) {
                  Text(msg.content)
                    .fontSize(14).fontColor(Color.White).lineHeight(22)
                    .padding({ left: 14, right: 14, top: 12, bottom: 12 })
                    .backgroundColor('#E8734A')
                    .borderRadius({ topLeft: 14, topRight: 4, bottomLeft: 14, bottomRight: 14 })
                    .constraintSize({ maxWidth: 260 })
                  Text(msg.time).fontSize(11).fontColor('#CCCCCC')
                }
                .alignItems(HorizontalAlign.End)
              }
              .width('100%').padding({ left: 48, right: 16 }).justifyContent(FlexAlign.End)
            } else {
              Row({ space: 8 }) {
                Stack() {
                  Circle().width(34).height(34).fill('#2D5A27')
                  Text('🤖').fontSize(16)
                }
                .alignSelf(ItemAlign.Start)

                Column({ space: 4 }) {
                  if (msg.loading) {
                    Row({ space: 5 }) {
                      Text('···').fontSize(20).fontColor('#AAAAAA')
                    }
                    .padding({ left: 14, right: 14, top: 12, bottom: 12 })
                    .backgroundColor(Color.White)
                    .borderRadius({ topLeft: 4, topRight: 14, bottomLeft: 14, bottomRight: 14 })
                  } else {
                    Text(msg.content)
                      .fontSize(14).fontColor('#1a1a1a').lineHeight(22)
                      .padding({ left: 14, right: 14, top: 12, bottom: 12 })
                      .backgroundColor(Color.White)
                      .borderRadius({ topLeft: 4, topRight: 14, bottomLeft: 14, bottomRight: 14 })
                      .constraintSize({ maxWidth: 260 })
                  }
                  Text(msg.time).fontSize(11).fontColor('#CCCCCC')
                }
                .alignItems(HorizontalAlign.Start).layoutWeight(1)
              }
              .width('100%').padding({ left: 16, right: 48 }).alignItems(VerticalAlign.Top)
            }
          })

          Column().height(10)
        }
      }
      .scrollBar(BarState.Off)
      .layoutWeight(1)
      .backgroundColor('#F5F0E8')

      Row({ space: 10 }) {
        TextInput({ placeholder: '问我任何学习问题...', text: this.inputText })
          .fontSize(14).height(44).backgroundColor('#F5F0E8')
          .borderRadius(22).layoutWeight(1)
          .onChange(v => { this.inputText = v })

        Stack() {
          Circle().width(44).height(44).fill(this.inputText.trim() && !this.sending ? '#E8734A' : '#E0DDD6')
          Text('↑').fontSize(20).fontColor(Color.White).fontWeight(FontWeight.Bold)
        }
        .onClick(() => { this.sendMsg(this.inputText) })
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 10, bottom: 20 })
      .backgroundColor(Color.White)
      .border({ width: { top: 1 }, color: '#f0ece4' })
    }
    .width('100%').height('100%').backgroundColor('#F5F0E8')
  }
}
