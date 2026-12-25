//
//  basilisk4Class.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import Foundation
import SwiftUI
import Combine

class Basilisk4: ObservableObject {
    // -------
    // 通常時
    // -------
    // レア役からのCZ・BT当選率。設定1のみ判明（-1は調査中）
    // CZ：通常・高確Aは共通。高確Bは全設定50%で設定差なし
    let ratioRareCz: [Double] = [14.0,-1,-1,-1,-1,-1]
    let ratioRareCzHighB: [Double] = [50.0]
    // BT直撃：高確A・Bは共通
    let ratioRareBtNormal: [Double] = [14.8,-1,-1,-1,-1,-1]
    let ratioRareBtHigh: [Double] = [48.3,-1,-1,-1,-1,-1]
    // 強チェリー
    @AppStorage("basilisk4KyoCherryCountNormal") var kyoCherryCountNormal: Int = 0
    @AppStorage("basilisk4KyoCherryBtCountNormal") var kyoCherryBtCountNormal: Int = 0
    @AppStorage("basilisk4KyoCherryCountHigh") var kyoCherryCountHigh: Int = 0
    @AppStorage("basilisk4KyoCherryBtCountHigh") var kyoCherryBtCountHigh: Int = 0
    // 巻物（高確B中は数えない）
    @AppStorage("basilisk4MakimonoCount") var makimonoCount: Int = 0
    @AppStorage("basilisk4MakimonoCzCount") var makimonoCzCount: Int = 0
    // 強🔔
    @AppStorage("basilisk4KyoBellCountNormal") var kyoBellCountNormal: Int = 0
    @AppStorage("basilisk4KyoBellCzCountNormal") var kyoBellCzCountNormal: Int = 0
    @AppStorage("basilisk4KyoBellBtCountNormal") var kyoBellBtCountNormal: Int = 0
    @AppStorage("basilisk4KyoBellCountHighA") var kyoBellCountHighA: Int = 0
    @AppStorage("basilisk4KyoBellCzCountHighA") var kyoBellCzCountHighA: Int = 0
    @AppStorage("basilisk4KyoBellBtCountHighA") var kyoBellBtCountHighA: Int = 0
    @AppStorage("basilisk4KyoBellCountHighB") var kyoBellCountHighB: Int = 0
    @AppStorage("basilisk4KyoBellCzCountHighB") var kyoBellCzCountHighB: Int = 0
    @AppStorage("basilisk4KyoBellBtCountHighB") var kyoBellBtCountHighB: Int = 0
    // 確率算出用（同じ確率の役・状態を合算する。高確B中のCZは設定差がないので含めない）
    // CZ当選率：巻物＋強🔔（通常・高確A）
    var rareCountForCz: Int {
        get { makimonoCount + kyoBellCountNormal + kyoBellCountHighA }
        set { }
    }
    var rareCzCount: Int {
        get { makimonoCzCount + kyoBellCzCountNormal + kyoBellCzCountHighA }
        set { }
    }
    // BT直撃率（通常）：強チェリー＋強🔔
    var rareCountForBtNormal: Int {
        get { kyoCherryCountNormal + kyoBellCountNormal }
        set { }
    }
    var rareBtCountNormal: Int {
        get { kyoCherryBtCountNormal + kyoBellBtCountNormal }
        set { }
    }
    // BT直撃率（高確A・B）：強チェリー＋強🔔
    var rareCountForBtHigh: Int {
        get { kyoCherryCountHigh + kyoBellCountHighA + kyoBellCountHighB }
        set { }
    }
    var rareBtCountHigh: Int {
        get { kyoCherryBtCountHigh + kyoBellBtCountHighA + kyoBellBtCountHighB }
        set { }
    }

    func resetNormal() {
        kyoCherryCountNormal = 0
        kyoCherryBtCountNormal = 0
        kyoCherryCountHigh = 0
        kyoCherryBtCountHigh = 0
        makimonoCount = 0
        makimonoCzCount = 0
        kyoBellCountNormal = 0
        kyoBellCzCountNormal = 0
        kyoBellBtCountNormal = 0
        kyoBellCountHighA = 0
        kyoBellCzCountHighA = 0
        kyoBellBtCountHighA = 0
        kyoBellCountHighB = 0
        kyoBellCzCountHighB = 0
        kyoBellBtCountHighB = 0
        minusCheck = false
    }

