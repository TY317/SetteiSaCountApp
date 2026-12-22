//
//  blueReflectionClass.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import Foundation
import SwiftUI
import Combine

class BlueReflection: ObservableObject {
    // -------
    // 通常時
    // -------
    // フリスペ!メッセージ
    // 確定系（紫：設定2・3・4以上、金：設定5以上）
    let ratioMessageOver2: [Double] = [0,0.1,0.1,0.1,0.1,0.1]
    let ratioMessageOver3: [Double] = [0,0,0.1,0.1,0.1,0.1]
    let ratioMessageOver4: [Double] = [0,0,0,0.1,0.1,0.1]
    let ratioMessageOver5: [Double] = [0,0,0,0,0.1,0.1]
    @AppStorage("blueReflectionMessageCount1") var messageCount1: Int = 0
    @AppStorage("blueReflectionMessageCount2") var messageCount2: Int = 0
    @AppStorage("blueReflectionMessageCount3") var messageCount3: Int = 0
    @AppStorage("blueReflectionMessageCount4") var messageCount4: Int = 0
    @AppStorage("blueReflectionMessageCount5") var messageCount5: Int = 0
    @AppStorage("blueReflectionMessageCount6") var messageCount6: Int = 0
    @AppStorage("blueReflectionMessageCount7") var messageCount7: Int = 0
    @AppStorage("blueReflectionMessageCountSum") var messageCountSum: Int = 0

    func messageSumFunc() {
        messageCountSum = countSum(
            messageCount1,
            messageCount2,
            messageCount3,
            messageCount4,
            messageCount5,
            messageCount6,
            messageCount7,
        )
    }

    // スイカからの変身チャレンジ当選率（通常滞在時のみ）
    // CountSum＝スイカ成立回数、CountHit＝変身チャレンジ当選回数
    let ratioSuikaHenshin: [Double] = [0.8,1.2,1.2,1.6,1.6,2.0]
    @AppStorage("blueReflectionSuikaHenshinCountHit") var suikaHenshinCountHit: Int = 0
    @AppStorage("blueReflectionSuikaHenshinCountSum") var suikaHenshinCountSum: Int = 0

    // 引き戻し区間のココロトープ移行率
    // CountSum＝成立回数、CountHit＝ココロトープ移行回数
    let ratioKokoroReplay: [Double] = [1.0,1.3,1.6,2.4,2.9,3.3]
    let ratioKokoroSuika: [Double] = [7.3,8.0,9.0,11.6,13.5,13.8]
    @AppStorage("blueReflectionKokoroReplayCountHit") var kokoroReplayCountHit: Int = 0
    @AppStorage("blueReflectionKokoroReplayCountSum") var kokoroReplayCountSum: Int = 0
    @AppStorage("blueReflectionKokoroSuikaCountHit") var kokoroSuikaCountHit: Int = 0
    @AppStorage("blueReflectionKokoroSuikaCountSum") var kokoroSuikaCountSum: Int = 0

    // AT引き戻し
    let ratioHikimodoshi: [Double] = [11.3,12.9,15.9,20.1,21.4,22.8]
    @AppStorage("blueReflectionHikimodoshiCountMiss") var hikimodoshiCountMiss: Int = 0
    @AppStorage("blueReflectionHikimodoshiCountHit") var hikimodoshiCountHit: Int = 0
    @AppStorage("blueReflectionHikimodoshiCountSum") var hikimodoshiCountSum: Int = 0

    func hikimodoshiSumFunc() {
        hikimodoshiCountSum = hikimodoshiCountHit + hikimodoshiCountMiss
    }

    // AT駆け抜け時の天国当選率（書き換え当選率。95Ciのみで設定期待値には入れない）
    let ratioKakenukeTengoku: [Double] = [19.8,22.6,30.8,34.1,47.6,48.5]
    @AppStorage("blueReflectionKakenukeCountMiss") var kakenukeCountMiss: Int = 0
    @AppStorage("blueReflectionKakenukeCountHit") var kakenukeCountHit: Int = 0
    @AppStorage("blueReflectionKakenukeCountSum") var kakenukeCountSum: Int = 0

