//
//  banchoBandukeClass.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import Foundation
import SwiftUI
import Combine

class BanchoBanduke: ObservableObject {
    // -------
    // 通常時
    // -------

    // 番長カード（キャラのカード）
    let ratioCardOver4: [Double] = [0,0,0,0.1,0.1,0.1,]   // トドロキング（cardCount5）
    let ratioCardOver5: [Double] = [0,0,0,0,0.1,0.1,]   // チアリーダー（cardCount6）
    let ratioCardOver6: [Double] = [0,0,0,0,0,0.1,]   // 鋼鉄（cardCount7）
    @AppStorage("banchoBandukeCardCount1") var cardCount1: Int = 0
    @AppStorage("banchoBandukeCardCount2") var cardCount2: Int = 0
    @AppStorage("banchoBandukeCardCount3") var cardCount3: Int = 0
    @AppStorage("banchoBandukeCardCount4") var cardCount4: Int = 0
    @AppStorage("banchoBandukeCardCount5") var cardCount5: Int = 0
    @AppStorage("banchoBandukeCardCount6") var cardCount6: Int = 0
    @AppStorage("banchoBandukeCardCount7") var cardCount7: Int = 0
    @AppStorage("banchoBandukeCardCountSum") var cardCountSum: Int = 0

    func cardSumFunc() {
        cardCountSum = countSum(
            cardCount1,
            cardCount2,
            cardCount3,
            cardCount4,
            cardCount5,
            cardCount6,
            cardCount7,
        )
    }

    func resetCard() {
        cardCount1 = 0
        cardCount2 = 0
        cardCount3 = 0
        cardCount4 = 0
        cardCount5 = 0
        cardCount6 = 0
        cardCount7 = 0
        cardCountSum = 0
        minusCheck = false
    }

    // 番番ゾーン終了時のボイス
    let ratioVoiceOver2: [Double] = [0,0.1,0.1,0.1,0.1,0.1,]   // コパンダ（voiceCount9）
    let ratioVoiceOver4: [Double] = [0,0,0,0.1,0.1,0.1,]   // 操（voiceCount11）
    let ratioVoiceOver6: [Double] = [0,0,0,0,0,0.1,]   // 鋼鉄（voiceCount12）
    @AppStorage("banchoBandukeVoiceCount1") var voiceCount1: Int = 0
    @AppStorage("banchoBandukeVoiceCount2") var voiceCount2: Int = 0
    @AppStorage("banchoBandukeVoiceCount3") var voiceCount3: Int = 0
    @AppStorage("banchoBandukeVoiceCount4") var voiceCount4: Int = 0
    @AppStorage("banchoBandukeVoiceCount5") var voiceCount5: Int = 0
    @AppStorage("banchoBandukeVoiceCount6") var voiceCount6: Int = 0
    @AppStorage("banchoBandukeVoiceCount7") var voiceCount7: Int = 0
    @AppStorage("banchoBandukeVoiceCount8") var voiceCount8: Int = 0
    @AppStorage("banchoBandukeVoiceCount9") var voiceCount9: Int = 0
    @AppStorage("banchoBandukeVoiceCount10") var voiceCount10: Int = 0
    @AppStorage("banchoBandukeVoiceCount11") var voiceCount11: Int = 0
    @AppStorage("banchoBandukeVoiceCount12") var voiceCount12: Int = 0
    @AppStorage("banchoBandukeVoiceCountSum") var voiceCountSum: Int = 0

    func voiceSumFunc() {
        voiceCountSum = countSum(
            voiceCount1,
            voiceCount2,
            voiceCount3,
            voiceCount4,
            voiceCount5,
            voiceCount6,
            voiceCount7,
            voiceCount8,
            voiceCount9,
            voiceCount10,
            voiceCount11,
            voiceCount12,
        )
    }

    func resetVoice() {
        voiceCount1 = 0
        voiceCount2 = 0
        voiceCount3 = 0
        voiceCount4 = 0
        voiceCount5 = 0
        voiceCount6 = 0
        voiceCount7 = 0
        voiceCount8 = 0
        voiceCount9 = 0
        voiceCount10 = 0
        voiceCount11 = 0
        voiceCount12 = 0
        voiceCountSum = 0
        minusCheck = false
    }

