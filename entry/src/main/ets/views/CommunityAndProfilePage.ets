// 考点星球 - 社区页面
// 功能：学校专区、专业分类、贡献排行榜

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
      // Header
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
          // 学校专区
          Row() {
            Text('🏫 学校专区')
              .fontSize(16)
              .fontWeight(FontWeight.Bold)
              .fontColor('#1a1a1a')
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
                    .fontSize(13)
                    .fontWeight(FontWeight.Bold)
                    .fontColor('#1a1a1a')
                    .textAlign(TextAlign.Center)
                  Text(`${school.count}份真题`)
                    .fontSize(11)
                    .fontColor('#E8734A')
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

          // 专业专区横向滚动
          Row() {
            Text('🎯 专业专区')
              .fontSize(16)
              .fontWeight(FontWeight.Bold)
              .fontColor('#1a1a1a')
            Blank()
            Text('全部 ›').fontSize(13).fontColor('#E8734A')
          }
          .width('100%')
          .padding({ left: 20, right: 20, top: 16, bottom: 12 })

          Scroll() {
            Row({ space: 10 }) {
              ForEach(MAJORS, (major: string) => {
                Column({ space: 4 }) {
                  Text(major)
                    .fontSize(13)
                    .fontWeight(FontWeight.Medium)
                    .fontColor('#1a1a1a')
                    .padding({ left: 16, right: 16, top: 10, bottom: 10 })
                    .backgroundColor(Color.White)
                    .borderRadius(12)
                }
              })
            }
            .padding({ left: 20, right: 20 })
          }
          .scrollable(ScrollDirection.Horizontal)
          .scrollBar(BarState.Off)

          // 贡献排行榜
          Row() {
            Text('🏆 贡献排行榜')
              .fontSize(16)
              .fontWeight(FontWeight.Bold)
              .fontColor('#1a1a1a')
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
                    .fontSize(13)
                    .fontWeight(FontWeight.Bold)
                    .fontColor('#1a1a1a')
                  Text(`上传${item.uploadCount}份 · 获赞${item.likeCount}次`)
                    .fontSize(11)
                    .fontColor('#888888')
                }
                .layoutWeight(1)
                .alignItems(HorizontalAlign.Start)

                Text(`${item.coins}币`)
                  .fontSize(12)
                  .fontWeight(FontWeight.Bold)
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

          Blank().height(20)
        }
      }
      .scrollBar(BarState.Off)
      .flex({ grow: 1 })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F0E8')
  }
}

// ==================== 个人页面 ====================
@Component
export struct ProfilePage {
  @State coins: number = 128
  @State uploadCount: number = 12
  @State likeCount: number = 48

  build() {
    Column() {
      // Header
      Row() {
        Column() {
          Text('个人中心')
            .fontSize(11)
            .fontColor('rgba(255,255,255,0.7)')
          Text('我的学习档案')
            .fontSize(18)
            .fontWeight(FontWeight.Bold)
            .fontColor(Color.White)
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
          // 数据统计
          Row() {
            StatItem({ value: this.coins, label: '学习币', color: '#E8734A' })
            Divider().vertical(true).height(40).strokeWidth(1).color('#f5f0e8')
            StatItem({ value: this.uploadCount, label: '上传资料', color: '#2D5A27' })
            Divider().vertical(true).height(40).strokeWidth(1).color('#f5f0e8')
            StatItem({ value: this.likeCount, label: '获赞次数', color: '#F2C84B' })
          }
          .width('100%')
          .backgroundColor(Color.White)
          .borderRadius(16)
          .padding({ top: 16, bottom: 16 })

          // 会员卡片
          Row() {
            Column({ space: 4 }) {
              Text('当前身份')
                .fontSize(12)
                .fontColor('rgba(255,255,255,0.7)')
              Text('普通用户')
                .fontSize(16)
                .fontWeight(FontWeight.Bold)
                .fontColor(Color.White)
              Text('升级会员 · 解锁AI预测')
                .fontSize(12)
                .fontColor('#F2C84B')
            }
            .alignItems(HorizontalAlign.Start)
            .layoutWeight(1)

            Text('9.9元/月')
              .fontSize(13)
              .fontWeight(FontWeight.Bold)
              .fontColor('#2D5A27')
              .padding({ left: 16, right: 16, top: 8, bottom: 8 })
              .backgroundColor('#F2C84B')
              .borderRadius(10)
          }
          .width('100%')
          .padding(16)
          .backgroundColor('#2D5A27')
          .borderRadius(16)

          // 菜单列表
          Column() {
            MenuRow({ icon: '📁', title: '我上传的资料' })
            MenuRow({ icon: '🪙', title: '学习币记录' })
            MenuRow({ icon: '📅', title: '复习计划' })
            MenuRow({ icon: '⚙️', title: '设置', isLast: true })
          }
          .backgroundColor(Color.White)
          .borderRadius(16)
          .width('100%')

          Blank().height(20)
        }
        .padding({ left: 20, right: 20, top: 14 })
      }
      .scrollBar(BarState.Off)
      .flex({ grow: 1 })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F0E8')
  }
}

@Component
struct StatItem {
  @Prop value: number
  @Prop label: string
  @Prop color: string

  build() {
    Column({ space: 4 }) {
      Text(`${this.value}`)
        .fontSize(24)
        .fontWeight(FontWeight.Bold)
        .fontColor(this.color)
      Text(this.label)
        .fontSize(12)
        .fontColor('#888888')
    }
    .layoutWeight(1)
    .alignItems(HorizontalAlign.Center)
  }
}

@Component
struct MenuRow {
  @Prop icon: string
  @Prop title: string
  @Prop isLast: boolean = false

  build() {
    Row() {
      Text(this.icon).fontSize(18).margin({ right: 12 })
      Text(this.title)
        .fontSize(14)
        .fontColor('#1a1a1a')
        .layoutWeight(1)
      Text('›')
        .fontSize(18)
        .fontColor('#AAAAAA')
    }
    .width('100%')
    .padding({ left: 16, right: 16, top: 14, bottom: 14 })
    .border({ width: { bottom: this.isLast ? 0 : 1 }, color: '#f5f0e8' })
  }
}
