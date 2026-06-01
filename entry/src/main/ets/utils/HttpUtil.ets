import http from '@ohos.net.http'

const BASE_URL = 'https://api.kaodianxingqiu.com/v1'

export class HttpUtil {
  private static token: string = ''

  static setToken(token: string): void {
    HttpUtil.token = token
  }

  static async get(path: string): Promise<string> {
    const client = http.createHttp()
    try {
      const res = await client.request(BASE_URL + path, {
        method: http.RequestMethod.GET,
        header: { 'Authorization': 'Bearer ' + HttpUtil.token, 'Content-Type': 'application/json' }
      })
      return res.responseCode === 200 ? (res.result as string) : ''
    } catch (e) {
      return ''
    } finally {
      client.destroy()
    }
  }

  static async post(path: string, body: string): Promise<string> {
    const client = http.createHttp()
    try {
      const res = await client.request(BASE_URL + path, {
        method: http.RequestMethod.POST,
        header: { 'Authorization': 'Bearer ' + HttpUtil.token, 'Content-Type': 'application/json' },
        extraData: body
      })
      return (res.responseCode === 200 || res.responseCode === 201) ? (res.result as string) : ''
    } catch (e) {
      return ''
    } finally {
      client.destroy()
    }
  }
}

export class StorageUtil {
  private static data: Map<string, string> = new Map()

  static save(key: string, value: string): void {
    StorageUtil.data.set(key, value)
  }

  static load(key: string, defaultVal: string = ''): string {
    return StorageUtil.data.get(key) ?? defaultVal
  }

  static remove(key: string): void {
    StorageUtil.data.delete(key)
  }

  static saveToken(token: string): void {
    StorageUtil.save('user_token', token)
    HttpUtil.setToken(token)
  }

  static getToken(): string {
    return StorageUtil.load('user_token', '')
  }

  static saveCoins(coins: number): void {
    StorageUtil.save('user_coins', coins.toString())
  }

  static getCoins(): number {
    return parseInt(StorageUtil.load('user_coins', '0'))
  }
}
