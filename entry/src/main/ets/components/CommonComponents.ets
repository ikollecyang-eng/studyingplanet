import promptAction from '@ohos.promptAction'

@Component
export struct EmptyState {
  @Prop emoji: string = '📭'
  @Prop title: string = '暂无内容'
  @Prop subtitle: string = ''
  @Prop btnLabel: string = ''
  onBtnTap: () => void = () => {}

  build() {
    Column({ space: 14 }) {
      Text(this.emoji).fontSize(56)
      Text(this.title).fontSize(16).fontColor('#888888').fontWeight(FontWeight.Medium)
      if (this.subtitle !== '') {
        Text(this.subtitle).fontSize(13).fontColor('#BBBBBB').textAlign(TextAlign.Center).lineHeight(20)
      }
      if (this.btnLabel !== '') {
        Button(this.btnLabel)
          .height(42).fontSize(14).fontColor(Color.White)
          .backgroundColor('#E8734A').borderRadius(12).padding({ left: 24, right: 24 })
          .onClick(() => { this.onBtnTap() })
      }
    }
    .width('100%').padding({ top: 60, bottom: 60 })
    .alignItems(HorizontalAlign.Center).justifyContent(FlexAlign.Center)
  }
}

@Component
export struct LoadingState {
  @Prop text: string = '加载中...'

  build() {
    Column({ space: 14 }) {
      LoadingProgress().width(44).height(44).color('#E8734A')
      Text(this.text).fontSize(14).fontColor('#AAAAAA')
    }
    .width('100%').padding({ top: 60, bottom: 60 })
    .alignItems(HorizontalAlign.Center).justifyContent(FlexAlign.Center)
  }
}

@Component
export struct ErrorState {
  @Prop title: string = '加载失败'
  @Prop subtitle: string = '请检查网络后重试'
  onRetry: () => void = () => {}

  build() {
    Column({ space: 14 }) {
      Text('😵').fontSize(48)
      Text(this.title).fontSize(16).fontColor('#888888').fontWeight(FontWeight.Medium)
      Text(this.subtitle).fontSize(13).fontColor('#BBBBBB').textAlign(TextAlign.Center).lineHeight(20)
      Button('重新加载')
        .height(42).fontSize(14).fontColor('#2D5A27')
        .backgroundColor('#EAF3DE').borderRadius(12).padding({ left: 24, right: 24 })
        .onClick(() => { this.onRetry() })
    }
    .width('100%').padding({ top: 60, bottom: 60 })
    .alignItems(HorizontalAlign.Center).justifyContent(FlexAlign.Center)
  }
}

@Component
export struct StarRating {
  @Prop score: number
  @Prop starSize: number = 14
  @Prop showNum: boolean = true

  starsStr(): string {
    const full = Math.floor(this.score)
    let s = ''
    for (let i = 0; i < 5; i++) {
      s += i < full ? '★' : '☆'
    }
    return s
  }

  build() {
    Row({ space: 4 }) {
      Text(this.starsStr()).fontSize(this.starSize).fontColor('#F2C84B')
      if (this.showNum) {
        Text(this.score.toFixed(1)).fontSize(this.starSize - 1).fontColor('#1a1a1a').fontWeight(FontWeight.Medium)
      }
    }
  }
}

@Component
export struct CoinBadge {
  @Prop amount: number
  @Prop badgeSize: string = 'normal'

  get fontSize(): number {
    return this.badgeSize === 'small' ? 11 : this.badgeSize === 'large' ? 16 : 13
  }

  build() {
    Row({ space: 3 }) {
      Text('🪙').fontSize(this.fontSize)
      Text(this.amount.toString()).fontSize(this.fontSize).fontColor('#7a5a00').fontWeight(FontWeight.Bold)
    }
    .padding({ left: 8, right: 8, top: 3, bottom: 3 })
    .backgroundColor('#FFF8EC')
    .border({ width: 1, color: '#F2C84B' })
    .borderRadius(10)
  }
}

export class Toast {
  static show(message: string): void {
    try {
      promptAction.showToast({ message: message, duration: 2000 })
    } catch (e) {}
  }

  static success(message: string): void {
    Toast.show('✅ ' + message)
  }

  static error(message: string): void {
    Toast.show('❌ ' + message)
  }
}

@Component
export struct SkeletonCard {
  build() {
    Column({ space: 10 }) {
      Row().width('100%').height(90).backgroundColor('#e8e4dc').borderRadius({ topLeft: 14, topRight: 14 })
      Column({ space: 8 }) {
        Row().width('70%').height(14).backgroundColor('#e8e4dc').borderRadius(7)
        Row().width('50%').height(12).backgroundColor('#e8e4dc').borderRadius(6)
      }
      .width('100%').padding({ left: 12, right: 12, bottom: 12 }).alignItems(HorizontalAlign.Start)
    }
    .width('100%').backgroundColor(Color.White).borderRadius(16)
  }
}
