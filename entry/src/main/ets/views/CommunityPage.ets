import router from '@ohos.router'

interface SchoolItem {
  name: string
  emoji: string
  count: number
}

interface RankItem {
  rank: number
  name: string
  uploadCount: number
  likeCount: number
  coins: number
  medal: string
  badgeColor: string
  badgeTextColor: string
}

const SCHOOLS: SchoolItem[] = [
  { name: '南京大学', emoji: '🎓', count: 1284 },
  { name: '北京邮电大学', emoji: '📡', count: 982 },
  { name: '吉林大学', emoji: '🌲', count: 756 },
  { name: '华东理工大学', emoji: '⚗️', count: 634 },
]

const MAJORS: string[] = ['计算机', '软件工程', '人工智能', '数据科学', '电子信息', '自动化']

const RANK_LIST: RankItem[] = [
  { rank: 1, name: '李学姐', uploadCount: 38, likeCount: 126, coins: 380, medal: '🥇', badgeColor: '#F2C84B', badgeTextColor: '#7a5a00' },
  { rank: 2, name: '张同学', uploadCount: 25, likeCount: 98, coins: 250, medal: '🥈', badgeColor: '#E0E0E0', badgeTextColor: '#555555' },
  { rank: 3, name: '王学长', uploadCount: 19, likeCount: 74, coins: 190, medal: '🥉', badgeColor: '#F0C8A0', badgeTextColor: '#7a3a00' },
]

@Component
export struct CommunityPage {
  build() {
    Column() {
      Row() {
        Column() {
          Text('校园社区')
            .fontSize(11)
            .fontColor('rgba(255,255,255,0.7)')
          Text('真题共享平台')
            .fontSize(18)
            .fontWeight(FontWeight.Bold)
            .fontColor(Color.White)
        }
        .alignItems(HorizontalAlign.Start)
        .layoutWeight(1)

        Row({ space: 10 }) {
          Stack() {
            Circle().width(32).height(32).fill('rgba(255,255,255,0.15)')
            Text('🔔').fontSize(16)
          }
          Stack() {
            Circle().width(36).height(36).fill('#F2C84B')
            Text('王').fontSize(14).fontColor('#2D5A27').fontWeight(FontWeight.Bold)
          }
        }
      }
      .width('100%')
      .padding({ left: 20, right: 20, top: 12, bottom: 20 })
      .backgroundColor('#2D5A27')
      .borderRadius({ bottomLeft: 24, bottomRight: 24 })

      Scroll() {
        Column({ space: 0 }) {
          Row() {
            Text('🏫 学校专区')
              .fontSize(16).fontWeight(FontWeight.Bold).fontColor('#1a1a1a')
            Blank()
            Text('全部 ›').fontSize(13).fontColor('#E8734A')
          }
          .width('100%')
          .padding({ left: 20, right: 20, top: 16, bottom: 12 })

          Grid() {
            ForEach(SCHOOLS, (school: SchoolItem) => {
              GridItem() {
                Column({ space: 6 }) {
                  Text(school.emoji).fontSize(28)
                  Text(school.name)
                    .fontSize(13).fontWeight(FontWeight.Bold).fontColor('#1a1a1a')
                    .textAlign(TextAlign.Center)
                  Text(school.count + '份真题')
                    .fontSize(11).fontColor('#E8734A')
                }
                .width('100%')
                .padding({ top: 14, bottom: 14 })
                .backgroundColor(Color.White)
                .borderRadius(14)
                .alignItems(HorizontalAlign.Center)
              }
            })
          }
          .columnsTemplate('1fr 1fr')
          .columnsGap(10)
          .rowsGap(10)
          .padding({ left: 20, right: 20 })

          Row() {
            Text('🎯 专业专区')
              .fontSize(16).fontWeight(FontWeight.Bold).fontColor('#1a1a1a')
            Blank()
            Text('全部 ›').fontSize(13).fontColor('#E8734A')
          }
          .width('100%')
          .padding({ left: 20, right: 20, top: 16, bottom: 12 })

          Scroll() {
            Row({ space: 10 }) {
              ForEach(MAJORS, (major: string) => {
                Text(major)
                  .fontSize(13).fontWeight(FontWeight.Medium).fontColor('#1a1a1a')
                  .padding({ left: 16, right: 16, top: 10, bottom: 10 })
                  .backgroundColor(Color.White)
                  .borderRadius(12)
              })
            }
            .padding({ left: 20, right: 20 })
          }
          .scrollable(ScrollDirection.Horizontal)
          .scrollBar(BarState.Off)

          Row() {
            Text('🏆 贡献排行榜')
              .fontSize(16).fontWeight(FontWeight.Bold).fontColor('#1a1a1a')
            Blank()
            Text('本周 ›').fontSize(13).fontColor('#E8734A')
          }
          .width('100%')
          .padding({ left: 20, right: 20, top: 16, bottom: 12 })

          Column() {
            ForEach(RANK_LIST, (item: RankItem, index: number) => {
              Row({ space: 10 }) {
                Text(item.medal).fontSize(20)
                Column({ space: 3 }) {
                  Text(item.name)
                    .fontSize(13).fontWeight(FontWeight.Bold).fontColor('#1a1a1a')
                  Text('上传' + item.uploadCount + '份 · 获赞' + item.likeCount + '次')
                    .fontSize(11).fontColor('#888888')
                }
                .layoutWeight(1)
                .alignItems(HorizontalAlign.Start)

                Text(item.coins + '币')
                  .fontSize(12).fontWeight(FontWeight.Bold)
                  .fontColor(item.badgeTextColor)
                  .padding({ left: 10, right: 10, top: 3, bottom: 3 })
                  .backgroundColor(item.badgeColor)
                  .borderRadius(10)
              }
              .width('100%')
              .padding({ top: 12, bottom: 12 })
              .border({ width: { bottom: index < RANK_LIST.length - 1 ? 1 : 0 }, color: '#f5f0e8' })
            })
          }
          .width('100%')
          .padding({ left: 16, right: 16 })
          .margin({ left: 20, right: 20 })
          .backgroundColor(Color.White)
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