    // --------
    // 初当り
    // --------
    let ratioFirstHitCz: [Double] = [285.5,256.9,282.4,229.7,238.4,220.1]
    let ratioFirstHitBt: [Double] = [334.7,299.4,329.4,264.6,274.1,251.7]
    // 選択肢
    let categoryList: [String] = ["CZ", "BT"]
    let czKindList: [String] = ["開眼チャレンジ", "破幻チャレンジ"]
    let czKindShortList: [String] = ["開眼", "破幻"]   // 履歴の表示用
    let btKindList: [String] = ["CZ", "直撃", "天井", "その他"]
    // 選択結果
    @AppStorage("basilisk4SelectedCategory") var selectedCategory: String = "CZ"
    @AppStorage("basilisk4InputGame") var inputGame: Int = 0
    @AppStorage("basilisk4SelectedCzKind") var selectedCzKind: String = "開眼チャレンジ"
    @AppStorage("basilisk4SelectedBtKind") var selectedBtKind: String = "CZ"

    // 履歴
    let gameArrayKey: String = "basilisk4HistoryGameArrayKey"
    @AppStorage("basilisk4HistoryGameArrayKey") var gameArrayData: Data?
    let categoryArrayKey: String = "basilisk4HistoryCategoryArrayKey"
    @AppStorage("basilisk4HistoryCategoryArrayKey") var categoryArrayData: Data?
    let kindArrayKey: String = "basilisk4HistoryKindArrayKey"
    @AppStorage("basilisk4HistoryKindArrayKey") var kindArrayData: Data?

    // 履歴からの自動算出結果
    @AppStorage("basilisk4PlayGameSum") var playGameSum: Int = 0
    @AppStorage("basilisk4FirstHitCountCz") var firstHitCountCz: Int = 0
    @AppStorage("basilisk4FirstHitCountBt") var firstHitCountBt: Int = 0

    // 入力方式（履歴入力／カウント入力）
    let firstHitInputModeList: [String] = ["履歴入力", "カウント入力"]
    @AppStorage("basilisk4FirstHitInputMode") var firstHitInputMode: String = "履歴入力"
    // カウント入力用
    @AppStorage("basilisk4ManualNormalGame") var manualNormalGame: Int = 0
    @AppStorage("basilisk4ManualFirstHitCountCz") var manualFirstHitCountCz: Int = 0
    @AppStorage("basilisk4ManualFirstHitCountBt") var manualFirstHitCountBt: Int = 0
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
    var activeFirstHitCountBt: Int {
        get { isHistoryInputMode ? firstHitCountBt : manualFirstHitCountBt }
        set { }
    }

    func addHistory() {
        arrayIntAddData(arrayData: gameArrayData, addData: inputGame, key: gameArrayKey)
        arrayStringAddData(arrayData: categoryArrayData, addData: selectedCategory, key: categoryArrayKey)
        // CZのときは種類（略称）、BTのときは契機を登録
        if selectedCategory == categoryList[0] {
            let kind = selectedCzKind == czKindList[0] ? czKindShortList[0] : czKindShortList[1]
            arrayStringAddData(arrayData: kindArrayData, addData: kind, key: kindArrayKey)
        } else {
            arrayStringAddData(arrayData: kindArrayData, addData: selectedBtKind, key: kindArrayKey)
        }
        addRemoveCommon()
    }
    func removeLastHistory() {
        arrayIntRemoveLast(arrayData: gameArrayData, key: gameArrayKey)
        arrayStringRemoveLast(arrayData: categoryArrayData, key: categoryArrayKey)
        arrayStringRemoveLast(arrayData: kindArrayData, key: kindArrayKey)
        addRemoveCommon()
    }
    func addRemoveCommon() {
        // 通常ゲーム数：CZではゲーム数がリセットされない
        playGameSum = arraySumGameNotResetWordOne(
            gameArrayData: gameArrayData,
            bonusArrayData: categoryArrayData,
            notResetWord: categoryList[0]
        )
        let categoryArray = decodeStringArray(from: categoryArrayData)
        firstHitCountCz = categoryArray.filter { $0 == categoryList[0] }.count
        firstHitCountBt = categoryArray.filter { $0 == categoryList[1] }.count
    }