    func resetNormal() {
        resetCard()
        resetVoice()
        minusCheck = false
    }

    // --------
    // 初当り
    // --------
    let ratioFirstHitCz: [Double] = [224.7,207.4,223.4,199.6,220.8,194.8]
    let ratioFirstHitAt: [Double] = [365.1,315.6,359.7,282.1,344.1,272.3]
    // 履歴の種類（CZ／AT）
    let historyKindList: [String] = ["CZ", "AT"]
    @AppStorage("banchoBandukeSelectedHistoryKind") var selectedHistoryKind: String = "CZ"
    // 選択肢
    let czKindList: [String] = ["漢磨きチャレンジ", "漢磨きバトル"]
    let czKindShortList: [String] = ["チャレンジ", "バトル"]   // 履歴表示用
    let czTriggerList: [String] = ["規定pt", "レア役", "その他"]
    let atTriggerList: [String] = ["CZ", "直撃", "天井", "その他"]
    // 選択結果
    @AppStorage("banchoBandukeInputPoint") var inputPoint: Int = 0
    @AppStorage("banchoBandukeSelectedCzKind") var selectedCzKind: String = "漢磨きチャレンジ"
    @AppStorage("banchoBandukeSelectedCzTrigger") var selectedCzTrigger: String = "規定pt"
    @AppStorage("banchoBandukeInputGame") var inputGame: Int = 0
    @AppStorage("banchoBandukeSelectedAtTrigger") var selectedAtTrigger: String = "CZ"

    // 履歴（CZ・ATを登録順に1つの履歴として保持）
    // 種類配列（CZ／AT）
    let kindArrayKey: String = "banchoBandukeHistoryKindArrayKey"
    @AppStorage("banchoBandukeHistoryKindArrayKey") var kindArrayData: Data?
    // 値配列（CZ＝押忍pt、AT＝ゲーム数）
    let valueArrayKey: String = "banchoBandukeHistoryValueArrayKey"
    @AppStorage("banchoBandukeHistoryValueArrayKey") var valueArrayData: Data?
    // CZ種類配列（ATの行は "-"）
    let czKindArrayKey: String = "banchoBandukeHistoryCzKindArrayKey"
    @AppStorage("banchoBandukeHistoryCzKindArrayKey") var czKindArrayData: Data?
    // 契機配列
    let triggerArrayKey: String = "banchoBandukeHistoryTriggerArrayKey"
    @AppStorage("banchoBandukeHistoryTriggerArrayKey") var triggerArrayData: Data?

    // 履歴からの自動算出結果
    @AppStorage("banchoBandukePlayGameSum") var playGameSum: Int = 0
    @AppStorage("banchoBandukeFirstHitCountCz") var firstHitCountCz: Int = 0
    @AppStorage("banchoBandukeFirstHitCountAt") var firstHitCountAt: Int = 0

    // 入力方式（履歴入力／カウント入力）
    let firstHitInputModeList: [String] = ["履歴入力", "カウント入力"]
    @AppStorage("banchoBandukeFirstHitInputMode") var firstHitInputMode: String = "履歴入力"
    // カウント入力用
    @AppStorage("banchoBandukeManualNormalGame") var manualNormalGame: Int = 0
    @AppStorage("banchoBandukeManualFirstHitCountCz") var manualFirstHitCountCz: Int = 0
    @AppStorage("banchoBandukeManualFirstHitCountAt") var manualFirstHitCountAt: Int = 0
    // 確率算出・95Ci・設定期待値に使う値（選択中の入力方式の値を返す）
    var isHistoryInputMode: Bool {
        firstHitInputMode == firstHitInputModeList[0]
    }
    var activeNormalGame: Int {
        get { isHistoryInputMode ? playGameSum : manualNormalGame }
        set { }
    }
    var activeFirstHitCountCz: Int {
        get { isHistoryInputMode ? firstHitCountCz : manualFirstHitCountCz }
        set { }
    }
    var activeFirstHitCountAt: Int {
        get { isHistoryInputMode ? firstHitCountAt : manualFirstHitCountAt }
        set { }
    }

