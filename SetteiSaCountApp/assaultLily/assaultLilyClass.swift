//
//  assaultLilyClass.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import Foundation
import SwiftUI
import Combine

class AssaultLily: ObservableObject {
    // -------
    // 通常時
    // -------
    // アイキャッチ
    @AppStorage("assaultLilyEyecatchCount1") var eyecatchCount1: Int = 0
    @AppStorage("assaultLilyEyecatchCount2") var eyecatchCount2: Int = 0
    @AppStorage("assaultLilyEyecatchCount3") var eyecatchCount3: Int = 0
    @AppStorage("assaultLilyEyecatchCount4") var eyecatchCount4: Int = 0
    @AppStorage("assaultLilyEyecatchCount5") var eyecatchCount5: Int = 0
    @AppStorage("assaultLilyEyecatchCount6") var eyecatchCount6: Int = 0
    @AppStorage("assaultLilyEyecatchCount7") var eyecatchCount7: Int = 0
    @AppStorage("assaultLilyEyecatchCount8") var eyecatchCount8: Int = 0
    @AppStorage("assaultLilyEyecatchCount9") var eyecatchCount9: Int = 0
    @AppStorage("assaultLilyEyecatchCount10") var eyecatchCount10: Int = 0
    @AppStorage("assaultLilyEyecatchCountSum") var eyecatchCountSum: Int = 0

    func eyecatchSumFunc() {
        eyecatchCountSum = countSum(
            eyecatchCount1,
            eyecatchCount2,
            eyecatchCount3,
            eyecatchCount4,
            eyecatchCount5,
            eyecatchCount6,
            eyecatchCount7,
            eyecatchCount8,
            eyecatchCount9,
            eyecatchCount10,
        )
    }

    // 500pt到達時のCZ当選率
    let ratioPt500CzRiri: [Double] = [32.6,33.5,35.0,36.6,38.2,40.5]
    let ratioPt500CzYuyu: [Double] = [42.7,43.5,45.1,46.6,49.0,50.7]
    let ratioPt500CzBoth: [Double] = [65.7,66.5,68.1,69.8,71.8,73.7]
    @AppStorage("assaultLilyPt500CountRiri") var pt500CountRiri: Int = 0
    @AppStorage("assaultLilyPt500CzCountRiri") var pt500CzCountRiri: Int = 0
    @AppStorage("assaultLilyPt500CountYuyu") var pt500CountYuyu: Int = 0
    @AppStorage("assaultLilyPt500CzCountYuyu") var pt500CzCountYuyu: Int = 0
    @AppStorage("assaultLilyPt500CountBoth") var pt500CountBoth: Int = 0
    @AppStorage("assaultLilyPt500CzCountBoth") var pt500CzCountBoth: Int = 0

    func resetNormal() {
        eyecatchCount1 = 0
        eyecatchCount2 = 0
        eyecatchCount3 = 0
        eyecatchCount4 = 0
        eyecatchCount5 = 0
        eyecatchCount6 = 0
        eyecatchCount7 = 0
        eyecatchCount8 = 0
        eyecatchCount9 = 0
        eyecatchCount10 = 0
        eyecatchCountSum = 0
        pt500CountRiri = 0
        pt500CzCountRiri = 0
        pt500CountYuyu = 0
        pt500CzCountYuyu = 0
        pt500CountBoth = 0
        pt500CzCountBoth = 0
        minusCheck = false
    }

    // --------
    // 初当り
    // --------
    // 設定1のみ判明（-1は調査中）
    let ratioFirstHitCz: [Double] = [249,-1,-1,-1,-1,-1]
    let ratioFirstHitBonus: [Double] = [564,-1,-1,-1,-1,-1]
    // ATはボーナス経由を含む
    let ratioFirstHitAt: [Double] = [417.7,401.0,377.4,345.9,320.4,296.8]
    // ボーナス＋AT合算
    let ratioFirstHitSum: [Double] = [273.4,266.6,257.0,243.5,232.3,220.6]
    // 選択肢
    let categoryList: [String] = ["CZ", "ボーナス・AT"]
    let czKindList: [String] = ["梨璃", "夢結"]
    let bonusKindList: [String] = ["ボーナス", "AT"]
    let atHitList: [String] = ["ハズレ", "当選"]
    // 選択結果
    @AppStorage("assaultLilySelectedCategory") var selectedCategory: String = "CZ"
    @AppStorage("assaultLilyInputGame") var inputGame: Int = 0
    @AppStorage("assaultLilySelectedCzKind") var selectedCzKind: String = "梨璃"
    @AppStorage("assaultLilySelectedBonusKind") var selectedBonusKind: String = "ボーナス"
    @AppStorage("assaultLilySelectedAtHit") var selectedAtHit: String = "ハズレ"