    func resetFirstHit() {
        arrayIntRemoveAll(arrayData: gameArrayData, key: gameArrayKey)
        arrayStringRemoveAll(arrayData: categoryArrayData, key: categoryArrayKey)
        arrayStringRemoveAll(arrayData: kindArrayData, key: kindArrayKey)
        addRemoveCommon()
        inputGame = 0
        manualNormalGame = 0
        manualFirstHitCountCz = 0
        manualFirstHitCountBt = 0
        minusCheck = false
    }

    // --------
    // BT終了画面
    // --------
    @AppStorage("basilisk4ScreenCount1") var screenCount1: Int = 0
    @AppStorage("basilisk4ScreenCount2") var screenCount2: Int = 0
    @AppStorage("basilisk4ScreenCount3") var screenCount3: Int = 0
    @AppStorage("basilisk4ScreenCount4") var screenCount4: Int = 0
    @AppStorage("basilisk4ScreenCount5") var screenCount5: Int = 0
    @AppStorage("basilisk4ScreenCountSum") var screenCountSum: Int = 0

    func screenSumFunc() {
        screenCountSum = countSum(
            screenCount1,
            screenCount2,
            screenCount3,
            screenCount4,
            screenCount5,
        )
    }

    func resetScreen() {
        screenCount1 = 0
        screenCount2 = 0
        screenCount3 = 0
        screenCount4 = 0
        screenCount5 = 0
        screenCountSum = 0
        minusCheck = false
    }

    // -----------
    // 共通
    // -----------
    let machineName: String = "バジリスクⅣ"
    @AppStorage("basilisk4MinusCheck") var minusCheck: Bool = false
    @AppStorage("basilisk4SelectedMemory") var selectedMemory = "メモリー1"

    func resetAll() {
        resetNormal()
        resetFirstHit()
        resetScreen()
    }
}


class Basilisk4Memory1: ObservableObject {
    @AppStorage("basilisk4KyoCherryCountNormalMemory1") var kyoCherryCountNormal: Int = 0
    @AppStorage("basilisk4KyoCherryBtCountNormalMemory1") var kyoCherryBtCountNormal: Int = 0
    @AppStorage("basilisk4KyoCherryCountHighMemory1") var kyoCherryCountHigh: Int = 0
    @AppStorage("basilisk4KyoCherryBtCountHighMemory1") var kyoCherryBtCountHigh: Int = 0
    @AppStorage("basilisk4MakimonoCountMemory1") var makimonoCount: Int = 0
    @AppStorage("basilisk4MakimonoCzCountMemory1") var makimonoCzCount: Int = 0
    @AppStorage("basilisk4KyoBellCountNormalMemory1") var kyoBellCountNormal: Int = 0
    @AppStorage("basilisk4KyoBellCzCountNormalMemory1") var kyoBellCzCountNormal: Int = 0
    @AppStorage("basilisk4KyoBellBtCountNormalMemory1") var kyoBellBtCountNormal: Int = 0
    @AppStorage("basilisk4KyoBellCountHighAMemory1") var kyoBellCountHighA: Int = 0
    @AppStorage("basilisk4KyoBellCzCountHighAMemory1") var kyoBellCzCountHighA: Int = 0
    @AppStorage("basilisk4KyoBellBtCountHighAMemory1") var kyoBellBtCountHighA: Int = 0
    @AppStorage("basilisk4KyoBellCountHighBMemory1") var kyoBellCountHighB: Int = 0
    @AppStorage("basilisk4KyoBellCzCountHighBMemory1") var kyoBellCzCountHighB: Int = 0
    @AppStorage("basilisk4KyoBellBtCountHighBMemory1") var kyoBellBtCountHighB: Int = 0
    @AppStorage("basilisk4PlayGameSumMemory1") var playGameSum: Int = 0
    @AppStorage("basilisk4FirstHitCountCzMemory1") var firstHitCountCz: Int = 0
    @AppStorage("basilisk4FirstHitCountBtMemory1") var firstHitCountBt: Int = 0
    @AppStorage("basilisk4ManualNormalGameMemory1") var manualNormalGame: Int = 0
    @AppStorage("basilisk4ManualFirstHitCountCzMemory1") var manualFirstHitCountCz: Int = 0
    @AppStorage("basilisk4ManualFirstHitCountBtMemory1") var manualFirstHitCountBt: Int = 0
    @AppStorage("basilisk4FirstHitInputModeMemory1") var firstHitInputMode: String = "履歴入力"
    @AppStorage("basilisk4HistoryGameArrayKeyMemory1") var gameArrayData: Data?
    @AppStorage("basilisk4HistoryCategoryArrayKeyMemory1") var categoryArrayData: Data?
    @AppStorage("basilisk4HistoryKindArrayKeyMemory1") var kindArrayData: Data?
    @AppStorage("basilisk4ScreenCount1Memory1") var screenCount1: Int = 0
    @AppStorage("basilisk4ScreenCount2Memory1") var screenCount2: Int = 0
    @AppStorage("basilisk4ScreenCount3Memory1") var screenCount3: Int = 0
    @AppStorage("basilisk4ScreenCount4Memory1") var screenCount4: Int = 0
    @AppStorage("basilisk4ScreenCount5Memory1") var screenCount5: Int = 0
    @AppStorage("basilisk4ScreenCountSumMemory1") var screenCountSum: Int = 0
    @AppStorage("basilisk4MemoMemory1") var memo = ""
    @AppStorage("basilisk4DateMemory1") var dateDouble = 0.0
}