    // CZ履歴の登録
    func addCzHistory() {
        addHistoryCommon(kind: historyKindList[0], value: inputPoint, czKind: selectedCzKind, trigger: selectedCzTrigger)
    }
    // AT履歴の登録
    func addAtHistory() {
        addHistoryCommon(kind: historyKindList[1], value: inputGame, czKind: "-", trigger: selectedAtTrigger)
    }
    private func addHistoryCommon(kind: String, value: Int, czKind: String, trigger: String) {
        arrayStringAddData(arrayData: kindArrayData, addData: kind, key: kindArrayKey)
        arrayIntAddData(arrayData: valueArrayData, addData: value, key: valueArrayKey)
        arrayStringAddData(arrayData: czKindArrayData, addData: czKind, key: czKindArrayKey)
        arrayStringAddData(arrayData: triggerArrayData, addData: trigger, key: triggerArrayKey)
        addRemoveCommon()
    }
    // 1行削除（CZ・ATを問わず最後の行）
    func removeLastHistory() {
        arrayStringRemoveLast(arrayData: kindArrayData, key: kindArrayKey)
        arrayIntRemoveLast(arrayData: valueArrayData, key: valueArrayKey)
        arrayStringRemoveLast(arrayData: czKindArrayData, key: czKindArrayKey)
        arrayStringRemoveLast(arrayData: triggerArrayData, key: triggerArrayKey)
        addRemoveCommon()
    }
    func resetFirstHit() {
        arrayStringRemoveAll(arrayData: kindArrayData, key: kindArrayKey)
        arrayIntRemoveAll(arrayData: valueArrayData, key: valueArrayKey)
        arrayStringRemoveAll(arrayData: czKindArrayData, key: czKindArrayKey)
        arrayStringRemoveAll(arrayData: triggerArrayData, key: triggerArrayKey)
        addRemoveCommon()
        inputPoint = 0
        inputGame = 0
        manualNormalGame = 0
        manualFirstHitCountCz = 0
        manualFirstHitCountAt = 0
        minusCheck = false
    }
    func addRemoveCommon() {
        let kindArray = decodeStringArray(from: kindArrayData)
        let valueArray = decodeIntArray(from: valueArrayData)
        // 通常ゲーム数＝AT行のゲーム数（AT間）の合計
        var gameSum = 0
        for index in kindArray.indices where kindArray[index] == historyKindList[1] && valueArray.indices.contains(index) {
            gameSum += valueArray[index]
        }
        playGameSum = gameSum
        // CZ・ATはそれぞれの行数
        firstHitCountCz = kindArray.filter { $0 == historyKindList[0] }.count
        firstHitCountAt = kindArray.filter { $0 == historyKindList[1] }.count
    }

    // AT区間の先頭行かどうか（先頭行、または1つ前がAT）。履歴表示の赤線に使う
    var atIntervalStartFlagList: [Bool] {
        let kindArray = decodeStringArray(from: kindArrayData)
        return kindArray.indices.map { index in
            if index == 0 { return true }
            return kindArray[index - 1] == historyKindList[1]
        }
    }

    // 履歴表示用のCZ種類名
    func czKindShortName(_ kind: String) -> String {
        guard let index = czKindList.firstIndex(of: kind) else { return kind }
        return czKindShortList[index]
    }

    // --------
    // AT中
    // --------
    // 伍王像の継続率（設定1のみ判明）
    let ratioGoouzouContinue: [Double] = [60,-1,-1,-1,-1,-1]
    @AppStorage("banchoBandukeGoouzouContinueCountMiss") var goouzouContinueCountMiss: Int = 0
    @AppStorage("banchoBandukeGoouzouContinueCountHit") var goouzouContinueCountHit: Int = 0
    @AppStorage("banchoBandukeGoouzouContinueCountSum") var goouzouContinueCountSum: Int = 0

    func goouzouContinueSumFunc() {
        goouzouContinueCountSum = goouzouContinueCountHit + goouzouContinueCountMiss
    }

