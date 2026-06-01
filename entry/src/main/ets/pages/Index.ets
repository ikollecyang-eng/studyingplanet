import { HomePage } from '../views/HomePage'
import { AIPredictPage } from '../views/AIPredictPage'
import { UploadPage } from '../views/UploadPage'
import { CommunityPage } from '../views/CommunityPage'
import { ProfilePage } from '../views/ProfilePage'

@Entry
@Component
struct Index {
  @State currentTab: number = 0

  build() {
    Column() {
      Tabs({ barPosition: BarPosition.End, index: this.currentTab }) {
        TabContent() { HomePage() }
        .tabBar(this.TabBarItem(0, '🏠', '首页'))

        TabContent() { CommunityPage() }
        .tabBar(this.TabBarItem(1, '📚', '社区'))

        TabContent() { UploadPage() }
        .tabBar(this.TabBarItem(2, '➕', '上传'))

        TabContent() { AIPredictPage() }
        .tabBar(this.TabBarItem(3, '🤖', 'AI预测'))

        TabContent() { ProfilePage() }
        .tabBar(this.TabBarItem(4, '👤', '我的'))
      }
      .onChange((index: number) => { this.currentTab = index })
      .barHeight(64)
      .backgroundColor('#F5F0E8')
    }
    .width('100%').height('100%')
  }

  @Builder
  TabBarItem(index: number, icon: string, label: string) {
    Column() {
      Text(icon).fontSize(22)
      Text(label)
        .fontSize(10)
        .fontColor(this.currentTab === index ? '#E8734A' : '#AAAAAA')
        .margin({ top: 2 })
      if (this.currentTab === index) {
        Divider().width(20).strokeWidth(3).color('#E8734A').margin({ top: 3 }).borderRadius(2)
      }
    }
    .width(64).height(56)
    .justifyContent(FlexAlign.Center).alignItems(HorizontalAlign.Center)
  }
}
