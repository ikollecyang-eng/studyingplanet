// 考点星球 - 鸿蒙原子服务桌面卡片
// 2x2 小尺寸卡片 + 4x2 宽卡片，桌面显示考试倒计时 + 预测考点

import formInfo from '@ohos.app.form.formInfo'
import FormExtensionAbility from '@ohos.app.form.FormExtensionAbility'

// ===== 2x2 小卡片（ExamCountdownCard） =====
@Entry
@Component
struct ExamCountdownCard {
  @LocalStorageProp('daysLeft') daysLeft: number = 7
  @LocalStorageProp('courseName') courseName: string = '数据库原理'
  @LocalStorageProp('topPredict') topPredict: string = '事务管理'

  build() {
    Column({ space: 6 }) {
      // 顶部：课程名
      Row({ space: 4 }) {
        Text('🎯')
          .fontSize(13)
        Text(this.courseName)
          .fontSize(12)
          .fontColor('#2D5A27')
          .fontWeight(FontWeight.Bold)
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
      }
      .width('100%')

      // 中部：倒计时大数字
      Column({ space: 2 }) {
        Text(`${this.daysLeft}`)
          .fontSize(40)
          .fontWeight(FontWeight.Bold)
          .fontColor('#E8734A')
          .lineHeight(44)
        Text('天后考试')
          .fontSize(11)
          .fontColor('#888888')
      }
      .alignItems(HorizontalAlign.Center)
      .width('100%')

      // 底部：热门预测考点
      Row() {
        Text('预测：')
          .fontSize(10)
          .fontColor('#AAAAAA')
        Text(this.topPredict)
          .fontSize(10)
          .fontColor('#E8734A')
          .fontWeight(FontWeight.Bold)
          .layoutWeight(1)
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
        Text('★★★★★')
          .fontSize(9)
          .fontColor('#F2C84B')
      }
      .width('100%')
      .padding({ left: 8, right: 8, top: 5, bottom: 5 })
      .backgroundColor('#FFF8EC')
      .borderRadius(8)
    }
    .width('100%')
    .height('100%')
    .padding(14)
    .backgroundColor(Color.White)
    .borderRadius(16)
    .justifyContent(FlexAlign.SpaceBetween)
  }
}

// ===== 4x2 宽卡片（ExamWideBannerCard） =====
@Entry
@Component
struct ExamWideBannerCard {
  @LocalStorageProp('daysLeft') daysLeft: number = 7
  @LocalStorageProp('courseName') courseName: string = '数据库原理'

  private predictList: Array<{ topic: string, stars: number }> = [
    { topic: '事务管理', stars: 5 },
    { topic: 'SQL优化', stars: 5 },
    { topic: '范式理论', stars: 4 },
  ]

  starsStr(n: number): string {
    return '★'.repeat(n) + '☆'.repeat(5 - n)
  }

  build() {
    Row({ space: 0 }) {
      // 左侧：倒计时
      Column({ space: 6 }) {
        Text(this.courseName)
          .fontSize(13)
          .fontWeight(FontWeight.Bold)
          .fontColor(Color.White)
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
        Text(`${this.daysLeft}`)
          .fontSize(48)
          .fontWeight(FontWeight.Bold)
          .fontColor(Color.White)
          .lineHeight(52)
        Text('天后考试')
          .fontSize(12)
          .fontColor('rgba(255,255,255,0.7)')
      }
      .width('38%')
      .height('100%')
      .padding({ left: 16, top: 14, bottom: 14 })
      .backgroundColor('#2D5A27')
      .borderRadius({ topLeft: 16, bottomLeft: 16 })
      .alignItems(HorizontalAlign.Start)
      .justifyContent(FlexAlign.SpaceBetween)

      // 右侧：预测考点列表
      Column({ space: 0 }) {
        Row() {
          Text('🎯 AI预测考点')
            .fontSize(12)
            .fontWeight(FontWeight.Bold)
            .fontColor('#1a1a1a')
        }
        .width('100%')
        .padding({ bottom: 8 })
        .border({ width: { bottom: 1 }, color: '#f5f0e8' })

        ForEach(this.predictList, (item: { topic: string, stars: number }, index: number) => {
          Row() {
            Text(item.topic)
              .fontSize(12)
              .fontColor('#333333')
              .layoutWeight(1)
            Text(this.starsStr(item.stars))
              .fontSize(10)
              .fontColor('#F2C84B')
          }
          .width('100%')
          .padding({ top: 6, bottom: 6 })
          .border({ width: { bottom: index < this.predictList.length - 1 ? 1 : 0 }, color: '#f5f0e8' })
        })
      }
      .layoutWeight(1)
      .height('100%')
      .padding({ left: 12, right: 12, top: 14, bottom: 14 })
      .backgroundColor(Color.White)
      .borderRadius({ topRight: 16, bottomRight: 16 })
      .justifyContent(FlexAlign.Start)
    }
    .width('100%')
    .height('100%')
    .shadow({ radius: 8, color: 'rgba(0,0,0,0.08)', offsetX: 0, offsetY: 2 })
  }
}

// ===== FormExtensionAbility（卡片生命周期管理） =====
export default class ExamWidgetAbility extends FormExtensionAbility {
  onAddForm(want: Want): formInfo.FormBindingData {
    const formData: Record<string, string | number> = {
      'courseName': '数据库原理',
      'daysLeft': 7,
      'topPredict': '事务管理',
    }
    return formBindingData.createFormBindingData(formData)
  }

  onUpdateForm(formId: string): void {
    // TODO: 从本地数据库/网络读取最新考试信息，推送更新
    const formData: Record<string, string | number> = {
      'courseName': '数据库原理',
      'daysLeft': 7,
      'topPredict': '事务管理',
    }
    formProvider.updateForm(formId, formBindingData.createFormBindingData(formData))
  }

  onDestroyForm(formId: string): void {
    console.log(`Form ${formId} destroyed`)
  }
}