    // CCCジャッジメントの突入率（500枚獲得後の伍王像突破時。設定1のみ判明）
    let ratioCccEntry: [Double] = [33,-1,-1,-1,-1,-1]
    @AppStorage("banchoBandukeCccEntryCountMiss") var cccEntryCountMiss: Int = 0
    @AppStorage("banchoBandukeCccEntryCountHit") var cccEntryCountHit: Int = 0
    @AppStorage("banchoBandukeCccEntryCountSum") var cccEntryCountSum: Int = 0

    func cccEntrySumFunc() {
        cccEntryCountSum = cccEntryCountHit + cccEntryCountMiss
    }

    func resetDuringAt() {
        goouzouContinueCountMiss = 0
        goouzouContinueCountHit = 0
        goouzouContinueCountSum = 0
        cccEntryCountMiss = 0
        cccEntryCountHit = 0
        cccEntryCountSum = 0
        minusCheck = false
    }

    // --------
    // 上位AT
    // --------
    // 鏡対決の発生率（初戦を除く。設定1のみ判明）
    let ratioKagamiBattle: [Double] = [40,-1,-1,-1,-1,-1]
    @AppStorage("banchoBandukeKagamiBattleCountMiss") var kagamiBattleCountMiss: Int = 0
    @AppStorage("banchoBandukeKagamiBattleCountHit") var kagamiBattleCountHit: Int = 0
    @AppStorage("banchoBandukeKagamiBattleCountSum") var kagamiBattleCountSum: Int = 0

    func kagamiBattleSumFunc() {
        kagamiBattleCountSum = kagamiBattleCountHit + kagamiBattleCountMiss
    }

    func resetDuringHighAt() {
        kagamiBattleCountMiss = 0
        kagamiBattleCountHit = 0
        kagamiBattleCountSum = 0
        minusCheck = false
    }

    // --------
    // 終了画面
    // --------
    let ratioScreenOver4: [Double] = [0,0,0,0.1,0.1,0.1,]   // 応援団（screenCount5）
    let ratioScreenStretch: [Double] = [1,1,1,1,10,1,]   // ストレッチ（screenCount6）解析値
    let ratioScreenOver6: [Double] = [0,0,0,0,0,0.1,]   // ビアガール（screenCount7）
    @AppStorage("banchoBandukeScreenCount1") var screenCount1: Int = 0
    @AppStorage("banchoBandukeScreenCount2") var screenCount2: Int = 0
    @AppStorage("banchoBandukeScreenCount3") var screenCount3: Int = 0
    @AppStorage("banchoBandukeScreenCount4") var screenCount4: Int = 0
    @AppStorage("banchoBandukeScreenCount5") var screenCount5: Int = 0
    @AppStorage("banchoBandukeScreenCount6") var screenCount6: Int = 0
    @AppStorage("banchoBandukeScreenCount7") var screenCount7: Int = 0
    @AppStorage("banchoBandukeScreenCount8") var screenCount8: Int = 0
    @AppStorage("banchoBandukeScreenCount9") var screenCount9: Int = 0
    @AppStorage("banchoBandukeScreenCountSum") var screenCountSum: Int = 0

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
            screenCount9,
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
        screenCount9 = 0
        screenCountSum = 0
        minusCheck = false
    }

    // -----------
    // 共通
    // -----------
    let machineName: String = "押忍！番長番付"
    @AppStorage("banchoBandukeMinusCheck") var minusCheck: Bool = false
    @AppStorage("banchoBandukeSelectedMemory") var selectedMemory = "メモリー1"

    func resetAll() {
        resetNormal()
        resetFirstHit()
        resetDuringAt()
        resetDuringHighAt()
        resetScreen()
    }
}


