import UIAbility from '@ohos.app.ability.UIAbility'
import hilog from '@ohos.hilog'
import window from '@ohos.window'

export default class EntryAbility extends UIAbility {
  onCreate(): void {
    hilog.info(0xA000, 'EntryAbility', '考点星球启动')
  }

  onDestroy(): void {
    hilog.info(0xA000, 'EntryAbility', '考点星球销毁')
  }

  onWindowStageCreate(windowStage: window.WindowStage): void {
    windowStage.loadContent('pages/Index', (err) => {
      if (err.code) {
        hilog.error(0xA000, 'EntryAbility', '加载失败: %{public}s', JSON.stringify(err))
      }
    })
  }

  onWindowStageDestroy(): void {}
  onForeground(): void {}
  onBackground(): void {}
}