class Basilisk4Memory2: ObservableObject {
    @AppStorage("basilisk4KyoCherryCountNormalMemory2") var kyoCherryCountNormal: Int = 0
    @AppStorage("basilisk4KyoCherryBtCountNormalMemory2") var kyoCherryBtCountNormal: Int = 0
    @AppStorage("basilisk4KyoCherryCountHighMemory2") var kyoCherryCountHigh: Int = 0
    @AppStorage("basilisk4KyoCherryBtCountHighMemory2") var kyoCherryBtCountHigh: Int = 0
    @AppStorage("basilisk4MakimonoCountMemory2") var makimonoCount: Int = 0
    @AppStorage("basilisk4MakimonoCzCountMemory2") var makimonoCzCount: Int = 0
    @AppStorage("basilisk4KyoBellCountNormalMemory2") var kyoBellCountNormal: Int = 0
    @AppStorage("basilisk4KyoBellCzCountNormalMemory2") var kyoBellCzCountNormal: Int = 0
    @AppStorage("basilisk4KyoBellBtCountNormalMemory2") var kyoBellBtCountNormal: Int = 0
    @AppStorage("basilisk4KyoBellCountHighAMemory2") var kyoBellCountHighA: Int = 0
    @AppStorage("basilisk4KyoBellCzCountHighAMemory2") var kyoBellCzCountHighA: Int = 0
    @AppStorage("basilisk4KyoBellBtCountHighAMemory2") var kyoBellBtCountHighA: Int = 0
    @AppStorage("basilisk4KyoBellCountHighBMemory2") var kyoBellCountHighB: Int = 0
    @AppStorage("basilisk4KyoBellCzCountHighBMemory2") var kyoBellCzCountHighB: Int = 0
    @AppStorage("basilisk4KyoBellBtCountHighBMemory2") var kyoBellBtCountHighB: Int = 0
    @AppStorage("basilisk4PlayGameSumMemory2") var playGameSum: Int = 0
    @AppStorage("basilisk4FirstHitCountCzMemory2") var firstHitCountCz: Int = 0
    @AppStorage("basilisk4FirstHitCountBtMemory2") var firstHitCountBt: Int = 0
    @AppStorage("basilisk4ManualNormalGameMemory2") var manualNormalGame: Int = 0
    @AppStorage("basilisk4ManualFirstHitCountCzMemory2") var manualFirstHitCountCz: Int = 0
    @AppStorage("basilisk4ManualFirstHitCountBtMemory2") var manualFirstHitCountBt: Int = 0
    @AppStorage("basilisk4FirstHitInputModeMemory2") var firstHitInputMode: String = "履歴入力"
    @AppStorage("basilisk4HistoryGameArrayKeyMemory2") var gameArrayData: Data?
    @AppStorage("basilisk4HistoryCategoryArrayKeyMemory2") var categoryArrayData: Data?
    @AppStorage("basilisk4HistoryKindArrayKeyMemory2") var kindArrayData: Data?
    @AppStorage("basilisk4ScreenCount1Memory2") var screenCount1: Int = 0
    @AppStorage("basilisk4ScreenCount2Memory2") var screenCount2: Int = 0
    @AppStorage("basilisk4ScreenCount3Memory2") var screenCount3: Int = 0
    @AppStorage("basilisk4ScreenCount4Memory2") var screenCount4: Int = 0
    @AppStorage("basilisk4ScreenCount5Memory2") var screenCount5: Int = 0
    @AppStorage("basilisk4ScreenCountSumMemory2") var screenCountSum: Int = 0
    @AppStorage("basilisk4MemoMemory2") var memo = ""
    @AppStorage("basilisk4DateMemory2") var dateDouble = 0.0
}