    // 履歴
    let gameArrayKey: String = "assaultLilyHistoryGameArrayKey"
    @AppStorage("assaultLilyHistoryGameArrayKey") var gameArrayData: Data?
    let categoryArrayKey: String = "assaultLilyHistoryCategoryArrayKey"
    @AppStorage("assaultLilyHistoryCategoryArrayKey") var categoryArrayData: Data?
    let kindArrayKey: String = "assaultLilyHistoryKindArrayKey"
    @AppStorage("assaultLilyHistoryKindArrayKey") var kindArrayData: Data?
    let atHitArrayKey: String = "assaultLilyHistoryAtHitArrayKey"
    @AppStorage("assaultLilyHistoryAtHitArrayKey") var atHitArrayData: Data?

    // 履歴からの自動算出結果
    @AppStorage("assaultLilyPlayGameSum") var playGameSum: Int = 0
    @AppStorage("assaultLilyFirstHitCountCz") var firstHitCountCz: Int = 0
    @AppStorage("assaultLilyFirstHitCountBonus") var firstHitCountBonus: Int = 0
    @AppStorage("assaultLilyFirstHitCountAt") var firstHitCountAt: Int = 0
    @AppStorage("assaultLilyFirstHitCountSum") var firstHitCountSum: Int = 0

    // 入力方式（履歴入力／カウント入力）
    let firstHitInputModeList: [String] = ["履歴入力", "カウント入力"]
    @AppStorage("assaultLilyFirstHitInputMode") var firstHitInputMode: String = "履歴入力"
    // カウント入力用
    @AppStorage("assaultLilyManualNormalGame") var manualNormalGame: Int = 0
    @AppStorage("assaultLilyManualFirstHitCountCz") var manualFirstHitCountCz: Int = 0
    @AppStorage("assaultLilyManualFirstHitCountBonus") var manualFirstHitCountBonus: Int = 0
    @AppStorage("assaultLilyManualFirstHitCountAt") var manualFirstHitCountAt: Int = 0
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
    var activeFirstHitCountBonus: Int {
        get { isHistoryInputMode ? firstHitCountBonus : manualFirstHitCountBonus }
        set { }
    }
    var activeFirstHitCountAt: Int {
        get { isHistoryInputMode ? firstHitCountAt : manualFirstHitCountAt }
        set { }
    }
    // カウント入力時の合算はボーナス＋ATで近似（ボーナス経由ATの分だけ多めになる）
    var activeFirstHitCountSum: Int {
        get { isHistoryInputMode ? firstHitCountSum : (manualFirstHitCountBonus + manualFirstHitCountAt) }
        set { }
    }

    func addHistory() {
        arrayIntAddData(arrayData: gameArrayData, addData: inputGame, key: gameArrayKey)
        arrayStringAddData(arrayData: categoryArrayData, addData: selectedCategory, key: categoryArrayKey)
        // CZのときはCZ種類、ボーナス・ATのときはボーナス種類とAT当否を登録
        if selectedCategory == categoryList[0] {
            arrayStringAddData(arrayData: kindArrayData, addData: selectedCzKind, key: kindArrayKey)
            arrayStringAddData(arrayData: atHitArrayData, addData: "-", key: atHitArrayKey)
        } else {
            arrayStringAddData(arrayData: kindArrayData, addData: selectedBonusKind, key: kindArrayKey)
            // ATは当選扱い
            let atHit = selectedBonusKind == bonusKindList[1] ? atHitList[1] : selectedAtHit
            arrayStringAddData(arrayData: atHitArrayData, addData: atHit, key: atHitArrayKey)
        }
        addRemoveCommon()
    }
    func removeLastHistory() {
        arrayIntRemoveLast(arrayData: gameArrayData, key: gameArrayKey)
        arrayStringRemoveLast(arrayData: categoryArrayData, key: categoryArrayKey)
        arrayStringRemoveLast(arrayData: kindArrayData, key: kindArrayKey)
        arrayStringRemoveLast(arrayData: atHitArrayData, key: atHitArrayKey)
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
        let kindArray = decodeStringArray(from: kindArrayData)
        let atHitArray = decodeStringArray(from: atHitArrayData)
        firstHitCountCz = categoryArray.filter { $0 == categoryList[0] }.count
        firstHitCountSum = categoryArray.filter { $0 == categoryList[1] }.count
        firstHitCountBonus = kindArray.filter { $0 == bonusKindList[0] }.count
        // AT＝AT直撃系＋ボーナスからのAT当選
        var atCount = 0
        for index in categoryArray.indices {
            guard categoryArray[index] == categoryList[1] else { continue }
            if atHitArray.indices.contains(index) && atHitArray[index] == atHitList[1] {
                atCount += 1
            }
        }
        firstHitCountAt = atCount
    }