    func kakenukeSumFunc() {
        kakenukeCountSum = kakenukeCountHit + kakenukeCountMiss
    }

    func resetNormal() {
        messageCount1 = 0
        messageCount2 = 0
        messageCount3 = 0
        messageCount4 = 0
        messageCount5 = 0
        messageCount6 = 0
        messageCount7 = 0
        messageCountSum = 0
        suikaHenshinCountHit = 0
        suikaHenshinCountSum = 0
        kokoroReplayCountHit = 0
        kokoroReplayCountSum = 0
        kokoroSuikaCountHit = 0
        kokoroSuikaCountSum = 0
        hikimodoshiCountMiss = 0
        hikimodoshiCountHit = 0
        hikimodoshiCountSum = 0
        kakenukeCountMiss = 0
        kakenukeCountHit = 0
        kakenukeCountSum = 0
        minusCheck = false
    }

    // --------
    // 初当り
    // --------
    // CZは全設定共通（参考表示のみ）
    let ratioFirstHitCz: [Double] = [177.1,177.1,177.1,177.1,177.1,177.1]
    let ratioFirstHitAt: [Double] = [363.8,353.6,335.3,311.0,298.6,280.3]
    // CZ＋AT合算（参考表示のみ）
    let ratioFirstHitSum: [Double] = [162.6,161.0,158.1,154.8,152.0,150.1]
    // リプレイ直撃（参考表示のみ）
    let ratioReplayDirect: [Double] = [29393.1,22363.2,17024.0,13778.6,9315.3,8003.8]
    // 選択肢
    let categoryList: [String] = ["CZ", "AT"]
    let czTriggerList: [String] = ["規定G数", "変身チャレンジ", "リールロック", "天井", "その他"]
    let atTriggerList: [String] = ["CZ", "変身チャレンジ", "リプレイ直撃", "リールロック", "引き戻し", "その他"]
    // 選択結果
    @AppStorage("blueReflectionSelectedCategory") var selectedCategory: String = "CZ"
    @AppStorage("blueReflectionInputGame") var inputGame: Int = 0
    @AppStorage("blueReflectionSelectedCzTrigger") var selectedCzTrigger: String = "規定G数"
    @AppStorage("blueReflectionSelectedAtTrigger") var selectedAtTrigger: String = "CZ"

    // 履歴
    let gameArrayKey: String = "blueReflectionHistoryGameArrayKey"
    @AppStorage("blueReflectionHistoryGameArrayKey") var gameArrayData: Data?
    let categoryArrayKey: String = "blueReflectionHistoryCategoryArrayKey"
    @AppStorage("blueReflectionHistoryCategoryArrayKey") var categoryArrayData: Data?
    let triggerArrayKey: String = "blueReflectionHistoryTriggerArrayKey"
    @AppStorage("blueReflectionHistoryTriggerArrayKey") var triggerArrayData: Data?

    // 履歴からの自動算出結果
    @AppStorage("blueReflectionPlayGameSum") var playGameSum: Int = 0
    @AppStorage("blueReflectionFirstHitCountAt") var firstHitCountAt: Int = 0

    // 入力方式（履歴入力／カウント入力）
    let firstHitInputModeList: [String] = ["履歴入力", "カウント入力"]
    @AppStorage("blueReflectionFirstHitInputMode") var firstHitInputMode: String = "履歴入力"
    // カウント入力用
    @AppStorage("blueReflectionManualNormalGame") var manualNormalGame: Int = 0
    @AppStorage("blueReflectionManualFirstHitCountAt") var manualFirstHitCountAt: Int = 0
    // 確率算出・95Ci・設定期待値に使う値（選択中の入力方式の値を返す）
    var isHistoryInputMode: Bool {
        firstHitInputMode == firstHitInputModeList[0]
    }
    var activeNormalGame: Int {
        get { isHistoryInputMode ? playGameSum : manualNormalGame }
        set { }
    }
    var activeFirstHitCountAt: Int {
        get { isHistoryInputMode ? firstHitCountAt : manualFirstHitCountAt }
        set { }
    }