class Basilisk4Memory3: ObservableObject {
    @AppStorage("basilisk4KyoCherryCountNormalMemory3") var kyoCherryCountNormal: Int = 0
    @AppStorage("basilisk4KyoCherryBtCountNormalMemory3") var kyoCherryBtCountNormal: Int = 0
    @AppStorage("basilisk4KyoCherryCountHighMemory3") var kyoCherryCountHigh: Int = 0
    @AppStorage("basilisk4KyoCherryBtCountHighMemory3") var kyoCherryBtCountHigh: Int = 0
    @AppStorage("basilisk4MakimonoCountMemory3") var makimonoCount: Int = 0
    @AppStorage("basilisk4MakimonoCzCountMemory3") var makimonoCzCount: Int = 0
    @AppStorage("basilisk4KyoBellCountNormalMemory3") var kyoBellCountNormal: Int = 0
    @AppStorage("basilisk4KyoBellCzCountNormalMemory3") var kyoBellCzCountNormal: Int = 0
    @AppStorage("basilisk4KyoBellBtCountNormalMemory3") var kyoBellBtCountNormal: Int = 0
    @AppStorage("basilisk4KyoBellCountHighAMemory3") var kyoBellCountHighA: Int = 0
    @AppStorage("basilisk4KyoBellCzCountHighAMemory3") var kyoBellCzCountHighA: Int = 0
    @AppStorage("basilisk4KyoBellBtCountHighAMemory3") var kyoBellBtCountHighA: Int = 0
    @AppStorage("basilisk4KyoBellCountHighBMemory3") var kyoBellCountHighB: Int = 0
    @AppStorage("basilisk4KyoBellCzCountHighBMemory3") var kyoBellCzCountHighB: Int = 0
    @AppStorage("basilisk4KyoBellBtCountHighBMemory3") var kyoBellBtCountHighB: Int = 0
    @AppStorage("basilisk4PlayGameSumMemory3") var playGameSum: Int = 0
    @AppStorage("basilisk4FirstHitCountCzMemory3") var firstHitCountCz: Int = 0
    @AppStorage("basilisk4FirstHitCountBtMemory3") var firstHitCountBt: Int = 0
    @AppStorage("basilisk4ManualNormalGameMemory3") var manualNormalGame: Int = 0
    @AppStorage("basilisk4ManualFirstHitCountCzMemory3") var manualFirstHitCountCz: Int = 0
    @AppStorage("basilisk4ManualFirstHitCountBtMemory3") var manualFirstHitCountBt: Int = 0
    @AppStorage("basilisk4FirstHitInputModeMemory3") var firstHitInputMode: String = "履歴入力"
    @AppStorage("basilisk4HistoryGameArrayKeyMemory3") var gameArrayData: Data?
    @AppStorage("basilisk4HistoryCategoryArrayKeyMemory3") var categoryArrayData: Data?
    @AppStorage("basilisk4HistoryKindArrayKeyMemory3") var kindArrayData: Data?
    @AppStorage("basilisk4ScreenCount1Memory3") var screenCount1: Int = 0
    @AppStorage("basilisk4ScreenCount2Memory3") var screenCount2: Int = 0
    @AppStorage("basilisk4ScreenCount3Memory3") var screenCount3: Int = 0
    @AppStorage("basilisk4ScreenCount4Memory3") var screenCount4: Int = 0
    @AppStorage("basilisk4ScreenCount5Memory3") var screenCount5: Int = 0
    @AppStorage("basilisk4ScreenCountSumMemory3") var screenCountSum: Int = 0
    @AppStorage("basilisk4MemoMemory3") var memo = ""
    @AppStorage("basilisk4DateMemory3") var dateDouble = 0.0
}