    // リフレインモード（白7揃い時の当選率）
    let ratioRefrainHit: [Double] = [1.6,2.0,2.7,3.9,5.1,6.3]
    @AppStorage("assaultLilyRefrainWhite7Count") var refrainWhite7Count: Int = 0
    @AppStorage("assaultLilyRefrainHitCount") var refrainHitCount: Int = 0

    func resetFirstHit() {
        arrayIntRemoveAll(arrayData: gameArrayData, key: gameArrayKey)
        arrayStringRemoveAll(arrayData: categoryArrayData, key: categoryArrayKey)
        arrayStringRemoveAll(arrayData: kindArrayData, key: kindArrayKey)
        arrayStringRemoveAll(arrayData: atHitArrayData, key: atHitArrayKey)
        addRemoveCommon()
        inputGame = 0
        manualNormalGame = 0
        manualFirstHitCountCz = 0
        manualFirstHitCountBonus = 0
        manualFirstHitCountAt = 0
        refrainWhite7Count = 0
        refrainHitCount = 0
        minusCheck = false
    }

    // --------
    // ボーナス中
    // --------
    // チャンス告知の通過A・B
    @AppStorage("assaultLilyChanceCount1") var chanceCount1: Int = 0
    @AppStorage("assaultLilyChanceCount2") var chanceCount2: Int = 0
    @AppStorage("assaultLilyChanceCountSum") var chanceCountSum: Int = 0

    func chanceSumFunc() {
        chanceCountSum = countSum(
            chanceCount1,
            chanceCount2,
        )
    }

    func resetBonusDuring() {
        chanceCount1 = 0
        chanceCount2 = 0
        chanceCountSum = 0
        minusCheck = false
    }

    // --------
    // ボーナス終了画面
    // --------
    @AppStorage("assaultLilyBonusScreenCount1") var bonusScreenCount1: Int = 0
    @AppStorage("assaultLilyBonusScreenCount2") var bonusScreenCount2: Int = 0
    @AppStorage("assaultLilyBonusScreenCount3") var bonusScreenCount3: Int = 0
    @AppStorage("assaultLilyBonusScreenCount4") var bonusScreenCount4: Int = 0
    @AppStorage("assaultLilyBonusScreenCountSum") var bonusScreenCountSum: Int = 0

    func bonusScreenSumFunc() {
        bonusScreenCountSum = countSum(
            bonusScreenCount1,
            bonusScreenCount2,
            bonusScreenCount3,
            bonusScreenCount4,
        )
    }

    func resetBonusScreen() {
        bonusScreenCount1 = 0
        bonusScreenCount2 = 0
        bonusScreenCount3 = 0
        bonusScreenCount4 = 0
        bonusScreenCountSum = 0
        minusCheck = false
    }