    func addHistory() {
        arrayIntAddData(arrayData: gameArrayData, addData: inputGame, key: gameArrayKey)
        arrayStringAddData(arrayData: categoryArrayData, addData: selectedCategory, key: categoryArrayKey)
        let trigger = selectedCategory == categoryList[0] ? selectedCzTrigger : selectedAtTrigger
        arrayStringAddData(arrayData: triggerArrayData, addData: trigger, key: triggerArrayKey)
        addRemoveCommon()
    }
    func removeLastHistory() {
        arrayIntRemoveLast(arrayData: gameArrayData, key: gameArrayKey)
        arrayStringRemoveLast(arrayData: categoryArrayData, key: categoryArrayKey)
        arrayStringRemoveLast(arrayData: triggerArrayData, key: triggerArrayKey)
        addRemoveCommon()
    }
    func addRemoveCommon() {
        // 通常ゲーム数：CZ・ATとも登録したゲーム数をすべて足す（CZからのATは0G登録）
        playGameSum = arrayIntAllDataSum(arrayData: gameArrayData)
        firstHitCountAt = arrayStringDataCount(arrayData: categoryArrayData, countString: categoryList[1])
    }

    func resetFirstHit() {
        arrayIntRemoveAll(arrayData: gameArrayData, key: gameArrayKey)
        arrayStringRemoveAll(arrayData: categoryArrayData, key: categoryArrayKey)
        arrayStringRemoveAll(arrayData: triggerArrayData, key: triggerArrayKey)
        addRemoveCommon()
        inputGame = 0
        manualNormalGame = 0
        manualFirstHitCountAt = 0
        minusCheck = false
    }

    // --------
    // AT終了画面
    // --------
    let ratioScreenOver2: [Double] = [0,0.1,0.1,0.1,0.1,0.1]
    let ratioScreenOver3: [Double] = [0,0,0.1,0.1,0.1,0.1]
    let ratioScreenOver4: [Double] = [0,0,0,0.1,0.1,0.1]
    let ratioScreenOver5: [Double] = [0,0,0,0,0.1,0.1]
    let ratioScreenOver6: [Double] = [0,0,0,0,0,0.1]
    @AppStorage("blueReflectionScreenCount1") var screenCount1: Int = 0
    @AppStorage("blueReflectionScreenCount2") var screenCount2: Int = 0
    @AppStorage("blueReflectionScreenCount3") var screenCount3: Int = 0
    @AppStorage("blueReflectionScreenCount4") var screenCount4: Int = 0
    @AppStorage("blueReflectionScreenCount5") var screenCount5: Int = 0
    @AppStorage("blueReflectionScreenCount6") var screenCount6: Int = 0
    @AppStorage("blueReflectionScreenCount7") var screenCount7: Int = 0
    @AppStorage("blueReflectionScreenCount8") var screenCount8: Int = 0
    @AppStorage("blueReflectionScreenCountSum") var screenCountSum: Int = 0

    func screenSumFunc() {
        screenCountSum = countSum(
            screenCount1,
            screenCount2,
            screenCount3,
            screenCount4,
            screenCount5,
            screenCount6,
            screenCount7,
            screenCount8,
        )
    }

    func resetScreen() {
        screenCount1 = 0
        screenCount2 = 0
        screenCount3 = 0
        screenCount4 = 0
        screenCount5 = 0
        screenCount6 = 0
        screenCount7 = 0
        screenCount8 = 0
        screenCountSum = 0
        minusCheck = false
    }

    // -----------
    // 共通
    // -----------
    let machineName: String = "ブルーリフレクション帝"
    @AppStorage("blueReflectionMinusCheck") var minusCheck: Bool = false
    @AppStorage("blueReflectionSelectedMemory") var selectedMemory = "メモリー1"

    func resetAll() {
        resetNormal()
        resetFirstHit()
        resetScreen()
    }
}


