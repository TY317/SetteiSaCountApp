//
//  zegapainClass.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import Foundation
import SwiftUI
import Combine

class Zegapain: ObservableObject {
    // -------
    // 通常時
    // -------
    // CZ失敗時のシステム移行（設定1のみ判明）
    let ratioCzFailSystem: [Double] = [25,-1,-1,-1,-1,-1]
    @AppStorage("zegapainCzFailSystemCountMiss") var czFailSystemCountMiss: Int = 0
    @AppStorage("zegapainCzFailSystemCountHit") var czFailSystemCountHit: Int = 0
    @AppStorage("zegapainCzFailSystemCountSum") var czFailSystemCountSum: Int = 0

    func czFailSystemSumFunc() {
        czFailSystemCountSum = czFailSystemCountHit + czFailSystemCountMiss
    }

    func resetNormal() {
        czFailSystemCountMiss = 0
        czFailSystemCountHit = 0
        czFailSystemCountSum = 0
        minusCheck = false
    }

    // --------
    // 初当り
    // --------
    let ratioFirstHitCz: [Double] = [159.4,156.8,150.1,144.9,138.9,136.0]
    let ratioFirstHitBonus: [Double] = [323.9,313.6,296.0,276.8,256.9,248.8]
    let ratioEpisode: [Double] = [28150,18766,18766,9025,7778,6834]   // エピソード直撃（参考情報のみ）
    // 選択肢
    let kindList: [String] = ["覚醒", "覚醒EX", "輪廻の絆", "エピソード", "直撃", "天井", "その他"]
    let czKindList: [String] = ["覚醒", "覚醒EX", "輪廻の絆"]   // CZ回数に数える種類
    let bonusHitList: [String] = ["ハズレ", "当選"]
    // 選択結果
    @AppStorage("zegapainInputGame") var inputGame: Int = 0
    @AppStorage("zegapainSelectedKind") var selectedKind: String = "覚醒"
    @AppStorage("zegapainSelectedBonusHit") var selectedBonusHit: String = "ハズレ"

    // 履歴
    let gameArrayKey: String = "zegapainHistoryGameArrayKey"
    @AppStorage("zegapainHistoryGameArrayKey") var gameArrayData: Data?
    let kindArrayKey: String = "zegapainHistoryKindArrayKey"
    @AppStorage("zegapainHistoryKindArrayKey") var kindArrayData: Data?
    let bonusHitArrayKey: String = "zegapainHistoryBonusHitArrayKey"
    @AppStorage("zegapainHistoryBonusHitArrayKey") var bonusHitArrayData: Data?

    // 履歴からの自動算出結果
    @AppStorage("zegapainPlayGameSum") var playGameSum: Int = 0
    @AppStorage("zegapainFirstHitCountCz") var firstHitCountCz: Int = 0
    @AppStorage("zegapainFirstHitCountBonus") var firstHitCountBonus: Int = 0

    // 入力方式（履歴入力／カウント入力）
    let firstHitInputModeList: [String] = ["履歴入力", "カウント入力"]
    @AppStorage("zegapainFirstHitInputMode") var firstHitInputMode: String = "履歴入力"
    // カウント入力用
    @AppStorage("zegapainManualNormalGame") var manualNormalGame: Int = 0
    @AppStorage("zegapainManualFirstHitCountCz") var manualFirstHitCountCz: Int = 0
    @AppStorage("zegapainManualFirstHitCountBonus") var manualFirstHitCountBonus: Int = 0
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

    func addHistory() {
        arrayIntAddData(arrayData: gameArrayData, addData: inputGame, key: gameArrayKey)
        arrayStringAddData(arrayData: kindArrayData, addData: selectedKind, key: kindArrayKey)
        arrayStringAddData(arrayData: bonusHitArrayData, addData: selectedBonusHit, key: bonusHitArrayKey)
        addRemoveCommon()
    }
    func removeLastHistory() {
        arrayIntRemoveLast(arrayData: gameArrayData, key: gameArrayKey)
        arrayStringRemoveLast(arrayData: kindArrayData, key: kindArrayKey)
        arrayStringRemoveLast(arrayData: bonusHitArrayData, key: bonusHitArrayKey)
        addRemoveCommon()
    }
    func addRemoveCommon() {
        // 通常ゲーム数＝履歴のゲーム数の単純合計
        playGameSum = arrayIntAllDataSum(arrayData: gameArrayData)
        let kindArray = decodeStringArray(from: kindArrayData)
        let bonusHitArray = decodeStringArray(from: bonusHitArrayData)
        firstHitCountCz = kindArray.filter { czKindList.contains($0) }.count
        firstHitCountBonus = bonusHitArray.filter { $0 == bonusHitList[1] }.count
    }

