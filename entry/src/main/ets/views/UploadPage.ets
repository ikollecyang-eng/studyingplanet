import router from '@ohos.router'

interface ParsedTag {
  label: string
  color: string
  textColor: string
}

const PARSED_TAGS: ParsedTag[] = [
  { label: '课程：高等数学A', color: '#eaf3de', textColor: '#3B6D11' },
  { label: '年份：2023', color: '#eaf3de', textColor: '#3B6D11' },
  { label: '选择题 × 10', color: '#faeeda', textColor: '#854F0B' },
  { label: '证明题 × 4', color: '#faeeda', textColor: '#854F0B' },
  { label: '填空题 × 8', color: '#faece7', textColor: '#993C1D' },
]

@Component
export struct UploadPage {
  @State uploading: boolean = false
  @State parsed: boolean = false
  @State fileName: string = ''

  build() {
    Column() {
      Row() {
        Column() {
          Text('贡献资料').fontSize(11).fontColor('rgba(255,255,255,0.7)')
          Text('上传真题 🎁').fontSize(18).fontWeight(FontWeight.Bold).fontColor(Color.White)
        }
        .alignItems(HorizontalAlign.Start).layoutWeight(1)
        Stack() {
          Circle().width(36).height(36).fill('#F2C84B')
          Text('王').fontSize(14).fontColor('#2D5A27').fontWeight(FontWeight.Bold)
        }
      }
      .width('100%').padding({ left: 20, right: 20, top: 12, bottom: 20 })
      .backgroundColor('#2D5A27').borderRadius({ bottomLeft: 24, bottomRight: 24 })

      Scroll() {
        Column({ space: 12 }) {
          Column({ space: 12 }) {
            Text('📁 上传文件').fontSize(14).fontWeight(FontWeight.Bold).fontColor('#1a1a1a').width('100%')
            Column({ space: 8 }) {
              Text('📄').fontSize(40)
              Text('点击上传').fontSize(14).fontColor('#888888')
              Text('支持 PDF、图片、Word').fontSize(12).fontColor('#AAAAAA')
            }
            .width('100%').padding({ top: 30, bottom: 30 })
            .alignItems(HorizontalAlign.Center).justifyContent(FlexAlign.Center)
            .border({ width: 2, color: '#e0dbd2', style: BorderStyle.Dashed }).borderRadius(12)
            .onClick(() => { this.fileName = '高数A期末2023.pdf'; this.parsed = true })

            if (this.fileName !== '') {
              Row({ space: 8 }) {
                Text('✅').fontSize(16)
                Text(this.fileName).fontSize(13).fontColor('#2D5A27').fontWeight(FontWeight.Medium)
              }
              .width('100%').padding(10).backgroundColor('#EAF3DE').borderRadius(8)
            }
          }
          .width('100%').padding(16).backgroundColor(Color.White).borderRadius(16)

          if (this.parsed) {
            Column({ space: 10 }) {
              Text('📝 AI自动识别结果').fontSize(14).fontWeight(FontWeight.Bold).fontColor('#1a1a1a').width('100%')
              Flex({ wrap: FlexWrap.Wrap }) {
                ForEach(PARSED_TAGS, (tag: ParsedTag) => {
                  Text(tag.label).fontSize(12).fontColor(tag.textColor)
                    .padding({ left: 12, right: 12, top: 6, bottom: 6 })
                    .backgroundColor(tag.color).borderRadius(8).margin({ right: 8, bottom: 8 })
                })
              }
              .width('100%')
            }
            .width('100%').padding(16).backgroundColor(Color.White).borderRadius(16)
          }

          Column({ space: 12 }) {
            Text('📋 补充信息').fontSize(14).fontWeight(FontWeight.Bold).fontColor('#1a1a1a').width('100%')
            Column({ space: 4 }) {
              Text('学校').fontSize(12).fontColor('#888888')
              TextInput({ placeholder: '请输入学校名称' }).fontSize(14).height(48).backgroundColor('#F5F0E8').borderRadius(10)
            }.width('100%').alignItems(HorizontalAlign.Start)
            Column({ space: 4 }) {
              Text('专业').fontSize(12).fontColor('#888888')
              TextInput({ placeholder: '请输入专业' }).fontSize(14).height(48).backgroundColor('#F5F0E8').borderRadius(10)
            }.width('100%').alignItems(HorizontalAlign.Start)
          }
          .width('100%').padding(16).backgroundColor(Color.White).borderRadius(16)

          Button(this.uploading ? '上传中...' : '📤 确认上传 · 获得 +10 学习币')
            .width('100%').height(52).fontSize(15).fontWeight(FontWeight.Bold)
            .fontColor(Color.White).backgroundColor('#E8734A').borderRadius(14)
            .enabled(!this.uploading)
            .onClick(() => { this.uploading = true; setTimeout(() => { this.uploading = false }, 1500) })

          Row({ space: 10 }) {
            Text('🪙').fontSize(20)
            Text('上传真题 +10币  |  上传笔记 +5币  |  获得点赞 +2币')
              .fontSize(12).fontColor('#b88a00').lineHeight(20).layoutWeight(1)
          }
          .width('100%').padding(14).backgroundColor('#FFF8EC')
          .border({ width: 1, color: '#F2C84B' }).borderRadius(14)

          Column().height(20)
        }
        .padding({ left: 20, right: 20, top: 16 })
      }
      .scrollBar(BarState.Off).layoutWeight(1)
    }
    .width('100%').height('100%').backgroundColor('#F5F0E8')
  }
}