class BanchoBandukeMemory1: ObservableObject {
    @AppStorage("banchoBandukeVoiceCount1Memory1") var voiceCount1: Int = 0
    @AppStorage("banchoBandukeVoiceCount2Memory1") var voiceCount2: Int = 0
    @AppStorage("banchoBandukeVoiceCount3Memory1") var voiceCount3: Int = 0
    @AppStorage("banchoBandukeVoiceCount4Memory1") var voiceCount4: Int = 0
    @AppStorage("banchoBandukeVoiceCount5Memory1") var voiceCount5: Int = 0
    @AppStorage("banchoBandukeVoiceCount6Memory1") var voiceCount6: Int = 0
    @AppStorage("banchoBandukeVoiceCount7Memory1") var voiceCount7: Int = 0
    @AppStorage("banchoBandukeVoiceCount8Memory1") var voiceCount8: Int = 0
    @AppStorage("banchoBandukeVoiceCount9Memory1") var voiceCount9: Int = 0
    @AppStorage("banchoBandukeVoiceCount10Memory1") var voiceCount10: Int = 0
    @AppStorage("banchoBandukeVoiceCount11Memory1") var voiceCount11: Int = 0
    @AppStorage("banchoBandukeVoiceCount12Memory1") var voiceCount12: Int = 0
    @AppStorage("banchoBandukeVoiceCountSumMemory1") var voiceCountSum: Int = 0
    @AppStorage("banchoBandukeCardCount1Memory1") var cardCount1: Int = 0
    @AppStorage("banchoBandukeCardCount2Memory1") var cardCount2: Int = 0
    @AppStorage("banchoBandukeCardCount3Memory1") var cardCount3: Int = 0
    @AppStorage("banchoBandukeCardCount4Memory1") var cardCount4: Int = 0
    @AppStorage("banchoBandukeCardCount5Memory1") var cardCount5: Int = 0
    @AppStorage("banchoBandukeCardCount6Memory1") var cardCount6: Int = 0
    @AppStorage("banchoBandukeCardCount7Memory1") var cardCount7: Int = 0
    @AppStorage("banchoBandukeCardCountSumMemory1") var cardCountSum: Int = 0
    @AppStorage("banchoBandukeHistoryKindArrayKeyMemory1") var kindArrayData: Data?
    @AppStorage("banchoBandukeHistoryValueArrayKeyMemory1") var valueArrayData: Data?
    @AppStorage("banchoBandukeHistoryCzKindArrayKeyMemory1") var czKindArrayData: Data?
    @AppStorage("banchoBandukeHistoryTriggerArrayKeyMemory1") var triggerArrayData: Data?
    @AppStorage("banchoBandukePlayGameSumMemory1") var playGameSum: Int = 0
    @AppStorage("banchoBandukeFirstHitCountCzMemory1") var firstHitCountCz: Int = 0
    @AppStorage("banchoBandukeFirstHitCountAtMemory1") var firstHitCountAt: Int = 0
    @AppStorage("banchoBandukeFirstHitInputModeMemory1") var firstHitInputMode: String = "履歴入力"
    @AppStorage("banchoBandukeManualNormalGameMemory1") var manualNormalGame: Int = 0
    @AppStorage("banchoBandukeManualFirstHitCountCzMemory1") var manualFirstHitCountCz: Int = 0
    @AppStorage("banchoBandukeManualFirstHitCountAtMemory1") var manualFirstHitCountAt: Int = 0
    @AppStorage("banchoBandukeGoouzouContinueCountMissMemory1") var goouzouContinueCountMiss: Int = 0
    @AppStorage("banchoBandukeGoouzouContinueCountHitMemory1") var goouzouContinueCountHit: Int = 0
    @AppStorage("banchoBandukeGoouzouContinueCountSumMemory1") var goouzouContinueCountSum: Int = 0
    @AppStorage("banchoBandukeCccEntryCountMissMemory1") var cccEntryCountMiss: Int = 0
    @AppStorage("banchoBandukeCccEntryCountHitMemory1") var cccEntryCountHit: Int = 0
    @AppStorage("banchoBandukeCccEntryCountSumMemory1") var cccEntryCountSum: Int = 0
    @AppStorage("banchoBandukeKagamiBattleCountMissMemory1") var kagamiBattleCountMiss: Int = 0
    @AppStorage("banchoBandukeKagamiBattleCountHitMemory1") var kagamiBattleCountHit: Int = 0
    @AppStorage("banchoBandukeKagamiBattleCountSumMemory1") var kagamiBattleCountSum: Int = 0
    @AppStorage("banchoBandukeScreenCount1Memory1") var screenCount1: Int = 0
    @AppStorage("banchoBandukeScreenCount2Memory1") var screenCount2: Int = 0
    @AppStorage("banchoBandukeScreenCount3Memory1") var screenCount3: Int = 0
    @AppStorage("banchoBandukeScreenCount4Memory1") var screenCount4: Int = 0
    @AppStorage("banchoBandukeScreenCount5Memory1") var screenCount5: Int = 0
    @AppStorage("banchoBandukeScreenCount6Memory1") var screenCount6: Int = 0
    @AppStorage("banchoBandukeScreenCount7Memory1") var screenCount7: Int = 0
    @AppStorage("banchoBandukeScreenCount8Memory1") var screenCount8: Int = 0
    @AppStorage("banchoBandukeScreenCount9Memory1") var screenCount9: Int = 0
    @AppStorage("banchoBandukeScreenCountSumMemory1") var screenCountSum: Int = 0
    @AppStorage("banchoBandukeMemoMemory1") var memo = ""
    @AppStorage("banchoBandukeDateMemory1") var dateDouble = 0.0
}