class BlueReflectionMemory1: ObservableObject {
    @AppStorage("blueReflectionMessageCount1Memory1") var messageCount1: Int = 0
    @AppStorage("blueReflectionMessageCount2Memory1") var messageCount2: Int = 0
    @AppStorage("blueReflectionMessageCount3Memory1") var messageCount3: Int = 0
    @AppStorage("blueReflectionMessageCount4Memory1") var messageCount4: Int = 0
    @AppStorage("blueReflectionMessageCount5Memory1") var messageCount5: Int = 0
    @AppStorage("blueReflectionMessageCount6Memory1") var messageCount6: Int = 0
    @AppStorage("blueReflectionMessageCount7Memory1") var messageCount7: Int = 0
    @AppStorage("blueReflectionMessageCountSumMemory1") var messageCountSum: Int = 0
    @AppStorage("blueReflectionSuikaHenshinCountHitMemory1") var suikaHenshinCountHit: Int = 0
    @AppStorage("blueReflectionSuikaHenshinCountSumMemory1") var suikaHenshinCountSum: Int = 0
    @AppStorage("blueReflectionKokoroReplayCountHitMemory1") var kokoroReplayCountHit: Int = 0
    @AppStorage("blueReflectionKokoroReplayCountSumMemory1") var kokoroReplayCountSum: Int = 0
    @AppStorage("blueReflectionKokoroSuikaCountHitMemory1") var kokoroSuikaCountHit: Int = 0
    @AppStorage("blueReflectionKokoroSuikaCountSumMemory1") var kokoroSuikaCountSum: Int = 0
    @AppStorage("blueReflectionHikimodoshiCountMissMemory1") var hikimodoshiCountMiss: Int = 0
    @AppStorage("blueReflectionHikimodoshiCountHitMemory1") var hikimodoshiCountHit: Int = 0
    @AppStorage("blueReflectionHikimodoshiCountSumMemory1") var hikimodoshiCountSum: Int = 0
    @AppStorage("blueReflectionKakenukeCountMissMemory1") var kakenukeCountMiss: Int = 0
    @AppStorage("blueReflectionKakenukeCountHitMemory1") var kakenukeCountHit: Int = 0
    @AppStorage("blueReflectionKakenukeCountSumMemory1") var kakenukeCountSum: Int = 0
    @AppStorage("blueReflectionHistoryGameArrayKeyMemory1") var gameArrayData: Data?
    @AppStorage("blueReflectionHistoryCategoryArrayKeyMemory1") var categoryArrayData: Data?
    @AppStorage("blueReflectionHistoryTriggerArrayKeyMemory1") var triggerArrayData: Data?
    @AppStorage("blueReflectionPlayGameSumMemory1") var playGameSum: Int = 0
    @AppStorage("blueReflectionFirstHitCountAtMemory1") var firstHitCountAt: Int = 0
    @AppStorage("blueReflectionFirstHitInputModeMemory1") var firstHitInputMode: String = "履歴入力"
    @AppStorage("blueReflectionManualNormalGameMemory1") var manualNormalGame: Int = 0
    @AppStorage("blueReflectionManualFirstHitCountAtMemory1") var manualFirstHitCountAt: Int = 0
    @AppStorage("blueReflectionScreenCount1Memory1") var screenCount1: Int = 0
    @AppStorage("blueReflectionScreenCount2Memory1") var screenCount2: Int = 0
    @AppStorage("blueReflectionScreenCount3Memory1") var screenCount3: Int = 0
    @AppStorage("blueReflectionScreenCount4Memory1") var screenCount4: Int = 0
    @AppStorage("blueReflectionScreenCount5Memory1") var screenCount5: Int = 0
    @AppStorage("blueReflectionScreenCount6Memory1") var screenCount6: Int = 0
    @AppStorage("blueReflectionScreenCount7Memory1") var screenCount7: Int = 0
    @AppStorage("blueReflectionScreenCount8Memory1") var screenCount8: Int = 0
    @AppStorage("blueReflectionScreenCountSumMemory1") var screenCountSum: Int = 0
    @AppStorage("blueReflectionMemoMemory1") var memo = ""
    @AppStorage("blueReflectionDateMemory1") var dateDouble = 0.0
}