    // エピソードの種類
    @AppStorage("zegapainEpisodeCount1") var episodeCount1: Int = 0
    @AppStorage("zegapainEpisodeCount2") var episodeCount2: Int = 0
    @AppStorage("zegapainEpisodeCount3") var episodeCount3: Int = 0
    @AppStorage("zegapainEpisodeCount4") var episodeCount4: Int = 0
    @AppStorage("zegapainEpisodeCount5") var episodeCount5: Int = 0
    @AppStorage("zegapainEpisodeCount6") var episodeCount6: Int = 0
    @AppStorage("zegapainEpisodeCountSum") var episodeCountSum: Int = 0

    func episodeSumFunc() {
        episodeCountSum = countSum(
            episodeCount1,
            episodeCount2,
            episodeCount3,
            episodeCount4,
            episodeCount5,
            episodeCount6,
        )
    }

    func resetEpisode() {
        episodeCount1 = 0
        episodeCount2 = 0
        episodeCount3 = 0
        episodeCount4 = 0
        episodeCount5 = 0
        episodeCount6 = 0
        episodeCountSum = 0
        minusCheck = false
    }

    func resetFirstHit() {
        arrayIntRemoveAll(arrayData: gameArrayData, key: gameArrayKey)
        arrayStringRemoveAll(arrayData: kindArrayData, key: kindArrayKey)
        arrayStringRemoveAll(arrayData: bonusHitArrayData, key: bonusHitArrayKey)
        addRemoveCommon()
        inputGame = 0
        manualNormalGame = 0
        manualFirstHitCountCz = 0
        manualFirstHitCountBonus = 0
        resetEpisode()
        minusCheck = false
    }

    // --------
    // 終了画面
    // --------
    @AppStorage("zegapainScreenCount1") var screenCount1: Int = 0
    @AppStorage("zegapainScreenCount2") var screenCount2: Int = 0
    @AppStorage("zegapainScreenCount3") var screenCount3: Int = 0
    @AppStorage("zegapainScreenCount4") var screenCount4: Int = 0
    @AppStorage("zegapainScreenCount5") var screenCount5: Int = 0
    @AppStorage("zegapainScreenCount6") var screenCount6: Int = 0
    @AppStorage("zegapainScreenCount7") var screenCount7: Int = 0
    @AppStorage("zegapainScreenCount8") var screenCount8: Int = 0
    @AppStorage("zegapainScreenCount9") var screenCount9: Int = 0
    @AppStorage("zegapainScreenCount10") var screenCount10: Int = 0
    @AppStorage("zegapainScreenCountSum") var screenCountSum: Int = 0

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

    // -----------
    // 共通
    // -----------
    let machineName: String = "ゼーガペイン"
    @AppStorage("zegapainMinusCheck") var minusCheck: Bool = false
    @AppStorage("zegapainSelectedMemory") var selectedMemory = "メモリー1"

    func resetAll() {
        resetNormal()
        resetFirstHit()
        resetScreen()
    }
}