    // --------
    // AT終了画面
    // --------
    let ratioScreenOver2: [Double] = [0,0.1,0.1,0.1,0.1,0.1]
    let ratioScreenOver4: [Double] = [0,0,0,0.1,0.1,0.1]
    let ratioScreenOver5: [Double] = [0,0,0,0,0.1,0.1]
    let ratioScreenOver6: [Double] = [0,0,0,0,0,0.1]
    @AppStorage("assaultLilyScreenCount1") var screenCount1: Int = 0
    @AppStorage("assaultLilyScreenCount2") var screenCount2: Int = 0
    @AppStorage("assaultLilyScreenCount3") var screenCount3: Int = 0
    @AppStorage("assaultLilyScreenCount4") var screenCount4: Int = 0
    @AppStorage("assaultLilyScreenCount5") var screenCount5: Int = 0
    @AppStorage("assaultLilyScreenCount6") var screenCount6: Int = 0
    @AppStorage("assaultLilyScreenCount7") var screenCount7: Int = 0
    @AppStorage("assaultLilyScreenCount8") var screenCount8: Int = 0
    @AppStorage("assaultLilyScreenCount9") var screenCount9: Int = 0
    @AppStorage("assaultLilyScreenCount10") var screenCount10: Int = 0
    @AppStorage("assaultLilyScreenCountSum") var screenCountSum: Int = 0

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
            screenCount10,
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
        screenCount10 = 0
        screenCountSum = 0
        minusCheck = false
    }

    // --------
    // エンディング
    // --------
    let ratioEndingNegate135: [Double] = [0,0.1,0,0.1,0,0.1]
    let ratioEndingOver2: [Double] = [0,0.1,0.1,0.1,0.1,0.1]
    let ratioEndingOver5: [Double] = [0,0,0,0,0.1,0.1]
    let ratioEndingOver6: [Double] = [0,0,0,0,0,0.1]
    @AppStorage("assaultLilyEndingCount1") var endingCount1: Int = 0
    @AppStorage("assaultLilyEndingCount2") var endingCount2: Int = 0
    @AppStorage("assaultLilyEndingCount3") var endingCount3: Int = 0
    @AppStorage("assaultLilyEndingCount4") var endingCount4: Int = 0
    @AppStorage("assaultLilyEndingCount5") var endingCount5: Int = 0
    @AppStorage("assaultLilyEndingCount6") var endingCount6: Int = 0
    @AppStorage("assaultLilyEndingCount7") var endingCount7: Int = 0
    @AppStorage("assaultLilyEndingCount8") var endingCount8: Int = 0
    @AppStorage("assaultLilyEndingCount9") var endingCount9: Int = 0
    @AppStorage("assaultLilyEndingCount10") var endingCount10: Int = 0
    @AppStorage("assaultLilyEndingCount11") var endingCount11: Int = 0
    @AppStorage("assaultLilyEndingCountSum") var endingCountSum: Int = 0

    func endingSumFunc() {
        endingCountSum = countSum(
            endingCount1,
            endingCount2,
            endingCount3,
            endingCount4,
            endingCount5,
            endingCount6,
            endingCount7,
            endingCount8,
            endingCount9,
            endingCount10,
            endingCount11,
        )
    }

    func resetEnding() {
        endingCount1 = 0
        endingCount2 = 0
        endingCount3 = 0
        endingCount4 = 0
        endingCount5 = 0
        endingCount6 = 0
        endingCount7 = 0
        endingCount8 = 0
        endingCount9 = 0
        endingCount10 = 0
        endingCount11 = 0
        endingCountSum = 0
        minusCheck = false
    }

    // -----------
    // 共通
    // -----------
    let machineName: String = "アサルトリリィ"
    @AppStorage("assaultLilyMinusCheck") var minusCheck: Bool = false
    @AppStorage("assaultLilySelectedMemory") var selectedMemory = "メモリー1"

    func resetAll() {
        resetNormal()
        resetFirstHit()
        resetBonusDuring()
        resetBonusScreen()
        resetScreen()
        resetEnding()
    }
}