class BanchoBandukeMemory2: ObservableObject {
    @AppStorage("banchoBandukeVoiceCount1Memory2") var voiceCount1: Int = 0
    @AppStorage("banchoBandukeVoiceCount2Memory2") var voiceCount2: Int = 0
    @AppStorage("banchoBandukeVoiceCount3Memory2") var voiceCount3: Int = 0
    @AppStorage("banchoBandukeVoiceCount4Memory2") var voiceCount4: Int = 0
    @AppStorage("banchoBandukeVoiceCount5Memory2") var voiceCount5: Int = 0
    @AppStorage("banchoBandukeVoiceCount6Memory2") var voiceCount6: Int = 0
    @AppStorage("banchoBandukeVoiceCount7Memory2") var voiceCount7: Int = 0
    @AppStorage("banchoBandukeVoiceCount8Memory2") var voiceCount8: Int = 0
    @AppStorage("banchoBandukeVoiceCount9Memory2") var voiceCount9: Int = 0
    @AppStorage("banchoBandukeVoiceCount10Memory2") var voiceCount10: Int = 0
    @AppStorage("banchoBandukeVoiceCount11Memory2") var voiceCount11: Int = 0
    @AppStorage("banchoBandukeVoiceCount12Memory2") var voiceCount12: Int = 0
    @AppStorage("banchoBandukeVoiceCountSumMemory2") var voiceCountSum: Int = 0
    @AppStorage("banchoBandukeCardCount1Memory2") var cardCount1: Int = 0
    @AppStorage("banchoBandukeCardCount2Memory2") var cardCount2: Int = 0
    @AppStorage("banchoBandukeCardCount3Memory2") var cardCount3: Int = 0
    @AppStorage("banchoBandukeCardCount4Memory2") var cardCount4: Int = 0
    @AppStorage("banchoBandukeCardCount5Memory2") var cardCount5: Int = 0
    @AppStorage("banchoBandukeCardCount6Memory2") var cardCount6: Int = 0
    @AppStorage("banchoBandukeCardCount7Memory2") var cardCount7: Int = 0
    @AppStorage("banchoBandukeCardCountSumMemory2") var cardCountSum: Int = 0
    @AppStorage("banchoBandukeHistoryKindArrayKeyMemory2") var kindArrayData: Data?
    @AppStorage("banchoBandukeHistoryValueArrayKeyMemory2") var valueArrayData: Data?
    @AppStorage("banchoBandukeHistoryCzKindArrayKeyMemory2") var czKindArrayData: Data?
    @AppStorage("banchoBandukeHistoryTriggerArrayKeyMemory2") var triggerArrayData: Data?
    @AppStorage("banchoBandukePlayGameSumMemory2") var playGameSum: Int = 0
    @AppStorage("banchoBandukeFirstHitCountCzMemory2") var firstHitCountCz: Int = 0
    @AppStorage("banchoBandukeFirstHitCountAtMemory2") var firstHitCountAt: Int = 0
    @AppStorage("banchoBandukeFirstHitInputModeMemory2") var firstHitInputMode: String = "履歴入力"
    @AppStorage("banchoBandukeManualNormalGameMemory2") var manualNormalGame: Int = 0
    @AppStorage("banchoBandukeManualFirstHitCountCzMemory2") var manualFirstHitCountCz: Int = 0
    @AppStorage("banchoBandukeManualFirstHitCountAtMemory2") var manualFirstHitCountAt: Int = 0
    @AppStorage("banchoBandukeGoouzouContinueCountMissMemory2") var goouzouContinueCountMiss: Int = 0
    @AppStorage("banchoBandukeGoouzouContinueCountHitMemory2") var goouzouContinueCountHit: Int = 0
    @AppStorage("banchoBandukeGoouzouContinueCountSumMemory2") var goouzouContinueCountSum: Int = 0
    @AppStorage("banchoBandukeCccEntryCountMissMemory2") var cccEntryCountMiss: Int = 0
    @AppStorage("banchoBandukeCccEntryCountHitMemory2") var cccEntryCountHit: Int = 0
    @AppStorage("banchoBandukeCccEntryCountSumMemory2") var cccEntryCountSum: Int = 0
    @AppStorage("banchoBandukeKagamiBattleCountMissMemory2") var kagamiBattleCountMiss: Int = 0
    @AppStorage("banchoBandukeKagamiBattleCountHitMemory2") var kagamiBattleCountHit: Int = 0
    @AppStorage("banchoBandukeKagamiBattleCountSumMemory2") var kagamiBattleCountSum: Int = 0
    @AppStorage("banchoBandukeScreenCount1Memory2") var screenCount1: Int = 0
    @AppStorage("banchoBandukeScreenCount2Memory2") var screenCount2: Int = 0
    @AppStorage("banchoBandukeScreenCount3Memory2") var screenCount3: Int = 0
    @AppStorage("banchoBandukeScreenCount4Memory2") var screenCount4: Int = 0
    @AppStorage("banchoBandukeScreenCount5Memory2") var screenCount5: Int = 0
    @AppStorage("banchoBandukeScreenCount6Memory2") var screenCount6: Int = 0
    @AppStorage("banchoBandukeScreenCount7Memory2") var screenCount7: Int = 0
    @AppStorage("banchoBandukeScreenCount8Memory2") var screenCount8: Int = 0
    @AppStorage("banchoBandukeScreenCount9Memory2") var screenCount9: Int = 0
    @AppStorage("banchoBandukeScreenCountSumMemory2") var screenCountSum: Int = 0
    @AppStorage("banchoBandukeMemoMemory2") var memo = ""
    @AppStorage("banchoBandukeDateMemory2") var dateDouble = 0.0
}


