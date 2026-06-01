import router from '@ohos.router'

interface ExamPaper {
  id: string
  courseName: string
  year: string
  school: string
  rating: number
  emoji: string
  bgColor: string
  tag: string
}

interface PredictItem {
  topic: string
  rate: number
  stars: number
}

const MOCK_PAPERS: ExamPaper[] = [
  { id: '1', courseName: '高等数学A', year: '2023期末', school: '计算机学院', rating: 4.9, emoji: '📐', bgColor: '#a8d8a8', tag: '完整版' },
  { id: '2', courseName: '数据库原理', year: '2023期末', school: '软件学院', rating: 4.8, emoji: '🗃️', bgColor: '#ffd6b0', tag: '含答案' },
  { id: '3', courseName: '离散数学', year: '2022期末', school: '计算机学院', rating: 4.7, emoji: '📊', bgColor: '#b0d4ff', tag: '解析版' },
  { id: '4', courseName: '机器学习', year: '2023期末', school: 'AI学院', rating: 4.9, emoji: '🤖', bgColor: '#f5b0d6', tag: '预测版' },
]

const PREDICT_ITEMS: PredictItem[] = [
  { topic: '事务管理', rate: 92, stars: 5 },
  { topic: 'SQL优化', rate: 80, stars: 5 },
  { topic: '范式理论', rate: 65, stars: 4 },
]

const MAJOR_TAGS: string[] = ['计算机', '软件工程', '人工智能', '数学', '数据科学']

@Component
export struct HomePage {
  @State selectedMajor: number = 0
  @State coinCount: number = 128

  starsStr(n: number): string {
    let s = ''
    for (let i = 0; i < 5; i++) {
      s += i < n ? '★' : '☆'
    }
    return s
  }

