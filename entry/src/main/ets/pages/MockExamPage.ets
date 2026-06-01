import router from '@ohos.router'

interface MockQuestion {
  id: string
  qtype: string
  content: string
  options: string[]
  answer: string
  explanation: string
  score: number
  chapter: string
  userAnswer: string
  isCorrect: boolean
}

interface TopicOption {
  label: string
  selected: boolean
}

const DEFAULT_QUESTIONS: MockQuestion[] = [
  { id: '1', qtype: '单选', score: 3, chapter: '第6章', content: '关于事务的ACID特性，说法正确的是？', options: ['A. 原子性指事务可以分割执行', 'B. 隔离性指事务之间完全不可见', 'C. 持久性指事务提交后结果永久保存', 'D. 一致性由用户保证与DBMS无关'], answer: 'C', explanation: '持久性指事务一旦提交，结果永久保存，即使系统故障也不丢失。', userAnswer: '', isCorrect: false },
  { id: '2', qtype: '单选', score: 3, chapter: '第4章', content: '关系代数中，投影操作（π）的作用是？', options: ['A. 选取满足条件的元组', 'B. 选取指定的属性列', 'C. 将两个关系合并', 'D. 计算两个关系的差'], answer: 'B', explanation: '投影是从列方向进行的运算，选取指定属性列。', userAnswer: '', isCorrect: false },
  { id: '3', qtype: '填空', score: 4, chapter: '第5章', content: '若关系R满足2NF但不满足3NF，则R中存在___依赖。', options: [], answer: '传递', explanation: '3NF要求消除非主属性对码的传递函数依赖。', userAnswer: '', isCorrect: false },
  { id: '4', qtype: '简答', score: 8, chapter: '第6章', content: '简述事务的四个特性（ACID），并说明数据库系统如何实现这四个特性。', options: [], answer: 'ACID：原子性(undo log)、一致性(完整性约束)、隔离性(并发控制)、持久性(redo log)', explanation: '原子性由回滚日志实现；隔离性由锁/MVCC实现；持久性由重做日志实现。', userAnswer: '', isCorrect: false },
]

@Entry
@Component
struct MockExamPage {
  @State examState: string = 'setup'
  @State topicOptions: TopicOption[] = [
    { label: '事务管理', selected: true }, { label: 'SQL查询', selected: true },
    { label: '范式理论', selected: true }, { label: '索引优化', selected: false },
    { label: '并发控制', selected: false }, { label: '数据库设计', selected: false },
  ]
  @State selectedTypes: string[] = ['单选', '填空', '简答']
  @State questionCount: number = 10
  @State generating: boolean = false
  @State questions: MockQuestion[] = []
  @State currentQ: number = 0
  @State timeLeft: number = 1800
  private timer: number = -1

  aboutToDisappear() { if (this.timer !== -1) clearInterval(this.timer) }

  get timeDisplay(): string {
    const m = Math.floor(this.timeLeft / 60).toString().padStart(2, '0')
    const s = (this.timeLeft % 60).toString().padStart(2, '0')
    return m + ':' + s
  }

  get scoreTotal(): number { return this.questions.reduce((s, q) => s + q.score, 0) }
  get scoreGot(): number { return this.questions.filter(q => q.isCorrect).reduce((s, q) => s + q.score, 0) }
  get correctCount(): number { return this.questions.filter(q => q.isCorrect).length }

  startExam() {
    const qs: MockQuestion[] = []
    for (let i = 0; i < DEFAULT_QUESTIONS.length; i++) {
      const q = DEFAULT_QUESTIONS[i]
      const copy: MockQuestion = { id: q.id, qtype: q.qtype, content: q.content, options: q.options, answer: q.answer, explanation: q.explanation, score: q.score, chapter: q.chapter, userAnswer: '', isCorrect: false }
      qs.push(copy)
    }
    this.questions = qs
    this.currentQ = 0
    this.timeLeft = qs.length * 180
    this.examState = 'exam'
    this.timer = setInterval(() => {
      this.timeLeft -= 1
      if (this.timeLeft <= 0) { this.submitExam() }
    }, 1000)
  }