class BlueReflectionMemory2: ObservableObject {
    @AppStorage("blueReflectionMessageCount1Memory2") var messageCount1: Int = 0
    @AppStorage("blueReflectionMessageCount2Memory2") var messageCount2: Int = 0
    @AppStorage("blueReflectionMessageCount3Memory2") var messageCount3: Int = 0
    @AppStorage("blueReflectionMessageCount4Memory2") var messageCount4: Int = 0
    @AppStorage("blueReflectionMessageCount5Memory2") var messageCount5: Int = 0
    @AppStorage("blueReflectionMessageCount6Memory2") var messageCount6: Int = 0
    @AppStorage("blueReflectionMessageCount7Memory2") var messageCount7: Int = 0
    @AppStorage("blueReflectionMessageCountSumMemory2") var messageCountSum: Int = 0
    @AppStorage("blueReflectionSuikaHenshinCountHitMemory2") var suikaHenshinCountHit: Int = 0
    @AppStorage("blueReflectionSuikaHenshinCountSumMemory2") var suikaHenshinCountSum: Int = 0
    @AppStorage("blueReflectionKokoroReplayCountHitMemory2") var kokoroReplayCountHit: Int = 0
    @AppStorage("blueReflectionKokoroReplayCountSumMemory2") var kokoroReplayCountSum: Int = 0
    @AppStorage("blueReflectionKokoroSuikaCountHitMemory2") var kokoroSuikaCountHit: Int = 0
    @AppStorage("blueReflectionKokoroSuikaCountSumMemory2") var kokoroSuikaCountSum: Int = 0
    @AppStorage("blueReflectionHikimodoshiCountMissMemory2") var hikimodoshiCountMiss: Int = 0
    @AppStorage("blueReflectionHikimodoshiCountHitMemory2") var hikimodoshiCountHit: Int = 0
    @AppStorage("blueReflectionHikimodoshiCountSumMemory2") var hikimodoshiCountSum: Int = 0
    @AppStorage("blueReflectionKakenukeCountMissMemory2") var kakenukeCountMiss: Int = 0
    @AppStorage("blueReflectionKakenukeCountHitMemory2") var kakenukeCountHit: Int = 0
    @AppStorage("blueReflectionKakenukeCountSumMemory2") var kakenukeCountSum: Int = 0
    @AppStorage("blueReflectionHistoryGameArrayKeyMemory2") var gameArrayData: Data?
    @AppStorage("blueReflectionHistoryCategoryArrayKeyMemory2") var categoryArrayData: Data?
    @AppStorage("blueReflectionHistoryTriggerArrayKeyMemory2") var triggerArrayData: Data?
    @AppStorage("blueReflectionPlayGameSumMemory2") var playGameSum: Int = 0
    @AppStorage("blueReflectionFirstHitCountAtMemory2") var firstHitCountAt: Int = 0
    @AppStorage("blueReflectionFirstHitInputModeMemory2") var firstHitInputMode: String = "履歴入力"
    @AppStorage("blueReflectionManualNormalGameMemory2") var manualNormalGame: Int = 0
    @AppStorage("blueReflectionManualFirstHitCountAtMemory2") var manualFirstHitCountAt: Int = 0
    @AppStorage("blueReflectionScreenCount1Memory2") var screenCount1: Int = 0
    @AppStorage("blueReflectionScreenCount2Memory2") var screenCount2: Int = 0
    @AppStorage("blueReflectionScreenCount3Memory2") var screenCount3: Int = 0
    @AppStorage("blueReflectionScreenCount4Memory2") var screenCount4: Int = 0
    @AppStorage("blueReflectionScreenCount5Memory2") var screenCount5: Int = 0
    @AppStorage("blueReflectionScreenCount6Memory2") var screenCount6: Int = 0
    @AppStorage("blueReflectionScreenCount7Memory2") var screenCount7: Int = 0
    @AppStorage("blueReflectionScreenCount8Memory2") var screenCount8: Int = 0
    @AppStorage("blueReflectionScreenCountSumMemory2") var screenCountSum: Int = 0
    @AppStorage("blueReflectionMemoMemory2") var memo = ""
    @AppStorage("blueReflectionDateMemory2") var dateDouble = 0.0
}


