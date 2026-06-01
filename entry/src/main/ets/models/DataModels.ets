// 考点星球 - 数据模型定义
// models/DataModels.ets

// ========== 用户模型 ==========
export interface UserModel {
  uid: string
  nickname: string
  avatar: string
  university: string
  major: string
  grade: string        // 如 '2022级'
  coins: number
  uploadCount: number
  likeCount: number
  isMember: boolean
  memberExpireDate: string
}

// ========== 真题卡片模型 ==========
export interface ExamPaperModel {
  id: string
  courseName: string
  courseCode: string
  year: number
  semester: string     // '期末' | '期中' | '补考'
  university: string
  college: string
  major: string
  uploaderUid: string
  uploaderName: string
  rating: number
  viewCount: number
  downloadCount: number
  likeCount: number
  tags: string[]       // ['含答案', '完整版', 'AI解析']
  filePath: string
  coverEmoji: string
  coverBgColor: string
  uploadTime: string
  hasAIAnalysis: boolean
}

// ========== 考点分析模型 ==========
export interface TopicAnalysisModel {
  paperId: string
  topics: TopicDistribution[]
  freqQuestions: FreqQuestion[]
  totalQuestions: number
  analysisTime: string
}

export interface TopicDistribution {
  name: string
  percent: number
  color: string
  questionCount: number
}

export interface FreqQuestion {
  title: string
  type: string         // '大题' | '计算' | '简答' | '综合'
  count: number        // 历年出现次数
  years: number[]      // 出现年份
}

// ========== AI预测模型 ==========
export interface PredictModel {
  courseId: string
  courseName: string
  university: string
  major: string
  predictions: PredictItem[]
  basedOnPapers: number   // 基于多少份真题
  generatedAt: string
  examDate?: string
}

export interface PredictItem {
  topic: string
  probability: number    // 0-100
  stars: number          // 1-5
  historyRate: number    // 历年出现率
  suggestTime: number    // 建议复习分钟数
  priority: number       // 复习优先级
}

// ========== 复习计划模型 ==========
export interface StudyPlanModel {
  planId: string
  uid: string
  courseId: string
  courseName: string
  examDate: string
  totalDays: number
  createdAt: string
  days: StudyDayModel[]
}

export interface StudyDayModel {
  day: number
  date: string
  title: string
  totalMinutes: number
  tasks: StudyTaskModel[]
}

export interface StudyTaskModel {
  taskId: string
  content: string
  type: '知识点' | '刷题' | '真题' | 'AI练习' | '复习' | '提醒'
  duration: number
  done: boolean
  doneTime?: string
}

// ========== 学习币交易记录 ==========
export interface CoinTransaction {
  txId: string
  uid: string
  amount: number         // 正数=收入 负数=消耗
  reason: string         // '上传真题' | '上传笔记' | '获赞' | '兑换AI预测' 等
  relatedId?: string     // 关联资源ID
  time: string
}

// ========== 学校/课程模型 ==========
export interface UniversityModel {
  id: string
  name: string
  emoji: string
  paperCount: number
  city: string
}

export interface CourseModel {
  id: string
  name: string
  code: string
  major: string
  emoji: string
  paperCount: number
  latestYear: number
}

// ========== 评论模型 ==========
export interface CommentModel {
  commentId: string
  paperId: string
  uid: string
  nickname: string
  avatar: string
  content: string
  likes: number
  createdAt: string
  isLiked: boolean
}