class AssaultLilyMemory1: ObservableObject {
    @AppStorage("assaultLilyEyecatchCount1Memory1") var eyecatchCount1: Int = 0
    @AppStorage("assaultLilyEyecatchCount2Memory1") var eyecatchCount2: Int = 0
    @AppStorage("assaultLilyEyecatchCount3Memory1") var eyecatchCount3: Int = 0
    @AppStorage("assaultLilyEyecatchCount4Memory1") var eyecatchCount4: Int = 0
    @AppStorage("assaultLilyEyecatchCount5Memory1") var eyecatchCount5: Int = 0
    @AppStorage("assaultLilyEyecatchCount6Memory1") var eyecatchCount6: Int = 0
    @AppStorage("assaultLilyEyecatchCount7Memory1") var eyecatchCount7: Int = 0
    @AppStorage("assaultLilyEyecatchCount8Memory1") var eyecatchCount8: Int = 0
    @AppStorage("assaultLilyEyecatchCount9Memory1") var eyecatchCount9: Int = 0
    @AppStorage("assaultLilyEyecatchCount10Memory1") var eyecatchCount10: Int = 0
    @AppStorage("assaultLilyEyecatchCountSumMemory1") var eyecatchCountSum: Int = 0
    @AppStorage("assaultLilyPlayGameSumMemory1") var playGameSum: Int = 0
    @AppStorage("assaultLilyFirstHitCountCzMemory1") var firstHitCountCz: Int = 0
    @AppStorage("assaultLilyFirstHitCountBonusMemory1") var firstHitCountBonus: Int = 0
    @AppStorage("assaultLilyFirstHitCountAtMemory1") var firstHitCountAt: Int = 0
    @AppStorage("assaultLilyFirstHitCountSumMemory1") var firstHitCountSum: Int = 0
    @AppStorage("assaultLilyFirstHitInputModeMemory1") var firstHitInputMode: String = "履歴入力"
    @AppStorage("assaultLilyManualNormalGameMemory1") var manualNormalGame: Int = 0
    @AppStorage("assaultLilyManualFirstHitCountCzMemory1") var manualFirstHitCountCz: Int = 0
    @AppStorage("assaultLilyManualFirstHitCountBonusMemory1") var manualFirstHitCountBonus: Int = 0
    @AppStorage("assaultLilyManualFirstHitCountAtMemory1") var manualFirstHitCountAt: Int = 0
    @AppStorage("assaultLilyChanceCount1Memory1") var chanceCount1: Int = 0
    @AppStorage("assaultLilyChanceCount2Memory1") var chanceCount2: Int = 0
    @AppStorage("assaultLilyChanceCountSumMemory1") var chanceCountSum: Int = 0
    @AppStorage("assaultLilyBonusScreenCount1Memory1") var bonusScreenCount1: Int = 0
    @AppStorage("assaultLilyBonusScreenCount2Memory1") var bonusScreenCount2: Int = 0
    @AppStorage("assaultLilyBonusScreenCount3Memory1") var bonusScreenCount3: Int = 0
    @AppStorage("assaultLilyBonusScreenCount4Memory1") var bonusScreenCount4: Int = 0
    @AppStorage("assaultLilyBonusScreenCountSumMemory1") var bonusScreenCountSum: Int = 0
    @AppStorage("assaultLilyScreenCount1Memory1") var screenCount1: Int = 0
    @AppStorage("assaultLilyScreenCount2Memory1") var screenCount2: Int = 0
    @AppStorage("assaultLilyScreenCount3Memory1") var screenCount3: Int = 0
    @AppStorage("assaultLilyScreenCount4Memory1") var screenCount4: Int = 0
    @AppStorage("assaultLilyScreenCount5Memory1") var screenCount5: Int = 0
    @AppStorage("assaultLilyScreenCount6Memory1") var screenCount6: Int = 0
    @AppStorage("assaultLilyScreenCount7Memory1") var screenCount7: Int = 0
    @AppStorage("assaultLilyScreenCount8Memory1") var screenCount8: Int = 0
    @AppStorage("assaultLilyScreenCount9Memory1") var screenCount9: Int = 0
    @AppStorage("assaultLilyScreenCount10Memory1") var screenCount10: Int = 0
    @AppStorage("assaultLilyScreenCountSumMemory1") var screenCountSum: Int = 0
    @AppStorage("assaultLilyEndingCount1Memory1") var endingCount1: Int = 0
    @AppStorage("assaultLilyEndingCount2Memory1") var endingCount2: Int = 0
    @AppStorage("assaultLilyEndingCount3Memory1") var endingCount3: Int = 0
    @AppStorage("assaultLilyEndingCount4Memory1") var endingCount4: Int = 0
    @AppStorage("assaultLilyEndingCount5Memory1") var endingCount5: Int = 0
    @AppStorage("assaultLilyEndingCount6Memory1") var endingCount6: Int = 0
    @AppStorage("assaultLilyEndingCount7Memory1") var endingCount7: Int = 0
    @AppStorage("assaultLilyEndingCount8Memory1") var endingCount8: Int = 0
    @AppStorage("assaultLilyEndingCount9Memory1") var endingCount9: Int = 0
    @AppStorage("assaultLilyEndingCount10Memory1") var endingCount10: Int = 0
    @AppStorage("assaultLilyEndingCount11Memory1") var endingCount11: Int = 0
    @AppStorage("assaultLilyEndingCountSumMemory1") var endingCountSum: Int = 0
    @AppStorage("assaultLilyHistoryGameArrayKeyMemory1") var gameArrayData: Data?
    @AppStorage("assaultLilyHistoryCategoryArrayKeyMemory1") var categoryArrayData: Data?
    @AppStorage("assaultLilyHistoryKindArrayKeyMemory1") var kindArrayData: Data?
    @AppStorage("assaultLilyHistoryAtHitArrayKeyMemory1") var atHitArrayData: Data?
    @AppStorage("assaultLilyPt500CountRiriMemory1") var pt500CountRiri: Int = 0
    @AppStorage("assaultLilyPt500CzCountRiriMemory1") var pt500CzCountRiri: Int = 0
    @AppStorage("assaultLilyPt500CountYuyuMemory1") var pt500CountYuyu: Int = 0
    @AppStorage("assaultLilyPt500CzCountYuyuMemory1") var pt500CzCountYuyu: Int = 0
    @AppStorage("assaultLilyPt500CountBothMemory1") var pt500CountBoth: Int = 0
    @AppStorage("assaultLilyPt500CzCountBothMemory1") var pt500CzCountBoth: Int = 0
    @AppStorage("assaultLilyRefrainWhite7CountMemory1") var refrainWhite7Count: Int = 0
    @AppStorage("assaultLilyRefrainHitCountMemory1") var refrainHitCount: Int = 0
    @AppStorage("assaultLilyMemoMemory1") var memo = ""
    @AppStorage("assaultLilyDateMemory1") var dateDouble = 0.0
}


