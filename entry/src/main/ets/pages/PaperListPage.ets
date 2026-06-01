import router from '@ohos.router'

interface PaperListItem {
  id: string
  courseName: string
  year: number
  semester: string
  university: string
  major: string
  tags: string[]
  rating: number
  downloadCount: number
  emoji: string
  bgColor: string
}

const MOCK_LIST: PaperListItem[] = [
  { id: '1', courseName: '数据库原理', year: 2023, semester: '期末', university: '南京大学', major: '计算机', tags: ['含答案', 'AI解析'], rating: 4.9, downloadCount: 1284, emoji: '🗃️', bgColor: '#ffd6b0' },
  { id: '2', courseName: '高等数学A', year: 2023, semester: '期末', university: '南京大学', major: '计算机', tags: ['完整版'], rating: 4.8, downloadCount: 982, emoji: '📐', bgColor: '#a8d8a8' },
  { id: '3', courseName: '离散数学', year: 2022, semester: '期末', university: '北京邮电大学', major: '软件工程', tags: ['含答案'], rating: 4.7, downloadCount: 756, emoji: '🔣', bgColor: '#b0d4ff' },
  { id: '4', courseName: '机器学习', year: 2023, semester: '期末', university: '吉林大学', major: '人工智能', tags: ['AI解析', '完整版'], rating: 4.9, downloadCount: 634, emoji: '🤖', bgColor: '#f5b0d6' },
  { id: '5', courseName: '操作系统', year: 2023, semester: '期末', university: '南京大学', major: '计算机', tags: ['含答案'], rating: 4.6, downloadCount: 521, emoji: '💻', bgColor: '#d4f0ff' },
  { id: '6', courseName: '计算机网络', year: 2022, semester: '期中', university: '华东理工大学', major: '计算机', tags: ['完整版'], rating: 4.7, downloadCount: 498, emoji: '🌐', bgColor: '#ffe4b0' },
]

const SORT_OPTIONS: string[] = ['最热', '最新', '评分']

@Entry
@Component
struct PaperListPage {
  @State keyword: string = ''
  @State sortIdx: number = 0
  @State yearFilter: string = ''

  get displayList(): PaperListItem[] {
    let list = MOCK_LIST.filter(p => {
      const kw = this.keyword.trim().toLowerCase()
      if (kw && !p.courseName.toLowerCase().includes(kw) && !p.university.toLowerCase().includes(kw)) return false
      if (this.yearFilter && p.year.toString() !== this.yearFilter) return false
      return true
    })
    if (this.sortIdx === 0) list = list.sort((a, b) => b.downloadCount - a.downloadCount)
    else if (this.sortIdx === 1) list = list.sort((a, b) => b.year - a.year)
    else list = list.sort((a, b) => b.rating - a.rating)
    return list
  }

  build() {
    Column() {
      Column({ space: 12 }) {
        Row() {
          Stack() {
            Circle().width(36).height(36).fill('rgba(255,255,255,0.15)')
            Text('←').fontSize(18).fontColor(Color.White)
          }
          .onClick(() => { router.back() })

          Text('全部真题')
            .fontSize(17).fontWeight(FontWeight.Bold).fontColor(Color.White)
            .layoutWeight(1).textAlign(TextAlign.Center)

          Column().width(36)
        }
        .width('100%')

        Row({ space: 8 }) {
          Text('🔍').fontSize(15)
          TextInput({ placeholder: '搜索课程名、学校...', text: this.keyword })
            .fontSize(13).height(36).backgroundColor('transparent')
            .layoutWeight(1).fontColor(Color.White)
            .placeholderColor('rgba(255,255,255,0.5)')
            .onChange(v => { this.keyword = v })
        }
        .width('100%')
        .padding({ left: 14, right: 14 })
        .height(44)
        .backgroundColor('rgba(255,255,255,0.18)')
        .borderRadius(14)
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 12, bottom: 18 })
      .backgroundColor('#2D5A27')
      .borderRadius({ bottomLeft: 24, bottomRight: 24 })

      // 排序栏
      Row() {
        Text('共 ' + this.displayList.length + ' 份真题')
          .fontSize(13).fontColor('#888888')
        Row({ space: 6 }) {
          ForEach(SORT_OPTIONS, (label: string, idx: number) => {
            Text(label)
              .fontSize(12)
              .padding({ left: 10, right: 10, top: 4, bottom: 4 })
              .backgroundColor(this.sortIdx === idx ? '#E8734A' : '#F5F0E8')
              .fontColor(this.sortIdx === idx ? Color.White : '#888888')
              .borderRadius(8)
              .onClick(() => { this.sortIdx = idx })
          })
        }
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 10, bottom: 10 })
      .backgroundColor(Color.White)
      .border({ width: { bottom: 1 }, color: '#f0ece4' })
      .justifyContent(FlexAlign.SpaceBetween)

      if (this.displayList.length === 0) {
        Column({ space: 12 }) {
          Text('📭').fontSize(48)
          Text('暂无匹配真题').fontSize(15).fontColor('#AAAAAA')
        }
        .width('100%').layoutWeight(1)
        .justifyContent(FlexAlign.Center).alignItems(HorizontalAlign.Center)
      } else {
        List({ space: 10 }) {
          ForEach(this.displayList, (paper: PaperListItem) => {
            ListItem() {
              Row({ space: 12 }) {
                Stack() {
                  Column().width(64).height(64).backgroundColor(paper.bgColor).borderRadius(12)
                  Text(paper.emoji).fontSize(28)
                }
                .width(64).height(64)

                Column({ space: 5 }) {
                  Row({ space: 6 }) {
                    Text(paper.courseName)
                      .fontSize(15).fontWeight(FontWeight.Bold).fontColor('#1a1a1a')
                      .layoutWeight(1).maxLines(1)
                    Text(paper.year + paper.semester)
                      .fontSize(11).fontColor('#E8734A')
                      .padding({ left: 6, right: 6, top: 2, bottom: 2 })
                      .backgroundColor('#FFF0EC').borderRadius(5)
                  }
                  Text('🏫 ' + paper.university + ' · ' + paper.major)
                    .fontSize(12).fontColor('#888888').maxLines(1)
                  Row({ space: 6 }) {
                    ForEach(paper.tags, (tag: string) => {
                      Text(tag).fontSize(10).fontColor('#3B6D11')
                        .padding({ left: 6, right: 6, top: 2, bottom: 2 })
                        .backgroundColor('#EAF3DE').borderRadius(4)
                    })
                  }
                  Row({ space: 12 }) {
                    Text('⭐ ' + paper.rating.toFixed(1)).fontSize(12).fontColor('#1a1a1a')
                    Text('⬇ ' + paper.downloadCount).fontSize(12).fontColor('#888888')
                    Text('查看 ›').fontSize(12).fontColor('#E8734A')
                  }
                }
                .layoutWeight(1).alignItems(HorizontalAlign.Start)
              }
              .width('100%').padding(14)
              .backgroundColor(Color.White).borderRadius(16)
              .alignItems(VerticalAlign.Center)
              .onClick(() => { router.pushUrl({ url: 'pages/PaperDetailPage' }) })
            }
          })
          ListItem() { Column().height(20) }
        }
        .width('100%').layoutWeight(1)
        .padding({ left: 16, right: 16, top: 12 })
      }
    }
    .width('100%').height('100%').backgroundColor('#F5F0E8')
  }
}
