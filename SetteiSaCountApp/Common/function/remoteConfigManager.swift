//
//  remoteConfigManager.swift
//  SetteiSaCountApp
//
//  Created by 横田徹 on 2026/12/05.
//

import Foundation
import FirebaseRemoteConfig

// Firebase Remote Config の取得と値の公開
// 起動時に AppDelegate から fetchAndActivate() を1回呼ぶ。
// 取得できなくても setDefaults の既定値で動く。
final class RemoteConfigManager: ObservableObject {
    static let shared = RemoteConfigManager()

    // キー
    private enum Key {
        static let ios17NoticeEnabled = "ios17_notice_enabled"
        static let ios17NoticeRevision = "ios17_notice_revision"
    }

    // iOS 17 サポート終了のお知らせを表示するか
    @Published private(set) var ios17NoticeEnabled: Bool = true
    // お知らせの版。上げると7日を待たずに再表示される
    @Published private(set) var ios17NoticeRevision: Int = 1

    // コイン制の設定値（広告オフの値段など）
    @Published private(set) var coinConfig: CoinConfig = .standard

    private let remoteConfig: RemoteConfig

    private init() {
        remoteConfig = RemoteConfig.remoteConfig()

        let settings = RemoteConfigSettings()
        #if DEBUG
        settings.minimumFetchInterval = 0
        #endif
        remoteConfig.configSettings = settings

        remoteConfig.setDefaults([
            Key.ios17NoticeEnabled: NSNumber(value: true),
            Key.ios17NoticeRevision: NSNumber(value: 1),
        ].merging(CoinConfig.remoteDefaults) { current, _ in current })
        // 前回取得して有効化済みの値（無ければ既定値）を反映
        applyValues()
    }

    // 取得して有効化し、公開値を更新する
    func fetchAndActivate() {
        remoteConfig.fetchAndActivate { [weak self] status, error in
            if let error {
                print("RemoteConfig 取得失敗: \(error.localizedDescription)")
            }
            DispatchQueue.main.async {
                self?.applyValues()
            }
        }
    }

    private func applyValues() {
        ios17NoticeEnabled = remoteConfig.configValue(forKey: Key.ios17NoticeEnabled).boolValue
        ios17NoticeRevision = remoteConfig.configValue(forKey: Key.ios17NoticeRevision).numberValue.intValue
        coinConfig = CoinConfig { key in
            remoteConfig.configValue(forKey: key.rawValue).stringValue
        }
    }
}