class AssaultLilyMemory2: ObservableObject {
    @AppStorage("assaultLilyEyecatchCount1Memory2") var eyecatchCount1: Int = 0
    @AppStorage("assaultLilyEyecatchCount2Memory2") var eyecatchCount2: Int = 0
    @AppStorage("assaultLilyEyecatchCount3Memory2") var eyecatchCount3: Int = 0
    @AppStorage("assaultLilyEyecatchCount4Memory2") var eyecatchCount4: Int = 0
    @AppStorage("assaultLilyEyecatchCount5Memory2") var eyecatchCount5: Int = 0
    @AppStorage("assaultLilyEyecatchCount6Memory2") var eyecatchCount6: Int = 0
    @AppStorage("assaultLilyEyecatchCount7Memory2") var eyecatchCount7: Int = 0
    @AppStorage("assaultLilyEyecatchCount8Memory2") var eyecatchCount8: Int = 0
    @AppStorage("assaultLilyEyecatchCount9Memory2") var eyecatchCount9: Int = 0
    @AppStorage("assaultLilyEyecatchCount10Memory2") var eyecatchCount10: Int = 0
    @AppStorage("assaultLilyEyecatchCountSumMemory2") var eyecatchCountSum: Int = 0
    @AppStorage("assaultLilyPlayGameSumMemory2") var playGameSum: Int = 0
    @AppStorage("assaultLilyFirstHitCountCzMemory2") var firstHitCountCz: Int = 0
    @AppStorage("assaultLilyFirstHitCountBonusMemory2") var firstHitCountBonus: Int = 0
    @AppStorage("assaultLilyFirstHitCountAtMemory2") var firstHitCountAt: Int = 0
    @AppStorage("assaultLilyFirstHitCountSumMemory2") var firstHitCountSum: Int = 0
    @AppStorage("assaultLilyFirstHitInputModeMemory2") var firstHitInputMode: String = "履歴入力"
    @AppStorage("assaultLilyManualNormalGameMemory2") var manualNormalGame: Int = 0
    @AppStorage("assaultLilyManualFirstHitCountCzMemory2") var manualFirstHitCountCz: Int = 0
    @AppStorage("assaultLilyManualFirstHitCountBonusMemory2") var manualFirstHitCountBonus: Int = 0
    @AppStorage("assaultLilyManualFirstHitCountAtMemory2") var manualFirstHitCountAt: Int = 0
    @AppStorage("assaultLilyChanceCount1Memory2") var chanceCount1: Int = 0
    @AppStorage("assaultLilyChanceCount2Memory2") var chanceCount2: Int = 0
    @AppStorage("assaultLilyChanceCountSumMemory2") var chanceCountSum: Int = 0
    @AppStorage("assaultLilyBonusScreenCount1Memory2") var bonusScreenCount1: Int = 0
    @AppStorage("assaultLilyBonusScreenCount2Memory2") var bonusScreenCount2: Int = 0
    @AppStorage("assaultLilyBonusScreenCount3Memory2") var bonusScreenCount3: Int = 0
    @AppStorage("assaultLilyBonusScreenCount4Memory2") var bonusScreenCount4: Int = 0
    @AppStorage("assaultLilyBonusScreenCountSumMemory2") var bonusScreenCountSum: Int = 0
    @AppStorage("assaultLilyScreenCount1Memory2") var screenCount1: Int = 0
    @AppStorage("assaultLilyScreenCount2Memory2") var screenCount2: Int = 0
    @AppStorage("assaultLilyScreenCount3Memory2") var screenCount3: Int = 0
    @AppStorage("assaultLilyScreenCount4Memory2") var screenCount4: Int = 0
    @AppStorage("assaultLilyScreenCount5Memory2") var screenCount5: Int = 0
    @AppStorage("assaultLilyScreenCount6Memory2") var screenCount6: Int = 0
    @AppStorage("assaultLilyScreenCount7Memory2") var screenCount7: Int = 0
    @AppStorage("assaultLilyScreenCount8Memory2") var screenCount8: Int = 0
    @AppStorage("assaultLilyScreenCount9Memory2") var screenCount9: Int = 0
    @AppStorage("assaultLilyScreenCount10Memory2") var screenCount10: Int = 0
    @AppStorage("assaultLilyScreenCountSumMemory2") var screenCountSum: Int = 0
    @AppStorage("assaultLilyEndingCount1Memory2") var endingCount1: Int = 0
    @AppStorage("assaultLilyEndingCount2Memory2") var endingCount2: Int = 0
    @AppStorage("assaultLilyEndingCount3Memory2") var endingCount3: Int = 0
    @AppStorage("assaultLilyEndingCount4Memory2") var endingCount4: Int = 0
    @AppStorage("assaultLilyEndingCount5Memory2") var endingCount5: Int = 0
    @AppStorage("assaultLilyEndingCount6Memory2") var endingCount6: Int = 0
    @AppStorage("assaultLilyEndingCount7Memory2") var endingCount7: Int = 0
    @AppStorage("assaultLilyEndingCount8Memory2") var endingCount8: Int = 0
    @AppStorage("assaultLilyEndingCount9Memory2") var endingCount9: Int = 0
    @AppStorage("assaultLilyEndingCount10Memory2") var endingCount10: Int = 0
    @AppStorage("assaultLilyEndingCount11Memory2") var endingCount11: Int = 0
    @AppStorage("assaultLilyEndingCountSumMemory2") var endingCountSum: Int = 0
    @AppStorage("assaultLilyHistoryGameArrayKeyMemory2") var gameArrayData: Data?
    @AppStorage("assaultLilyHistoryCategoryArrayKeyMemory2") var categoryArrayData: Data?
    @AppStorage("assaultLilyHistoryKindArrayKeyMemory2") var kindArrayData: Data?
    @AppStorage("assaultLilyHistoryAtHitArrayKeyMemory2") var atHitArrayData: Data?
    @AppStorage("assaultLilyPt500CountRiriMemory2") var pt500CountRiri: Int = 0
    @AppStorage("assaultLilyPt500CzCountRiriMemory2") var pt500CzCountRiri: Int = 0
    @AppStorage("assaultLilyPt500CountYuyuMemory2") var pt500CountYuyu: Int = 0
    @AppStorage("assaultLilyPt500CzCountYuyuMemory2") var pt500CzCountYuyu: Int = 0
    @AppStorage("assaultLilyPt500CountBothMemory2") var pt500CountBoth: Int = 0
    @AppStorage("assaultLilyPt500CzCountBothMemory2") var pt500CzCountBoth: Int = 0
    @AppStorage("assaultLilyRefrainWhite7CountMemory2") var refrainWhite7Count: Int = 0
    @AppStorage("assaultLilyRefrainHitCountMemory2") var refrainHitCount: Int = 0
    @AppStorage("assaultLilyMemoMemory2") var memo = ""
    @AppStorage("assaultLilyDateMemory2") var dateDouble = 0.0
}