  build() {
    Column() {
      Column() {
        Row() {
          Column() {
            Text('Location')
              .fontSize(11).fontColor('rgba(255,255,255,0.7)')
            Row() {
              Text('南京大学')
                .fontSize(18).fontWeight(FontWeight.Bold).fontColor(Color.White)
              Text(' ▾').fontSize(14).fontColor(Color.White)
            }
          }
          .alignItems(HorizontalAlign.Start)

          Blank()

          Row({ space: 10 }) {
            Stack() {
              Circle().width(32).height(32).fill('rgba(255,255,255,0.15)')
              Text('🔔').fontSize(16)
            }
            .onClick(() => { router.pushUrl({ url: 'pages/NotificationPage' }) })

            Stack() {
              Circle().width(36).height(36).fill('#F2C84B')
              Text('王').fontSize(14).fontColor('#2D5A27').fontWeight(FontWeight.Bold)
            }
          }
        }
        .width('100%')
        .margin({ bottom: 12 })

        Row({ space: 8 }) {
          Text('🔍').fontSize(16)
          Text('搜索课程、真题...')
            .fontSize(14).fontColor('rgba(255,255,255,0.7)')
        }
        .width('100%')
        .padding({ left: 14, right: 14, top: 10, bottom: 10 })
        .backgroundColor('rgba(255,255,255,0.2)')
        .borderRadius(12)
        .onClick(() => { router.pushUrl({ url: 'pages/PaperListPage' }) })
      }
      .width('100%')
      .padding({ left: 20, right: 20, top: 12, bottom: 20 })
      .backgroundColor('#2D5A27')
      .borderRadius({ bottomLeft: 24, bottomRight: 24 })

      Scroll() {
        Column() {
          Scroll() {
            Row({ space: 8 }) {
              ForEach(MAJOR_TAGS, (tag: string, index: number) => {
                Text(tag)
                  .fontSize(13)
                  .padding({ left: 14, right: 14, top: 6, bottom: 6 })
                  .backgroundColor(this.selectedMajor === index ? '#E8734A' : Color.White)
                  .fontColor(this.selectedMajor === index ? Color.White : '#555555')
                  .borderRadius(20)
                  .border({ width: this.selectedMajor === index ? 0 : 1, color: '#e0dbd2' })
                  .onClick(() => { this.selectedMajor = index })
              })
            }
            .padding({ left: 20, right: 20 })
          }
          .scrollable(ScrollDirection.Horizontal)
          .scrollBar(BarState.Off)
          .margin({ top: 14 })

          Row() {
            Text('🔥 热门真题')
              .fontSize(16).fontWeight(FontWeight.Bold).fontColor('#1a1a1a')
            Blank()
            Text('查看全部 ›')
              .fontSize(13).fontColor('#E8734A')
              .onClick(() => { router.pushUrl({ url: 'pages/PaperListPage' }) })
          }
          .width('100%')
          .padding({ left: 20, right: 20, top: 16, bottom: 12 })

          Grid() {
            ForEach(MOCK_PAPERS, (paper: ExamPaper) => {
              GridItem() {
                Column() {
                  Stack({ alignContent: Alignment.TopStart }) {
                    Column()
                      .width('100%').height(90)
                      .backgroundColor(paper.bgColor)
                      .borderRadius({ topLeft: 16, topRight: 16 })
                    Text(paper.emoji).fontSize(36)
                      .position({ x: '50%', y: '50%' })
                      .translate({ x: -18, y: -18 })
                    Row({ space: 3 }) {
                      Text('⭐').fontSize(11)
                      Text(paper.rating.toFixed(1)).fontSize(11).fontColor(Color.White)
                    }
                    .padding({ left: 7, right: 7, top: 2, bottom: 2 })
                    .backgroundColor('rgba(0,0,0,0.45)')
                    .borderRadius(10)
                    .margin({ top: 8, left: 8 })
                  }
                  .width('100%')

                  Column({ space: 3 }) {
                    Text(paper.courseName)
                      .fontSize(13).fontWeight(FontWeight.Bold).fontColor('#1a1a1a')
                      .maxLines(1)
                    Text(paper.year + ' · ' + paper.tag)
                      .fontSize(11).fontColor('#888888')
                    Text('🏫 ' + paper.school)
                      .fontSize(11).fontColor('#AAAAAA')
                  }
                  .width('100%')
                  .alignItems(HorizontalAlign.Start)
                  .padding({ left: 12, right: 12, top: 10, bottom: 12 })
                }
                .backgroundColor(Color.White)
                .borderRadius(16)
                .onClick(() => {
                  router.pushUrl({ url: 'pages/PaperDetailPage' })
                })
              }
            })
          }
          .columnsTemplate('1fr 1fr')
          .columnsGap(12)
          .rowsGap(12)
          .padding({ left: 20, right: 20 })

          Column({ space: 8 }) {
            Text('🎯 AI考点预测 · 数据库原理')
              .fontSize(14).fontWeight(FontWeight.Bold).fontColor('#1a1a1a')

            ForEach(PREDICT_ITEMS, (item: PredictItem) => {
              Row({ space: 8 }) {
                Text(item.topic)
                  .fontSize(12).fontColor('#555555').width(60)
                Stack({ alignContent: Alignment.Start }) {
                  Row().width('100%').height(6).backgroundColor('#f0ece4').borderRadius(3)
                  Row().width(item.rate + '%').height(6).backgroundColor('#E8734A').borderRadius(3)
                }
                .layoutWeight(1).height(6)
                Text(this.starsStr(item.stars))
                  .fontSize(11).fontColor('#F2C84B')
              }
              .width('100%')
            })
          }
          .width('100%')
          .padding(14)
          .margin({ left: 20, right: 20, top: 16 })
          .backgroundColor(Color.White)
          .borderRadius(16)

          Row() {
            Row({ space: 8 }) {
              Text('🪙').fontSize(20)
              Column({ space: 2 }) {
                Text('我的学习币：' + this.coinCount)
                  .fontSize(13).fontColor('#7a5a00').fontWeight(FontWeight.Medium)
                Text('上传真题 +10币，兑换AI预测')
                  .fontSize(11).fontColor('#b88a00')
              }
              .alignItems(HorizontalAlign.Start)
            }
            .layoutWeight(1)

            Text('去兑换')
              .fontSize(12).fontColor(Color.White)
              .padding({ left: 12, right: 12, top: 5, bottom: 5 })
              .backgroundColor('#E8734A')
              .borderRadius(10)
              .onClick(() => { router.pushUrl({ url: 'pages/MemberPage' }) })
          }
          .width('100%')
          .padding({ left: 14, right: 14, top: 12, bottom: 12 })
          .margin({ left: 20, right: 20, top: 12 })
          .backgroundColor('#FFF8EC')
          .border({ width: 1, color: '#F2C84B' })
          .borderRadius(16)

          Column().height(20)
        }
      }
      .scrollBar(BarState.Off)
      .layoutWeight(1)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F0E8')
  }
}