  submitExam() {
    if (this.timer !== -1) { clearInterval(this.timer); this.timer = -1 }
    const graded: MockQuestion[] = []
    for (let i = 0; i < this.questions.length; i++) {
      const q = this.questions[i]
      const correct = q.userAnswer.trim().toUpperCase() === q.answer.trim().toUpperCase()
      const graded1: MockQuestion = { id: q.id, qtype: q.qtype, content: q.content, options: q.options, answer: q.answer, explanation: q.explanation, score: q.score, chapter: q.chapter, userAnswer: q.userAnswer, isCorrect: correct }
      graded.push(graded1)
    }
    this.questions = graded
    this.examState = 'review'
  }

  setAnswer(qid: string, ans: string) {
    const updated: MockQuestion[] = []
    for (let i = 0; i < this.questions.length; i++) {
      const q = this.questions[i]
      if (q.id === qid) {
        const u: MockQuestion = { id: q.id, qtype: q.qtype, content: q.content, options: q.options, answer: q.answer, explanation: q.explanation, score: q.score, chapter: q.chapter, userAnswer: ans, isCorrect: false }
        updated.push(u)
      } else { updated.push(q) }
    }
    this.questions = updated
  }

  build() {
    Column() {
      if (this.examState === 'setup') { this.SetupView() }
      else if (this.examState === 'exam') { this.ExamView() }
      else { this.ReviewView() }
    }
    .width('100%').height('100%').backgroundColor('#F5F0E8')
  }

  @Builder SetupView() {
    Column() {
      Row() {
        Stack() { Circle().width(36).height(36).fill('rgba(255,255,255,0.15)'); Text('←').fontSize(18).fontColor(Color.White) }
        .onClick(() => { router.back() })
        Text('生成模拟卷').fontSize(17).fontWeight(FontWeight.Bold).fontColor(Color.White).layoutWeight(1).textAlign(TextAlign.Center)
        Column().width(36)
      }
      .width('100%').padding({ left: 16, right: 16, top: 12, bottom: 16 })
      .backgroundColor('#2D5A27').borderRadius({ bottomLeft: 24, bottomRight: 24 })

      Scroll() {
        Column({ space: 14 }) {
          Column({ space: 10 }) {
            Text('🎯 选择考点').fontSize(14).fontWeight(FontWeight.Bold).fontColor('#1a1a1a').width('100%')
            Row({ space: 8 }) {
              ForEach(this.topicOptions, (opt: TopicOption, idx: number) => {
                Text(opt.label).fontSize(13)
                  .padding({ left: 12, right: 12, top: 7, bottom: 7 })
                  .backgroundColor(opt.selected ? '#E8734A' : Color.White)
                  .fontColor(opt.selected ? Color.White : '#555')
                  .borderRadius(10)
                  .border({ width: 1, color: opt.selected ? '#E8734A' : '#e0dbd2' })
                  .onClick(() => {
                    const updated: TopicOption[] = []
                    for (let i = 0; i < this.topicOptions.length; i++) {
                      if (i === idx) { updated.push({ label: opt.label, selected: !opt.selected }) }
                      else { updated.push(this.topicOptions[i]) }
                    }
                    this.topicOptions = updated
                  })
              })
            }
            .width('100%')
          }
          .width('100%').padding(16).backgroundColor(Color.White).borderRadius(16)

          Column({ space: 10 }) {
            Row() {
              Text('📊 题目数量').fontSize(14).fontWeight(FontWeight.Bold).fontColor('#1a1a1a')
              Text(this.questionCount + ' 题').fontSize(14).fontColor('#E8734A').fontWeight(FontWeight.Bold)
            }
            .width('100%').justifyContent(FlexAlign.SpaceBetween)
            Slider({ value: this.questionCount, min: 4, max: 15, step: 1 })
              .width('100%').selectedColor('#E8734A').trackThickness(4)
              .onChange(v => { this.questionCount = Math.round(v) })
          }
          .width('100%').padding(16).backgroundColor(Color.White).borderRadius(16)

          Button('🤖 立即生成模拟卷')
            .width('100%').height(52).fontSize(16).fontWeight(FontWeight.Bold)
            .fontColor(Color.White).backgroundColor('#E8734A').borderRadius(14)
            .onClick(() => { this.startExam() })

          Column().height(20)
        }
        .padding({ left: 20, right: 20, top: 16 })
      }
      .scrollBar(BarState.Off).layoutWeight(1)
    }
  }

