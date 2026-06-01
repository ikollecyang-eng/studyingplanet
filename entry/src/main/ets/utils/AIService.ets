import http from '@ohos.net.http'

const AI_BASE_URL = 'https://open.bigmodel.cn/api/paas/v4'
const AI_API_KEY = 'YOUR_API_KEY_HERE'
const AI_MODEL = 'glm-4'

export interface AIMessage {
  role: string
  content: string
}

interface ChatResponse {
  choices: ChatChoice[]
}

interface ChatChoice {
  message: ChatMessage2
}

interface ChatMessage2 {
  content: string
}

export class AIService {
  static async chat(messages: AIMessage[], systemPrompt: string): Promise<string> {
    const allMessages: AIMessage[] = []
    if (systemPrompt.length > 0) {
      const sys: AIMessage = { role: 'system', content: systemPrompt }
      allMessages.push(sys)
    }
    for (let i = 0; i < messages.length; i++) {
      allMessages.push(messages[i])
    }
    const client = http.createHttp()
    try {
      const body = JSON.stringify({
        model: AI_MODEL,
        messages: allMessages,
        max_tokens: 2048
      })
      const res = await client.request(AI_BASE_URL + '/chat/completions', {
        method: http.RequestMethod.POST,
        header: { 'Authorization': 'Bearer ' + AI_API_KEY, 'Content-Type': 'application/json' },
        extraData: body,
        connectTimeout: 15000,
        readTimeout: 30000,
      })
      if (res.responseCode === 200) {
        const raw = res.result as string
        const data = JSON.parse(raw) as ChatResponse
        if (data.choices && data.choices.length > 0) {
          return data.choices[0].message.content
        }
      }
      return ''
    } catch (e) {
      return ''
    } finally {
      client.destroy()
    }
  }

  static async chatWithAgent(history: AIMessage[], userInput: string): Promise<string> {
    const messages: AIMessage[] = []
    for (let i = 0; i < history.length; i++) {
      messages.push(history[i])
    }
    const userMsg: AIMessage = { role: 'user', content: userInput }
    messages.push(userMsg)
    return AIService.chat(messages, '你是考点星球App的AI学习搭子，帮助大学生备考期末考试。语言简洁友好，给出明确的复习建议。')
  }

  // 模拟回复（API未接入时使用）
  static mockReply(input: string): string {
    if (input.includes('计划') || input.includes('复习')) {
      return '📅 **7天复习计划建议**\n\n**第1-2天**：事务管理（出现率87%）\n**第3天**：SQL高级查询\n**第4天**：范式理论\n**第5天**：综合真题训练\n**第6天**：查漏补缺\n**第7天**：考点速览\n\n要生成详细打卡计划吗？'
    }
    if (input.includes('预测') || input.includes('考什么')) {
      return '🎯 **考点预测**\n\n| 考点 | 概率 |\n|------|------|\n| 事务管理 | ★★★★★ |\n| SQL查询 | ★★★★★ |\n| 范式理论 | ★★★★☆ |\n\n重点：事务ACID证明题近3年必考！'
    }
    return '好的！关于「' + input.substring(0, 15) + '」这个问题，建议你重点复习相关章节，结合历年真题练习效果最好。需要我帮你出几道练习题吗？'
  }
}
