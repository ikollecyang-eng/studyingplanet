import router from '@ohos.router'

interface PredictResult {
  topic: string
  freq: number
  stars: number
  desc: string
}

interface BarData {
  label: string
  value: number
}

const PREDICT_DATA: PredictResult[] = [
  { topic: '事务管理与并发控制', freq: 87, stars: 5, desc: '历年出现率 87%' },
  { topic: 'SQL高级查询优化', freq: 82, stars: 5, desc: '历年出现率 82%' },
  { topic: '数据库范式理论', freq: 71, stars: 4, desc: '历年出现率 71%' },
  { topic: '索引设计与优化', freq: 58, stars: 3, desc: '历年出现率 58%' },
]

const BAR_DATA: BarData[] = [
  { label: '事务', value: 92 },
  { label: 'SQL', value: 80 },
  { label: '范式', value: 65 },
  { label: '索引', value: 48 },
  { label: '并发', value: 35 },
]

@Component
export struct AIPredictPage {
  @State daysLeft: number = 7
  @State generating: boolean = false

  starsStr(n: number): string {
    let s = ''
    for (let i = 0; i < 5; i++) {
      s += i < n ? '★' : '☆'
    }
    return s
  }

  build() {
    Column() {
      Row() {
        Column() {
          Text('AI智能预测').fontSize(11).fontColor('rgba(255,255,255,0.7)')
          Text('考点星球 🤖').fontSize(18).fontWeight(FontWeight.Bold).fontColor(Color.White)
        }
        .alignItems(HorizontalAlign.Start)
        .layoutWeight(1)

        Stack() {
          Circle().width(36).height(36).fill('#F2C84B')
          Text('王').fontSize(14).fontColor('#2D5A27').fontWeight(FontWeight.Bold)
        }
      }
      .width('100%')
      .padding({ left: 20, right: 20, top: 12, bottom: 20 })
      .backgroundColor('#2D5A27')
      .borderRadius({ bottomLeft: 24, bottomRight: 24 })

      Scroll() {
        Column({ space: 0 }) {
          Column({ space: 6 }) {
            Text('距离数据库原理考试').fontSize(13).fontColor('rgba(255,255,255,0.7)')
            Text(this.daysLeft.toString())
              .fontSize(56).fontWeight(FontWeight.Bold).fontColor(Color.White).lineHeight(60)
            Text('天后考试 · 现在开始冲刺！').fontSize(13).fontColor('#F2C84B')
          }
          .width('90%')
          .padding(20)
          .margin({ top: 14 })
          .backgroundColor('#2D5A27')
          .borderRadius(18)
          .alignItems(HorizontalAlign.Center)

          Column({ space: 10 }) {
            Text('📊 考点分布分析（近3年）')
              .fontSize(14).fontWeight(FontWeight.Bold).fontColor('#1a1a1a')

            Row({ space: 6 }) {
              ForEach(BAR_DATA, (item: BarData) => {
                Column({ space: 4 }) {
                  Column()
                    .width(36)
                    .height(item.value * 0.6)
                    .backgroundColor('#E8734A')
                    .borderRadius({ topLeft: 4, topRight: 4, bottomLeft: 0, bottomRight: 0 })
                    .opacity(0.3 + item.value / 140)
                  Text(item.label).fontSize(10).fontColor('#888888')
                }
                .justifyContent(FlexAlign.End)
                .alignItems(HorizontalAlign.Center)
                .height(80)
                .layoutWeight(1)
              })
            }
            .width('100%')
            .alignItems(VerticalAlign.Bottom)
          }
          .width('90%')
          .padding(14)
          .margin({ top: 14 })
          .backgroundColor(Color.White)
          .borderRadius(16)

          Column() {
            Text('🎯 本次考试预测命中概率')
              .fontSize(14).fontWeight(FontWeight.Bold).fontColor('#1a1a1a')
              .width('100%')
              .padding({ bottom: 12 })
              .border({ width: { bottom: 1 }, color: '#f5f0e8' })

            ForEach(PREDICT_DATA, (item: PredictResult, index: number) => {
              Row() {
                Column({ space: 3 }) {
                  Text(item.topic).fontSize(14).fontWeight(FontWeight.Medium).fontColor('#1a1a1a')
                  Text(item.desc).fontSize(12).fontColor('#888888')
                }
                .alignItems(HorizontalAlign.Start)
                .layoutWeight(1)

                Text(this.starsStr(item.stars)).fontSize(14).fontColor('#F2C84B')
              }
              .width('100%')
              .padding({ top: 12, bottom: 12 })
              .border({ width: { bottom: index < PREDICT_DATA.length - 1 ? 1 : 0 }, color: '#f5f0e8' })
            })
          }
          .width('90%')
          .padding({ left: 16, right: 16, top: 14, bottom: 4 })
          .margin({ top: 14 })
          .backgroundColor(Color.White)
          .borderRadius(16)

          Button(this.generating ? '生成中...' : '✨ 生成7天专属复习计划')
            .width('90%')
            .height(52)
            .fontSize(15)
            .fontWeight(FontWeight.Bold)
            .fontColor('#2D5A27')
            .backgroundColor('#F2C84B')
            .borderRadius(14)
            .margin({ top: 14, bottom: 20 })
            .enabled(!this.generating)
            .onClick(() => {
              router.pushUrl({ url: 'pages/StudyPlanPage' })
            })
        }
        .alignItems(HorizontalAlign.Center)
      }
      .scrollBar(BarState.Off)
      .layoutWeight(1)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F0E8')
  }
}