class BlueReflectionMemory3: ObservableObject {
    @AppStorage("blueReflectionMessageCount1Memory3") var messageCount1: Int = 0
    @AppStorage("blueReflectionMessageCount2Memory3") var messageCount2: Int = 0
    @AppStorage("blueReflectionMessageCount3Memory3") var messageCount3: Int = 0
    @AppStorage("blueReflectionMessageCount4Memory3") var messageCount4: Int = 0
    @AppStorage("blueReflectionMessageCount5Memory3") var messageCount5: Int = 0
    @AppStorage("blueReflectionMessageCount6Memory3") var messageCount6: Int = 0
    @AppStorage("blueReflectionMessageCount7Memory3") var messageCount7: Int = 0
    @AppStorage("blueReflectionMessageCountSumMemory3") var messageCountSum: Int = 0
    @AppStorage("blueReflectionSuikaHenshinCountHitMemory3") var suikaHenshinCountHit: Int = 0
    @AppStorage("blueReflectionSuikaHenshinCountSumMemory3") var suikaHenshinCountSum: Int = 0
    @AppStorage("blueReflectionKokoroReplayCountHitMemory3") var kokoroReplayCountHit: Int = 0
    @AppStorage("blueReflectionKokoroReplayCountSumMemory3") var kokoroReplayCountSum: Int = 0
    @AppStorage("blueReflectionKokoroSuikaCountHitMemory3") var kokoroSuikaCountHit: Int = 0
    @AppStorage("blueReflectionKokoroSuikaCountSumMemory3") var kokoroSuikaCountSum: Int = 0
    @AppStorage("blueReflectionHikimodoshiCountMissMemory3") var hikimodoshiCountMiss: Int = 0
    @AppStorage("blueReflectionHikimodoshiCountHitMemory3") var hikimodoshiCountHit: Int = 0
    @AppStorage("blueReflectionHikimodoshiCountSumMemory3") var hikimodoshiCountSum: Int = 0
    @AppStorage("blueReflectionKakenukeCountMissMemory3") var kakenukeCountMiss: Int = 0
    @AppStorage("blueReflectionKakenukeCountHitMemory3") var kakenukeCountHit: Int = 0
    @AppStorage("blueReflectionKakenukeCountSumMemory3") var kakenukeCountSum: Int = 0
    @AppStorage("blueReflectionHistoryGameArrayKeyMemory3") var gameArrayData: Data?
    @AppStorage("blueReflectionHistoryCategoryArrayKeyMemory3") var categoryArrayData: Data?
    @AppStorage("blueReflectionHistoryTriggerArrayKeyMemory3") var triggerArrayData: Data?
    @AppStorage("blueReflectionPlayGameSumMemory3") var playGameSum: Int = 0
    @AppStorage("blueReflectionFirstHitCountAtMemory3") var firstHitCountAt: Int = 0
    @AppStorage("blueReflectionFirstHitInputModeMemory3") var firstHitInputMode: String = "履歴入力"
    @AppStorage("blueReflectionManualNormalGameMemory3") var manualNormalGame: Int = 0
    @AppStorage("blueReflectionManualFirstHitCountAtMemory3") var manualFirstHitCountAt: Int = 0
    @AppStorage("blueReflectionScreenCount1Memory3") var screenCount1: Int = 0
    @AppStorage("blueReflectionScreenCount2Memory3") var screenCount2: Int = 0
    @AppStorage("blueReflectionScreenCount3Memory3") var screenCount3: Int = 0
    @AppStorage("blueReflectionScreenCount4Memory3") var screenCount4: Int = 0
    @AppStorage("blueReflectionScreenCount5Memory3") var screenCount5: Int = 0
    @AppStorage("blueReflectionScreenCount6Memory3") var screenCount6: Int = 0
    @AppStorage("blueReflectionScreenCount7Memory3") var screenCount7: Int = 0
    @AppStorage("blueReflectionScreenCount8Memory3") var screenCount8: Int = 0
    @AppStorage("blueReflectionScreenCountSumMemory3") var screenCountSum: Int = 0
    @AppStorage("blueReflectionMemoMemory3") var memo = ""
    @AppStorage("blueReflectionDateMemory3") var dateDouble = 0.0
}
