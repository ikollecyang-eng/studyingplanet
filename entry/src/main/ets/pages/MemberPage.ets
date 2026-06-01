import router from '@ohos.router'

interface MemberPlan {
  planId: string
  name: string
  price: number
  originalPrice: number
  unit: string
  badge: string
  features: string[]
}

interface CoinPkg {
  coins: number
  price: number
  bonus: number
}

const PLANS: MemberPlan[] = [
  { planId: 'monthly', name: '月会员', price: 9.9, originalPrice: 19.9, unit: '月', badge: '', features: ['无限AI总结', 'AI考点预测', '智能出卷', '专属复习计划'] },
  { planId: 'quarterly', name: '季会员', price: 24.9, originalPrice: 59.7, unit: '季度', badge: '最划算', features: ['无限AI总结', 'AI考点预测', '智能出卷', '专属复习计划', '优先客服'] },
  { planId: 'yearly', name: '年会员', price: 79.9, originalPrice: 238.8, unit: '年', badge: '年度特惠', features: ['无限AI总结', 'AI考点预测', '智能出卷', '专属复习计划', '优先客服', '专属勋章'] },
]

const COIN_PKGS: CoinPkg[] = [
  { coins: 50, price: 5, bonus: 0 },
  { coins: 120, price: 10, bonus: 20 },
  { coins: 300, price: 25, bonus: 80 },
]

@Entry
@Component
struct MemberPage {
  @State selectedPlan: string = 'quarterly'
  @State activeTab: number = 0
  @State userCoins: number = 128

  get currentPlan(): MemberPlan {
    for (let i = 0; i < PLANS.length; i++) {
      if (PLANS[i].planId === this.selectedPlan) return PLANS[i]
    }
    return PLANS[1]
  }