  @Builder ExamView() {
    if (this.questions.length > 0) {
      Column() {
        Row() {
          Text((this.currentQ + 1) + '/' + this.questions.length)
            .fontSize(15).fontWeight(FontWeight.Bold).fontColor(Color.White)
          Text(this.timeDisplay)
            .fontSize(16).fontWeight(FontWeight.Bold)
            .fontColor(this.timeLeft < 300 ? '#F2C84B' : Color.White)
          Text('交卷').fontSize(14).fontColor('#F2C84B').fontWeight(FontWeight.Bold)
            .onClick(() => { this.submitExam() })
        }
        .width('100%').padding({ left: 16, right: 16, top: 12, bottom: 14 })
        .backgroundColor('#2D5A27').borderRadius({ bottomLeft: 24, bottomRight: 24 })
        .justifyContent(FlexAlign.SpaceBetween)

        Stack({ alignContent: Alignment.Start }) {
          Row().width('100%').height(4).backgroundColor('#e0dbd2')
          Row().width(((this.currentQ + 1) / this.questions.length * 100) + '%').height(4).backgroundColor('#E8734A')
        }

        Scroll() {
          Column({ space: 14 }) {
            Row({ space: 8 }) {
              Text(this.questions[this.currentQ].qtype).fontSize(11).fontColor(Color.White)
                .padding({ left: 8, right: 8, top: 3, bottom: 3 }).backgroundColor('#E8734A').borderRadius(6)
              Text(this.questions[this.currentQ].chapter).fontSize(11).fontColor('#888888')
              Text(this.questions[this.currentQ].score + '分').fontSize(12).fontColor('#E8734A').fontWeight(FontWeight.Bold)
            }
            .width('100%').justifyContent(FlexAlign.SpaceBetween)

            Text((this.currentQ + 1) + '. ' + this.questions[this.currentQ].content)
              .fontSize(15).fontColor('#1a1a1a').lineHeight(24).width('100%')

            if (this.questions[this.currentQ].options.length > 0) {
              Column({ space: 8 }) {
                ForEach(this.questions[this.currentQ].options, (opt: string) => {
                  Row({ space: 10 }) {
                    Stack() {
                      Circle().width(28).height(28)
                        .fill(this.questions[this.currentQ].userAnswer === opt[0] ? '#E8734A' : '#F5F0E8')
                      Text(opt[0]).fontSize(13)
                        .fontColor(this.questions[this.currentQ].userAnswer === opt[0] ? Color.White : '#555555')
                        .fontWeight(FontWeight.Bold)
                    }
                    Text(opt.substring(2)).fontSize(14).fontColor('#1a1a1a').lineHeight(22).layoutWeight(1)
                  }
                  .width('100%').padding(12)
                  .backgroundColor(this.questions[this.currentQ].userAnswer === opt[0] ? '#FFF0EC' : Color.White)
                  .borderRadius(12)
                  .border({ width: 1, color: this.questions[this.currentQ].userAnswer === opt[0] ? '#E8734A' : '#f0ece4' })
                  .onClick(() => { this.setAnswer(this.questions[this.currentQ].id, opt[0]) })
                })
              }
              .width('100%')
            } else {
              TextArea({ placeholder: '请输入你的答案...', text: this.questions[this.currentQ].userAnswer })
                .width('100%').height(120).fontSize(14).backgroundColor(Color.White).borderRadius(12).padding(12)
                .onChange(v => { this.setAnswer(this.questions[this.currentQ].id, v) })
            }

            Column().height(10)
          }
          .padding({ left: 20, right: 20, top: 14 })
        }
        .scrollBar(BarState.Off).layoutWeight(1)

        Row({ space: 12 }) {
          Button('上一题').layoutWeight(1).height(48).fontSize(15)
            .fontColor('#555555').backgroundColor(Color.White).borderRadius(14)
            .enabled(this.currentQ > 0)
            .onClick(() => { if (this.currentQ > 0) this.currentQ -= 1 })
          Button(this.currentQ < this.questions.length - 1 ? '下一题' : '完成答题')
            .layoutWeight(2).height(48).fontSize(15).fontWeight(FontWeight.Bold)
            .fontColor(Color.White).backgroundColor('#E8734A').borderRadius(14)
            .onClick(() => {
              if (this.currentQ < this.questions.length - 1) { this.currentQ += 1 }
              else { this.submitExam() }
            })
        }
        .width('100%').padding({ left: 20, right: 20, top: 10, bottom: 24 })
        .backgroundColor(Color.White).border({ width: { top: 1 }, color: '#f0ece4' })
      }
      .width('100%').height('100%')
    }
  }