class ZegapainMemory1: ObservableObject {
    @AppStorage("zegapainCzFailSystemCountMissMemory1") var czFailSystemCountMiss: Int = 0
    @AppStorage("zegapainCzFailSystemCountHitMemory1") var czFailSystemCountHit: Int = 0
    @AppStorage("zegapainCzFailSystemCountSumMemory1") var czFailSystemCountSum: Int = 0
    @AppStorage("zegapainHistoryGameArrayKeyMemory1") var gameArrayData: Data?
    @AppStorage("zegapainHistoryKindArrayKeyMemory1") var kindArrayData: Data?
    @AppStorage("zegapainHistoryBonusHitArrayKeyMemory1") var bonusHitArrayData: Data?
    @AppStorage("zegapainPlayGameSumMemory1") var playGameSum: Int = 0
    @AppStorage("zegapainFirstHitCountCzMemory1") var firstHitCountCz: Int = 0
    @AppStorage("zegapainFirstHitCountBonusMemory1") var firstHitCountBonus: Int = 0
    @AppStorage("zegapainFirstHitInputModeMemory1") var firstHitInputMode: String = "履歴入力"
    @AppStorage("zegapainManualNormalGameMemory1") var manualNormalGame: Int = 0
    @AppStorage("zegapainManualFirstHitCountCzMemory1") var manualFirstHitCountCz: Int = 0
    @AppStorage("zegapainManualFirstHitCountBonusMemory1") var manualFirstHitCountBonus: Int = 0
    @AppStorage("zegapainEpisodeCount1Memory1") var episodeCount1: Int = 0
    @AppStorage("zegapainEpisodeCount2Memory1") var episodeCount2: Int = 0
    @AppStorage("zegapainEpisodeCount3Memory1") var episodeCount3: Int = 0
    @AppStorage("zegapainEpisodeCount4Memory1") var episodeCount4: Int = 0
    @AppStorage("zegapainEpisodeCount5Memory1") var episodeCount5: Int = 0
    @AppStorage("zegapainEpisodeCount6Memory1") var episodeCount6: Int = 0
    @AppStorage("zegapainEpisodeCountSumMemory1") var episodeCountSum: Int = 0
    @AppStorage("zegapainScreenCount1Memory1") var screenCount1: Int = 0
    @AppStorage("zegapainScreenCount2Memory1") var screenCount2: Int = 0
    @AppStorage("zegapainScreenCount3Memory1") var screenCount3: Int = 0
    @AppStorage("zegapainScreenCount4Memory1") var screenCount4: Int = 0
    @AppStorage("zegapainScreenCount5Memory1") var screenCount5: Int = 0
    @AppStorage("zegapainScreenCount6Memory1") var screenCount6: Int = 0
    @AppStorage("zegapainScreenCount7Memory1") var screenCount7: Int = 0
    @AppStorage("zegapainScreenCount8Memory1") var screenCount8: Int = 0
    @AppStorage("zegapainScreenCount9Memory1") var screenCount9: Int = 0
    @AppStorage("zegapainScreenCount10Memory1") var screenCount10: Int = 0
    @AppStorage("zegapainScreenCountSumMemory1") var screenCountSum: Int = 0
    @AppStorage("zegapainMemoMemory1") var memo = ""
    @AppStorage("zegapainDateMemory1") var dateDouble = 0.0
}


class ZegapainMemory2: ObservableObject {
    @AppStorage("zegapainCzFailSystemCountMissMemory2") var czFailSystemCountMiss: Int = 0
    @AppStorage("zegapainCzFailSystemCountHitMemory2") var czFailSystemCountHit: Int = 0
    @AppStorage("zegapainCzFailSystemCountSumMemory2") var czFailSystemCountSum: Int = 0
    @AppStorage("zegapainHistoryGameArrayKeyMemory2") var gameArrayData: Data?
    @AppStorage("zegapainHistoryKindArrayKeyMemory2") var kindArrayData: Data?
    @AppStorage("zegapainHistoryBonusHitArrayKeyMemory2") var bonusHitArrayData: Data?
    @AppStorage("zegapainPlayGameSumMemory2") var playGameSum: Int = 0
    @AppStorage("zegapainFirstHitCountCzMemory2") var firstHitCountCz: Int = 0
    @AppStorage("zegapainFirstHitCountBonusMemory2") var firstHitCountBonus: Int = 0
    @AppStorage("zegapainFirstHitInputModeMemory2") var firstHitInputMode: String = "履歴入力"
    @AppStorage("zegapainManualNormalGameMemory2") var manualNormalGame: Int = 0
    @AppStorage("zegapainManualFirstHitCountCzMemory2") var manualFirstHitCountCz: Int = 0
    @AppStorage("zegapainManualFirstHitCountBonusMemory2") var manualFirstHitCountBonus: Int = 0
    @AppStorage("zegapainEpisodeCount1Memory2") var episodeCount1: Int = 0
    @AppStorage("zegapainEpisodeCount2Memory2") var episodeCount2: Int = 0
    @AppStorage("zegapainEpisodeCount3Memory2") var episodeCount3: Int = 0
    @AppStorage("zegapainEpisodeCount4Memory2") var episodeCount4: Int = 0
    @AppStorage("zegapainEpisodeCount5Memory2") var episodeCount5: Int = 0
    @AppStorage("zegapainEpisodeCount6Memory2") var episodeCount6: Int = 0
    @AppStorage("zegapainEpisodeCountSumMemory2") var episodeCountSum: Int = 0
    @AppStorage("zegapainScreenCount1Memory2") var screenCount1: Int = 0
    @AppStorage("zegapainScreenCount2Memory2") var screenCount2: Int = 0
    @AppStorage("zegapainScreenCount3Memory2") var screenCount3: Int = 0
    @AppStorage("zegapainScreenCount4Memory2") var screenCount4: Int = 0
    @AppStorage("zegapainScreenCount5Memory2") var screenCount5: Int = 0
    @AppStorage("zegapainScreenCount6Memory2") var screenCount6: Int = 0
    @AppStorage("zegapainScreenCount7Memory2") var screenCount7: Int = 0
    @AppStorage("zegapainScreenCount8Memory2") var screenCount8: Int = 0
    @AppStorage("zegapainScreenCount9Memory2") var screenCount9: Int = 0
    @AppStorage("zegapainScreenCount10Memory2") var screenCount10: Int = 0
    @AppStorage("zegapainScreenCountSumMemory2") var screenCountSum: Int = 0
    @AppStorage("zegapainMemoMemory2") var memo = ""
    @AppStorage("zegapainDateMemory2") var dateDouble = 0.0
}