  build() {
    Column() {
      Column({ space: 6 }) {
        Row() {
          Stack() {
            Circle().width(36).height(36).fill('rgba(255,255,255,0.15)')
            Text('←').fontSize(18).fontColor(Color.White)
          }
          .onClick(() => { router.back() })
          Column().layoutWeight(1)
        }
        .width('100%').padding({ bottom: 8 })
        Text('🎓 考点星球会员').fontSize(22).fontWeight(FontWeight.Bold).fontColor(Color.White)
        Text('解锁全部AI超能力，高效备考').fontSize(13).fontColor('rgba(255,255,255,0.7)')
      }
      .width('100%').padding({ left: 20, right: 20, top: 12, bottom: 24 })
      .backgroundColor('#1a3a16').borderRadius({ bottomLeft: 28, bottomRight: 28 })

      Scroll() {
        Column({ space: 0 }) {
          Row() {
            this.TabBtn('🎖 开通会员', 0)
            this.TabBtn('🪙 充值学习币', 1)
          }
          .width('100%').margin({ top: 20, bottom: 16 }).padding({ left: 20, right: 20 })

          if (this.activeTab === 0) {
            Column({ space: 10 }) {
              ForEach(PLANS, (plan: MemberPlan) => {
                Column({ space: 10 }) {
                  Row() {
                    Column({ space: 2 }) {
                      Row({ space: 8 }) {
                        Text(plan.name).fontSize(16).fontWeight(FontWeight.Bold)
                          .fontColor(this.selectedPlan === plan.planId ? '#E8734A' : '#1a1a1a')
                        if (plan.badge.length > 0) {
                          Text(plan.badge).fontSize(10).fontColor(Color.White)
                            .padding({ left: 6, right: 6, top: 2, bottom: 2 })
                            .backgroundColor('#E8734A').borderRadius(5)
                        }
                      }
                      Text('原价 ¥' + plan.originalPrice + '/' + plan.unit)
                        .fontSize(11).fontColor('#AAAAAA')
                    }
                    .alignItems(HorizontalAlign.Start).layoutWeight(1)
                    Column({ space: 2 }) {
                      Text('¥' + plan.price).fontSize(28).fontWeight(FontWeight.Bold)
                        .fontColor(this.selectedPlan === plan.planId ? '#E8734A' : '#1a1a1a')
                      Text('/ ' + plan.unit).fontSize(12).fontColor('#888888')
                    }
                    .alignItems(HorizontalAlign.End)
                  }
                  .width('100%')

                  Flex({ wrap: FlexWrap.Wrap }) {
                    ForEach(plan.features, (f: string) => {
                      Row({ space: 3 }) {
                        Text('✓').fontSize(10).fontColor('#2D5A27')
                        Text(f).fontSize(11).fontColor('#444444')
                      }
                      .padding({ left: 6, right: 8, top: 3, bottom: 3 })
                      .backgroundColor('#EAF3DE').borderRadius(5).margin({ right: 6, bottom: 6 })
                    })
                  }
                  .width('100%')
                }
                .width('100%').padding(16).backgroundColor(Color.White).borderRadius(16)
                .border({ width: this.selectedPlan === plan.planId ? 2 : 1, color: this.selectedPlan === plan.planId ? '#E8734A' : '#f0ece4' })
                .onClick(() => { this.selectedPlan = plan.planId })
              })
            }
            .padding({ left: 20, right: 20 })

            Column({ space: 8 }) {
              Button('立即开通 · ¥' + this.currentPlan.price + '/' + this.currentPlan.unit)
                .width('100%').height(52).fontSize(16).fontWeight(FontWeight.Bold)
                .fontColor(Color.White).backgroundColor('#E8734A').borderRadius(14)
              Text('支持华为支付 · 随时可取消').fontSize(12).fontColor('#888888').textAlign(TextAlign.Center)
            }
            .padding({ left: 20, right: 20, top: 16 })
          }

          if (this.activeTab === 1) {
            Column({ space: 12 }) {
              Row({ space: 12 }) {
                Text('🪙').fontSize(32)
                Column({ space: 4 }) {
                  Text('当前学习币').fontSize(12).fontColor('rgba(255,255,255,0.7)')
                  Text(this.userCoins + ' 币').fontSize(26).fontWeight(FontWeight.Bold).fontColor(Color.White)
                }
                .alignItems(HorizontalAlign.Start)
              }
              .width('100%').padding(16).backgroundColor('#2D5A27').borderRadius(16)

              Column({ space: 10 }) {
                Text('📖 如何免费赚取学习币').fontSize(14).fontWeight(FontWeight.Bold).fontColor('#1a1a1a').width('100%')
                Row({ space: 8 }) {
                  this.EarnItem('📤', '上传真题', '+10币')
                  this.EarnItem('📝', '上传笔记', '+5币')
                  this.EarnItem('👍', '获得点赞', '+2币')
                  this.EarnItem('📅', '每日签到', '+1币')
                }
                .width('100%')
              }
              .width('100%').padding(16).backgroundColor(Color.White).borderRadius(16)

              ForEach(COIN_PKGS, (p: CoinPkg) => {
                Row() {
                  Row({ space: 8 }) {
                    Text('🪙').fontSize(20)
                    Column({ space: 3 }) {
                      Row({ space: 6 }) {
                        Text(p.coins + ' 学习币').fontSize(15).fontWeight(FontWeight.Bold).fontColor('#1a1a1a')
                        if (p.bonus > 0) {
                          Text('+赠' + p.bonus).fontSize(11).fontColor(Color.White)
                            .padding({ left: 6, right: 6, top: 2, bottom: 2 })
                            .backgroundColor('#E8734A').borderRadius(6)
                        }
                      }
                      Text(p.bonus > 0 ? '实际到账 ' + (p.coins + p.bonus) + ' 币' : '标准充值')
                        .fontSize(12).fontColor('#888888')
                    }
                    .alignItems(HorizontalAlign.Start)
                  }
                  .layoutWeight(1)
                  Button('¥' + p.price).height(36).fontSize(14).fontWeight(FontWeight.Bold)
                    .fontColor(Color.White).backgroundColor('#2D5A27').borderRadius(10)
                    .padding({ left: 16, right: 16 })
                }
                .width('100%').padding(14).backgroundColor(Color.White).borderRadius(14).margin({ bottom: 10 })
              })
            }
            .padding({ left: 20, right: 20 })
          }

          Column().height(30)
        }
      }
      .scrollBar(BarState.Off).layoutWeight(1).backgroundColor('#F5F0E8')
    }
    .width('100%').height('100%').backgroundColor('#F5F0E8')
  }

  @Builder TabBtn(label: string, idx: number) {
    Column() {
      Text(label).fontSize(14)
        .fontWeight(this.activeTab === idx ? FontWeight.Bold : FontWeight.Normal)
        .fontColor(this.activeTab === idx ? '#1a1a1a' : '#AAAAAA').padding({ bottom: 8 })
      if (this.activeTab === idx) {
        Divider().strokeWidth(2).color('#E8734A').width(40).borderRadius(1)
      }
    }
    .layoutWeight(1).alignItems(HorizontalAlign.Center).onClick(() => { this.activeTab = idx })
  }

  @Builder EarnItem(icon: string, action: string, coins: string) {
    Column({ space: 4 }) {
      Text(icon).fontSize(22)
      Text(action).fontSize(11).fontColor('#555555').textAlign(TextAlign.Center)
      Text(coins).fontSize(12).fontColor('#E8734A').fontWeight(FontWeight.Bold)
    }
    .layoutWeight(1).padding({ top: 10, bottom: 10 })
    .backgroundColor('#F5F0E8').borderRadius(10).alignItems(HorizontalAlign.Center)
  }
}
