import { HomePage } from '../views/HomePage'
import { AIPredictPage } from '../views/AIPredictPage'
import { CommunityPage } from '../views/CommunityPage'

interface NavItem {
  navKey: string
  icon: string
  label: string
}

const NAV_ITEMS: NavItem[] = [
  { navKey: 'home', icon: '🏠', label: '首页' },
  { navKey: 'ai', icon: '🤖', label: 'AI预测' },
  { navKey: 'community', icon: '👥', label: '社区' },
]

@Entry
@Component
struct TabletHomePage {
  @State selectedNav: string = 'home'

  build() {
    Row() {
      // 左侧导航
      Column({ space: 0 }) {
        Column({ space: 6 }) {
          Text('🌟').fontSize(36)
          Text('考点星球').fontSize(16).fontWeight(FontWeight.Bold).fontColor(Color.White)
        }
        .width('100%').padding({ top: 32, bottom: 24 })
        .alignItems(HorizontalAlign.Center)
        .border({ width: { bottom: 1 }, color: 'rgba(255,255,255,0.12)' })

        Column({ space: 4 }) {
          ForEach(NAV_ITEMS, (item: NavItem) => {
            Row({ space: 12 }) {
              Text(item.icon).fontSize(20)
              Text(item.label).fontSize(14)
                .fontColor(this.selectedNav === item.navKey ? '#F2C84B' : 'rgba(255,255,255,0.8)')
                .fontWeight(this.selectedNav === item.navKey ? FontWeight.Bold : FontWeight.Normal)
            }
            .width('100%')
            .padding({ left: 20, right: 12, top: 12, bottom: 12 })
            .backgroundColor(this.selectedNav === item.navKey ? 'rgba(242,200,75,0.15)' : 'transparent')
            .borderRadius({ topRight: 12, bottomRight: 12 })
            .border({ width: { left: this.selectedNav === item.navKey ? 3 : 0 }, color: '#F2C84B' })
            .onClick(() => { this.selectedNav = item.navKey })
          })
        }
        .width('100%').padding({ top: 16 }).layoutWeight(1)
      }
      .width(180).height('100%').backgroundColor('#2D5A27')

      // 右侧内容
      Column() {
        if (this.selectedNav === 'home') { HomePage() }
        else if (this.selectedNav === 'ai') { AIPredictPage() }
        else { CommunityPage() }
      }
      .layoutWeight(1).height('100%').backgroundColor('#F5F0E8')
      .borderRadius({ topLeft: 24, bottomLeft: 24 }).clip(true)
    }
    .width('100%').height('100%')
  }
}