class AssaultLilyMemory3: ObservableObject {
    @AppStorage("assaultLilyEyecatchCount1Memory3") var eyecatchCount1: Int = 0
    @AppStorage("assaultLilyEyecatchCount2Memory3") var eyecatchCount2: Int = 0
    @AppStorage("assaultLilyEyecatchCount3Memory3") var eyecatchCount3: Int = 0
    @AppStorage("assaultLilyEyecatchCount4Memory3") var eyecatchCount4: Int = 0
    @AppStorage("assaultLilyEyecatchCount5Memory3") var eyecatchCount5: Int = 0
    @AppStorage("assaultLilyEyecatchCount6Memory3") var eyecatchCount6: Int = 0
    @AppStorage("assaultLilyEyecatchCount7Memory3") var eyecatchCount7: Int = 0
    @AppStorage("assaultLilyEyecatchCount8Memory3") var eyecatchCount8: Int = 0
    @AppStorage("assaultLilyEyecatchCount9Memory3") var eyecatchCount9: Int = 0
    @AppStorage("assaultLilyEyecatchCount10Memory3") var eyecatchCount10: Int = 0
    @AppStorage("assaultLilyEyecatchCountSumMemory3") var eyecatchCountSum: Int = 0
    @AppStorage("assaultLilyPlayGameSumMemory3") var playGameSum: Int = 0
    @AppStorage("assaultLilyFirstHitCountCzMemory3") var firstHitCountCz: Int = 0
    @AppStorage("assaultLilyFirstHitCountBonusMemory3") var firstHitCountBonus: Int = 0
    @AppStorage("assaultLilyFirstHitCountAtMemory3") var firstHitCountAt: Int = 0
    @AppStorage("assaultLilyFirstHitCountSumMemory3") var firstHitCountSum: Int = 0
    @AppStorage("assaultLilyFirstHitInputModeMemory3") var firstHitInputMode: String = "履歴入力"
    @AppStorage("assaultLilyManualNormalGameMemory3") var manualNormalGame: Int = 0
    @AppStorage("assaultLilyManualFirstHitCountCzMemory3") var manualFirstHitCountCz: Int = 0
    @AppStorage("assaultLilyManualFirstHitCountBonusMemory3") var manualFirstHitCountBonus: Int = 0
    @AppStorage("assaultLilyManualFirstHitCountAtMemory3") var manualFirstHitCountAt: Int = 0
    @AppStorage("assaultLilyChanceCount1Memory3") var chanceCount1: Int = 0
    @AppStorage("assaultLilyChanceCount2Memory3") var chanceCount2: Int = 0
    @AppStorage("assaultLilyChanceCountSumMemory3") var chanceCountSum: Int = 0
    @AppStorage("assaultLilyBonusScreenCount1Memory3") var bonusScreenCount1: Int = 0
    @AppStorage("assaultLilyBonusScreenCount2Memory3") var bonusScreenCount2: Int = 0
    @AppStorage("assaultLilyBonusScreenCount3Memory3") var bonusScreenCount3: Int = 0
    @AppStorage("assaultLilyBonusScreenCount4Memory3") var bonusScreenCount4: Int = 0
    @AppStorage("assaultLilyBonusScreenCountSumMemory3") var bonusScreenCountSum: Int = 0
    @AppStorage("assaultLilyScreenCount1Memory3") var screenCount1: Int = 0
    @AppStorage("assaultLilyScreenCount2Memory3") var screenCount2: Int = 0
    @AppStorage("assaultLilyScreenCount3Memory3") var screenCount3: Int = 0
    @AppStorage("assaultLilyScreenCount4Memory3") var screenCount4: Int = 0
    @AppStorage("assaultLilyScreenCount5Memory3") var screenCount5: Int = 0
    @AppStorage("assaultLilyScreenCount6Memory3") var screenCount6: Int = 0
    @AppStorage("assaultLilyScreenCount7Memory3") var screenCount7: Int = 0
    @AppStorage("assaultLilyScreenCount8Memory3") var screenCount8: Int = 0
    @AppStorage("assaultLilyScreenCount9Memory3") var screenCount9: Int = 0
    @AppStorage("assaultLilyScreenCount10Memory3") var screenCount10: Int = 0
    @AppStorage("assaultLilyScreenCountSumMemory3") var screenCountSum: Int = 0
    @AppStorage("assaultLilyEndingCount1Memory3") var endingCount1: Int = 0
    @AppStorage("assaultLilyEndingCount2Memory3") var endingCount2: Int = 0
    @AppStorage("assaultLilyEndingCount3Memory3") var endingCount3: Int = 0
    @AppStorage("assaultLilyEndingCount4Memory3") var endingCount4: Int = 0
    @AppStorage("assaultLilyEndingCount5Memory3") var endingCount5: Int = 0
    @AppStorage("assaultLilyEndingCount6Memory3") var endingCount6: Int = 0
    @AppStorage("assaultLilyEndingCount7Memory3") var endingCount7: Int = 0
    @AppStorage("assaultLilyEndingCount8Memory3") var endingCount8: Int = 0
    @AppStorage("assaultLilyEndingCount9Memory3") var endingCount9: Int = 0
    @AppStorage("assaultLilyEndingCount10Memory3") var endingCount10: Int = 0
    @AppStorage("assaultLilyEndingCount11Memory3") var endingCount11: Int = 0
    @AppStorage("assaultLilyEndingCountSumMemory3") var endingCountSum: Int = 0
    @AppStorage("assaultLilyHistoryGameArrayKeyMemory3") var gameArrayData: Data?
    @AppStorage("assaultLilyHistoryCategoryArrayKeyMemory3") var categoryArrayData: Data?
    @AppStorage("assaultLilyHistoryKindArrayKeyMemory3") var kindArrayData: Data?
    @AppStorage("assaultLilyHistoryAtHitArrayKeyMemory3") var atHitArrayData: Data?
    @AppStorage("assaultLilyPt500CountRiriMemory3") var pt500CountRiri: Int = 0
    @AppStorage("assaultLilyPt500CzCountRiriMemory3") var pt500CzCountRiri: Int = 0
    @AppStorage("assaultLilyPt500CountYuyuMemory3") var pt500CountYuyu: Int = 0
    @AppStorage("assaultLilyPt500CzCountYuyuMemory3") var pt500CzCountYuyu: Int = 0
    @AppStorage("assaultLilyPt500CountBothMemory3") var pt500CountBoth: Int = 0
    @AppStorage("assaultLilyPt500CzCountBothMemory3") var pt500CzCountBoth: Int = 0
    @AppStorage("assaultLilyRefrainWhite7CountMemory3") var refrainWhite7Count: Int = 0
    @AppStorage("assaultLilyRefrainHitCountMemory3") var refrainHitCount: Int = 0
    @AppStorage("assaultLilyMemoMemory3") var memo = ""
    @AppStorage("assaultLilyDateMemory3") var dateDouble = 0.0
}