  @Builder ReviewView() {
    Column() {
      Column({ space: 8 }) {
        Text('📊 答题结果').fontSize(17).fontWeight(FontWeight.Bold).fontColor(Color.White).textAlign(TextAlign.Center)
        Row({ space: 24 }) {
          Column({ space: 4 }) {
            Text(this.scoreGot.toString()).fontSize(36).fontWeight(FontWeight.Bold).fontColor('#F2C84B')
            Text('/ ' + this.scoreTotal + ' 分').fontSize(13).fontColor('rgba(255,255,255,0.7)')
          }
          Column({ space: 4 }) {
            Text(this.correctCount + '/' + this.questions.length)
              .fontSize(36).fontWeight(FontWeight.Bold).fontColor(Color.White)
            Text('答对题数').fontSize(13).fontColor('rgba(255,255,255,0.7)')
          }
        }
        .width('100%').justifyContent(FlexAlign.Center)
      }
      .width('100%').padding({ left: 20, right: 20, top: 16, bottom: 24 })
      .backgroundColor('#2D5A27').borderRadius({ bottomLeft: 24, bottomRight: 24 })

      List({ space: 10 }) {
        ForEach(this.questions, (q: MockQuestion, i: number) => {
          ListItem() {
            Column({ space: 8 }) {
              Row({ space: 8 }) {
                Text(q.isCorrect ? '✅' : '❌').fontSize(16)
                Text((i + 1) + '. ' + q.content)
                  .fontSize(14).fontColor('#1a1a1a').lineHeight(22).layoutWeight(1)
              }
              .width('100%').alignItems(VerticalAlign.Top)

              if (!q.isCorrect) {
                Column({ space: 4 }) {
                  Text('你的答案：' + (q.userAnswer || '未作答')).fontSize(12).fontColor('#E8734A')
                  Text('正确答案：' + q.answer).fontSize(12).fontColor('#2D5A27').fontWeight(FontWeight.Medium)
                  Text('解析：' + q.explanation).fontSize(12).fontColor('#666666').lineHeight(20)
                }
                .width('100%').padding(10).backgroundColor('#FFF0EC').borderRadius(8).alignItems(HorizontalAlign.Start)
              }
            }
            .width('100%').padding(14).backgroundColor(Color.White).borderRadius(14)
            .border({ width: 1, color: q.isCorrect ? '#EAF3DE' : '#FFD0C0' })
          }
        })
        ListItem() { Column().height(20) }
      }
      .width('100%').layoutWeight(1).padding({ left: 20, right: 20, top: 12 })

      Row({ space: 12 }) {
        Button('再练一套').layoutWeight(1).height(48).fontSize(15)
          .fontColor('#2D5A27').backgroundColor('#EAF3DE').borderRadius(14)
          .onClick(() => { this.examState = 'setup' })
        Button('返回').layoutWeight(1).height(48).fontSize(15).fontWeight(FontWeight.Bold)
          .fontColor(Color.White).backgroundColor('#E8734A').borderRadius(14)
          .onClick(() => { router.back() })
      }
      .width('100%').padding({ left: 20, right: 20, top: 10, bottom: 24 })
      .backgroundColor(Color.White).border({ width: { top: 1 }, color: '#f0ece4' })
    }
    .width('100%').height('100%')
  }
}