class ZegapainMemory3: ObservableObject {
    @AppStorage("zegapainCzFailSystemCountMissMemory3") var czFailSystemCountMiss: Int = 0
    @AppStorage("zegapainCzFailSystemCountHitMemory3") var czFailSystemCountHit: Int = 0
    @AppStorage("zegapainCzFailSystemCountSumMemory3") var czFailSystemCountSum: Int = 0
    @AppStorage("zegapainHistoryGameArrayKeyMemory3") var gameArrayData: Data?
    @AppStorage("zegapainHistoryKindArrayKeyMemory3") var kindArrayData: Data?
    @AppStorage("zegapainHistoryBonusHitArrayKeyMemory3") var bonusHitArrayData: Data?
    @AppStorage("zegapainPlayGameSumMemory3") var playGameSum: Int = 0
    @AppStorage("zegapainFirstHitCountCzMemory3") var firstHitCountCz: Int = 0
    @AppStorage("zegapainFirstHitCountBonusMemory3") var firstHitCountBonus: Int = 0
    @AppStorage("zegapainFirstHitInputModeMemory3") var firstHitInputMode: String = "履歴入力"
    @AppStorage("zegapainManualNormalGameMemory3") var manualNormalGame: Int = 0
    @AppStorage("zegapainManualFirstHitCountCzMemory3") var manualFirstHitCountCz: Int = 0
    @AppStorage("zegapainManualFirstHitCountBonusMemory3") var manualFirstHitCountBonus: Int = 0
    @AppStorage("zegapainEpisodeCount1Memory3") var episodeCount1: Int = 0
    @AppStorage("zegapainEpisodeCount2Memory3") var episodeCount2: Int = 0
    @AppStorage("zegapainEpisodeCount3Memory3") var episodeCount3: Int = 0
    @AppStorage("zegapainEpisodeCount4Memory3") var episodeCount4: Int = 0
    @AppStorage("zegapainEpisodeCount5Memory3") var episodeCount5: Int = 0
    @AppStorage("zegapainEpisodeCount6Memory3") var episodeCount6: Int = 0
    @AppStorage("zegapainEpisodeCountSumMemory3") var episodeCountSum: Int = 0
    @AppStorage("zegapainScreenCount1Memory3") var screenCount1: Int = 0
    @AppStorage("zegapainScreenCount2Memory3") var screenCount2: Int = 0
    @AppStorage("zegapainScreenCount3Memory3") var screenCount3: Int = 0
    @AppStorage("zegapainScreenCount4Memory3") var screenCount4: Int = 0
    @AppStorage("zegapainScreenCount5Memory3") var screenCount5: Int = 0
    @AppStorage("zegapainScreenCount6Memory3") var screenCount6: Int = 0
    @AppStorage("zegapainScreenCount7Memory3") var screenCount7: Int = 0
    @AppStorage("zegapainScreenCount8Memory3") var screenCount8: Int = 0
    @AppStorage("zegapainScreenCount9Memory3") var screenCount9: Int = 0
    @AppStorage("zegapainScreenCount10Memory3") var screenCount10: Int = 0
    @AppStorage("zegapainScreenCountSumMemory3") var screenCountSum: Int = 0
    @AppStorage("zegapainMemoMemory3") var memo = ""
    @AppStorage("zegapainDateMemory3") var dateDouble = 0.0
}
