//
//  CoinConfig.swift
//  SetteiSaCountApp
//

import Foundation

// コイン制の設定値
// Remote Config から受け取り、取得できない値や範囲外の値は既定値を使う。
// スロットの配当（役・枚数・確率）は、「貯める」の実装時に追加する。
struct CoinConfig: Equatable {
    // Remote Config のキー
    enum Key: String, CaseIterable {
        case rewardDailyLimit = "reward_daily_limit"
        case adFreeCost = "ad_free_cost"
        case adFreeHours = "ad_free_hours"
        case unlockCost = "unlock_cost"
        case purchaseEnabled = "purchase_enabled"
    }

    // リワード広告でコインをもらえる回数（1日あたり）
    var rewardDailyLimit: Int = 3
    // 広告オフに必要なコイン
    var adFreeCost: Int = 100
    // 広告オフの時間
    var adFreeHours: Int = 24
    // 新機種1台の解放に必要なコイン
    var unlockCost: Int = 20
    // コインを販売するか
    var purchaseEnabled: Bool = true

    static let standard = CoinConfig()

    // Remote Config に登録する既定値
    static var remoteDefaults: [String: NSObject] {
        [
            Key.rewardDailyLimit.rawValue: NSNumber(value: standard.rewardDailyLimit),
            Key.adFreeCost.rawValue: NSNumber(value: standard.adFreeCost),
            Key.adFreeHours.rawValue: NSNumber(value: standard.adFreeHours),
            Key.unlockCost.rawValue: NSNumber(value: standard.unlockCost),
            Key.purchaseEnabled.rawValue: NSNumber(value: standard.purchaseEnabled),
        ]
    }

    init() {}

    // 受け取った文字列から作る
    // 買ったコインの価値を後から下げないため、値段は既定値より高くせず、時間は既定値より短くしない。
    init(stringValue: (Key) -> String?) {
        let base = CoinConfig()

        func int(_ key: Key, in range: ClosedRange<Int>, fallback: Int) -> Int {
            guard let text = stringValue(key)?.trimmingCharacters(in: .whitespacesAndNewlines),
                  let value = Int(text),
                  range.contains(value) else { return fallback }
            return value
        }

        rewardDailyLimit = int(.rewardDailyLimit, in: 0...10, fallback: base.rewardDailyLimit)
        adFreeCost = int(.adFreeCost, in: 1...base.adFreeCost, fallback: base.adFreeCost)
        adFreeHours = int(.adFreeHours, in: base.adFreeHours...168, fallback: base.adFreeHours)
        unlockCost = int(.unlockCost, in: 1...base.unlockCost, fallback: base.unlockCost)

        switch stringValue(.purchaseEnabled)?.trimmingCharacters(in: .whitespacesAndNewlines).lowercased() {
        case "true", "1": purchaseEnabled = true
        case "false", "0": purchaseEnabled = false
        default: purchaseEnabled = base.purchaseEnabled
        }
    }
}