class BanchoBandukeMemory3: ObservableObject {
    @AppStorage("banchoBandukeVoiceCount1Memory3") var voiceCount1: Int = 0
    @AppStorage("banchoBandukeVoiceCount2Memory3") var voiceCount2: Int = 0
    @AppStorage("banchoBandukeVoiceCount3Memory3") var voiceCount3: Int = 0
    @AppStorage("banchoBandukeVoiceCount4Memory3") var voiceCount4: Int = 0
    @AppStorage("banchoBandukeVoiceCount5Memory3") var voiceCount5: Int = 0
    @AppStorage("banchoBandukeVoiceCount6Memory3") var voiceCount6: Int = 0
    @AppStorage("banchoBandukeVoiceCount7Memory3") var voiceCount7: Int = 0
    @AppStorage("banchoBandukeVoiceCount8Memory3") var voiceCount8: Int = 0
    @AppStorage("banchoBandukeVoiceCount9Memory3") var voiceCount9: Int = 0
    @AppStorage("banchoBandukeVoiceCount10Memory3") var voiceCount10: Int = 0
    @AppStorage("banchoBandukeVoiceCount11Memory3") var voiceCount11: Int = 0
    @AppStorage("banchoBandukeVoiceCount12Memory3") var voiceCount12: Int = 0
    @AppStorage("banchoBandukeVoiceCountSumMemory3") var voiceCountSum: Int = 0
    @AppStorage("banchoBandukeCardCount1Memory3") var cardCount1: Int = 0
    @AppStorage("banchoBandukeCardCount2Memory3") var cardCount2: Int = 0
    @AppStorage("banchoBandukeCardCount3Memory3") var cardCount3: Int = 0
    @AppStorage("banchoBandukeCardCount4Memory3") var cardCount4: Int = 0
    @AppStorage("banchoBandukeCardCount5Memory3") var cardCount5: Int = 0
    @AppStorage("banchoBandukeCardCount6Memory3") var cardCount6: Int = 0
    @AppStorage("banchoBandukeCardCount7Memory3") var cardCount7: Int = 0
    @AppStorage("banchoBandukeCardCountSumMemory3") var cardCountSum: Int = 0
    @AppStorage("banchoBandukeHistoryKindArrayKeyMemory3") var kindArrayData: Data?
    @AppStorage("banchoBandukeHistoryValueArrayKeyMemory3") var valueArrayData: Data?
    @AppStorage("banchoBandukeHistoryCzKindArrayKeyMemory3") var czKindArrayData: Data?
    @AppStorage("banchoBandukeHistoryTriggerArrayKeyMemory3") var triggerArrayData: Data?
    @AppStorage("banchoBandukePlayGameSumMemory3") var playGameSum: Int = 0
    @AppStorage("banchoBandukeFirstHitCountCzMemory3") var firstHitCountCz: Int = 0
    @AppStorage("banchoBandukeFirstHitCountAtMemory3") var firstHitCountAt: Int = 0
    @AppStorage("banchoBandukeFirstHitInputModeMemory3") var firstHitInputMode: String = "履歴入力"
    @AppStorage("banchoBandukeManualNormalGameMemory3") var manualNormalGame: Int = 0
    @AppStorage("banchoBandukeManualFirstHitCountCzMemory3") var manualFirstHitCountCz: Int = 0
    @AppStorage("banchoBandukeManualFirstHitCountAtMemory3") var manualFirstHitCountAt: Int = 0
    @AppStorage("banchoBandukeGoouzouContinueCountMissMemory3") var goouzouContinueCountMiss: Int = 0
    @AppStorage("banchoBandukeGoouzouContinueCountHitMemory3") var goouzouContinueCountHit: Int = 0
    @AppStorage("banchoBandukeGoouzouContinueCountSumMemory3") var goouzouContinueCountSum: Int = 0
    @AppStorage("banchoBandukeCccEntryCountMissMemory3") var cccEntryCountMiss: Int = 0
    @AppStorage("banchoBandukeCccEntryCountHitMemory3") var cccEntryCountHit: Int = 0
    @AppStorage("banchoBandukeCccEntryCountSumMemory3") var cccEntryCountSum: Int = 0
    @AppStorage("banchoBandukeKagamiBattleCountMissMemory3") var kagamiBattleCountMiss: Int = 0
    @AppStorage("banchoBandukeKagamiBattleCountHitMemory3") var kagamiBattleCountHit: Int = 0
    @AppStorage("banchoBandukeKagamiBattleCountSumMemory3") var kagamiBattleCountSum: Int = 0
    @AppStorage("banchoBandukeScreenCount1Memory3") var screenCount1: Int = 0
    @AppStorage("banchoBandukeScreenCount2Memory3") var screenCount2: Int = 0
    @AppStorage("banchoBandukeScreenCount3Memory3") var screenCount3: Int = 0
    @AppStorage("banchoBandukeScreenCount4Memory3") var screenCount4: Int = 0
    @AppStorage("banchoBandukeScreenCount5Memory3") var screenCount5: Int = 0
    @AppStorage("banchoBandukeScreenCount6Memory3") var screenCount6: Int = 0
    @AppStorage("banchoBandukeScreenCount7Memory3") var screenCount7: Int = 0
    @AppStorage("banchoBandukeScreenCount8Memory3") var screenCount8: Int = 0
    @AppStorage("banchoBandukeScreenCount9Memory3") var screenCount9: Int = 0
    @AppStorage("banchoBandukeScreenCountSumMemory3") var screenCountSum: Int = 0
    @AppStorage("banchoBandukeMemoMemory3") var memo = ""
    @AppStorage("banchoBandukeDateMemory3") var dateDouble = 0.0
}
