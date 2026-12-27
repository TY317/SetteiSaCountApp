//
//  CoinConfigTests.swift
//  SetteiSaCountAppTests
//

import XCTest
@testable import SetteiSaCountApp

final class CoinConfigTests: XCTestCase {

    private func config(_ values: [CoinConfig.Key: String]) -> CoinConfig {
        CoinConfig { values[$0] }
    }

    // 何も取得できないときは既定値
    func testEmptyUsesDefaults() {
        XCTAssertEqual(config([:]), .standard)
        XCTAssertEqual(CoinConfig.standard.adFreeCost, 100)
        XCTAssertEqual(CoinConfig.standard.unlockCost, 20)
        XCTAssertEqual(CoinConfig.standard.adFreeHours, 24)
        XCTAssertEqual(CoinConfig.standard.rewardDailyLimit, 3)
    }

    // 正しい値はそのまま使う
    func testValidValues() {
        let c = config([
            .rewardDailyLimit: "5", .adFreeCost: "80", .adFreeHours: "48",
            .unlockCost: "10", .purchaseEnabled: "false",
        ])
        XCTAssertEqual(c.rewardDailyLimit, 5)
        XCTAssertEqual(c.adFreeCost, 80)
        XCTAssertEqual(c.adFreeHours, 48)
        XCTAssertEqual(c.unlockCost, 10)
        XCTAssertFalse(c.purchaseEnabled)
    }

    // 値上げ・時間の短縮・0枚・文字の間違いは受け付けない
    func testInvalidValuesFallBack() {
        XCTAssertEqual(config([
            .rewardDailyLimit: "-1", .adFreeCost: "120", .adFreeHours: "12",
            .unlockCost: "0", .purchaseEnabled: "abc",
        ]), .standard)
        XCTAssertEqual(config([.adFreeCost: "", .unlockCost: "二十"]), .standard)
    }

    // Remote Config に登録する既定値と、アプリの既定値が一致する
    func testRemoteDefaultsMatchStandard() {
        XCTAssertEqual(CoinConfig.remoteDefaults.count, CoinConfig.Key.allCases.count)
        let c = CoinConfig { (CoinConfig.remoteDefaults[$0.rawValue] as? NSNumber)?.stringValue }
        XCTAssertEqual(c, .standard)
    }

    // 完了済みの消耗型の購入を履歴に含める設定が、アプリに入っている
    func testConsumableHistoryIsEnabled() {
        XCTAssertEqual(
            Bundle.main.object(forInfoDictionaryKey: "SKIncludeConsumableInAppPurchaseHistory") as? Bool,
            true
        )
    }
}
