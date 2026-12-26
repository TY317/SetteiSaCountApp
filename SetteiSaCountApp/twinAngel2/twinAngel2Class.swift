//
//  twinAngel2Class.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import Foundation
import SwiftUI
import Combine

class TwinAngel2: ObservableObject {
    // -------
    // 通常時
    // -------
    let ratioKoyakuKaban: [Double] = [71.6,70.6,69.6,68.6,67.6,66.6]
    let ratioKoyakuCherry: [Double] = [83.6,81.2,79.0,75.2,73.3,71.5]
    let ratioKoyakuSum: [Double] = [38.6,37.8,37.0,35.9,35.2,34.5]
    let ratioChofukuCherry: [Double] = [12.5,-1,-1,-1,-1,-1]   // 設定1のみ判明
    @AppStorage("twinAngel2NormalGame") var normalGame: Int = 0   // 通常時・初当りページ共通のゲーム数
    @AppStorage("twinAngel2KoyakuCountKaban") var koyakuCountKaban: Int = 0
    @AppStorage("twinAngel2KoyakuCountCherry") var koyakuCountCherry: Int = 0
    @AppStorage("twinAngel2ChofukuCountCherry") var chofukuCountCherry: Int = 0

    func resetNormal() {
        normalGame = 0
        koyakuCountKaban = 0
        koyakuCountCherry = 0
        chofukuCountCherry = 0
        minusCheck = false
    }

    // --------
    // 初当り
    // --------
    // カウント用の4種類（同色BB・異色BBは赤と青の公表値を合算して算出）
    let ratioFirstHitSbb: [Double] = [3276.8,3120.8,2978.9,2849.4,2730.7,2621.4]
    let ratioFirstHitSameBb: [Double] = [819.2,799.2,780.2,762.0,744.8,728.2]
    let ratioFirstHitDiffBb: [Double] = [468.1,461.5,455.1,436.9,431.1,425.6]
    let ratioFirstHitMb: [Double] = [448.9,436.9,425.6,344.9,337.8,331.0]
    // ボーナスごとの詳細
    let ratioFirstHitRedSameBb: [Double] = [1638.4,1598.4,1560.4,1524.1,1489.5,1456.4]
    let ratioFirstHitBlueSameBb: [Double] = [1638.4,1598.4,1560.4,1524.1,1489.5,1456.4]
    let ratioFirstHitRedDiffBb: [Double] = [1213.6,1191.6,1170.3,1110.8,1092.3,1074.4]
    let ratioFirstHitBlueDiffBb: [Double] = [762.0,753.3,744.7,720.2,712.3,704.7]
    let ratioFirstHitRedMb: [Double] = [897.8,873.8,851.1,689.9,675.6,662.0]
    let ratioFirstHitBlueMb: [Double] = [897.8,873.8,851.1,689.9,675.6,662.0]
    // データ表示器上のボーナス確率
    let ratioFirstHitDataCounter: [Double] = [178.1,174.4,170.9,155.2,152.7,150.1]
    // 特殊ボーナスへの昇格率
    let ratioRiseLoli: [Double] = [1.6,1.6,2.3,2.3,2.3,3.1]
    let ratioRiseSuperMb: [Double] = [0.4,0.8,0.8,0.8,2.3,3.1]
    @AppStorage("twinAngel2FirstHitCountSbb") var firstHitCountSbb: Int = 0
    @AppStorage("twinAngel2FirstHitCountSameBb") var firstHitCountSameBb: Int = 0
    @AppStorage("twinAngel2FirstHitCountDiffBb") var firstHitCountDiffBb: Int = 0
    @AppStorage("twinAngel2FirstHitCountMb") var firstHitCountMb: Int = 0
    @AppStorage("twinAngel2RiseCountLoli") var riseCountLoli: Int = 0
    @AppStorage("twinAngel2RiseCountSuperMb") var riseCountSuperMb: Int = 0

    func resetFirstHit() {
        normalGame = 0
        firstHitCountSbb = 0
        firstHitCountSameBb = 0
        firstHitCountDiffBb = 0
        firstHitCountMb = 0
        riseCountLoli = 0
        riseCountSuperMb = 0
        minusCheck = false
    }

    // --------
    // ボーナス確定画面
    // --------
    @AppStorage("twinAngel2ScreenCount1") var screenCount1: Int = 0   // 右記以外（両モード共通）
    @AppStorage("twinAngel2ScreenCount2") var screenCount2: Int = 0
    @AppStorage("twinAngel2ScreenCount3") var screenCount3: Int = 0
    @AppStorage("twinAngel2ScreenCount4") var screenCount4: Int = 0
    @AppStorage("twinAngel2ScreenCount5") var screenCount5: Int = 0
    @AppStorage("twinAngel2ScreenCount6") var screenCount6: Int = 0
    @AppStorage("twinAngel2ScreenCount7") var screenCount7: Int = 0
    @AppStorage("twinAngel2ScreenCountSum") var screenCountSum: Int = 0

    func screenSumFunc() {
        screenCountSum = countSum(
            screenCount1,
            screenCount2,
            screenCount3,
            screenCount4,
            screenCount5,
            screenCount6,
            screenCount7,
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
        screenCountSum = 0
        minusCheck = false
    }

    // --------
    // MB中 カカベボイス
    // --------
    @AppStorage("twinAngel2MbVoiceCount1") var mbVoiceCount1: Int = 0
    @AppStorage("twinAngel2MbVoiceCount2") var mbVoiceCount2: Int = 0
    @AppStorage("twinAngel2MbVoiceCount3") var mbVoiceCount3: Int = 0
    @AppStorage("twinAngel2MbVoiceCount4") var mbVoiceCount4: Int = 0
    @AppStorage("twinAngel2MbVoiceCount5") var mbVoiceCount5: Int = 0
    @AppStorage("twinAngel2MbVoiceCountSum") var mbVoiceCountSum: Int = 0

    func mbVoiceSumFunc() {
        mbVoiceCountSum = countSum(
            mbVoiceCount1,
            mbVoiceCount2,
            mbVoiceCount3,
            mbVoiceCount4,
            mbVoiceCount5,
        )
    }

    func resetMbVoice() {
        mbVoiceCount1 = 0
        mbVoiceCount2 = 0
        mbVoiceCount3 = 0
        mbVoiceCount4 = 0
        mbVoiceCount5 = 0
        mbVoiceCountSum = 0
        minusCheck = false
    }

    // --------
    // ボーナス終了後のボイス（全モード・全キャラ共通）
    // --------
    @AppStorage("twinAngel2VoiceCount1") var voiceCount1: Int = 0
    @AppStorage("twinAngel2VoiceCount2") var voiceCount2: Int = 0
    @AppStorage("twinAngel2VoiceCount3") var voiceCount3: Int = 0
    @AppStorage("twinAngel2VoiceCount4") var voiceCount4: Int = 0
    @AppStorage("twinAngel2VoiceCountSum") var voiceCountSum: Int = 0

    func voiceSumFunc() {
        voiceCountSum = countSum(
            voiceCount1,
            voiceCount2,
            voiceCount3,
            voiceCount4,
        )
    }

    func resetVoice() {
        voiceCount1 = 0
        voiceCount2 = 0
        voiceCount3 = 0
        voiceCount4 = 0
        voiceCountSum = 0
        minusCheck = false
    }

    // --------
    // ART中
    // --------
    let ratioArtHazure: [Double] = [16384,-1,-1,-1,-1,-1]   // 設定1のみ判明

    // -----------
    // 共通
    // -----------
    let machineName: String = "快盗天使ツインエンジェル2"
    @AppStorage("twinAngel2MinusCheck") var minusCheck: Bool = false
    @AppStorage("twinAngel2SelectedMemory") var selectedMemory = "メモリー1"

    func resetAll() {
        resetNormal()
        resetFirstHit()
        resetScreen()
        resetMbVoice()
        resetVoice()
    }
}


class TwinAngel2Memory1: ObservableObject {
    @AppStorage("twinAngel2NormalGameMemory1") var normalGame: Int = 0
    @AppStorage("twinAngel2KoyakuCountKabanMemory1") var koyakuCountKaban: Int = 0
    @AppStorage("twinAngel2KoyakuCountCherryMemory1") var koyakuCountCherry: Int = 0
    @AppStorage("twinAngel2ChofukuCountCherryMemory1") var chofukuCountCherry: Int = 0
    @AppStorage("twinAngel2FirstHitCountSbbMemory1") var firstHitCountSbb: Int = 0
    @AppStorage("twinAngel2FirstHitCountSameBbMemory1") var firstHitCountSameBb: Int = 0
    @AppStorage("twinAngel2FirstHitCountDiffBbMemory1") var firstHitCountDiffBb: Int = 0
    @AppStorage("twinAngel2FirstHitCountMbMemory1") var firstHitCountMb: Int = 0
    @AppStorage("twinAngel2RiseCountLoliMemory1") var riseCountLoli: Int = 0
    @AppStorage("twinAngel2RiseCountSuperMbMemory1") var riseCountSuperMb: Int = 0
    @AppStorage("twinAngel2ScreenCount1Memory1") var screenCount1: Int = 0
    @AppStorage("twinAngel2ScreenCount2Memory1") var screenCount2: Int = 0
    @AppStorage("twinAngel2ScreenCount3Memory1") var screenCount3: Int = 0
    @AppStorage("twinAngel2ScreenCount4Memory1") var screenCount4: Int = 0
    @AppStorage("twinAngel2ScreenCount5Memory1") var screenCount5: Int = 0
    @AppStorage("twinAngel2ScreenCount6Memory1") var screenCount6: Int = 0
    @AppStorage("twinAngel2ScreenCount7Memory1") var screenCount7: Int = 0
    @AppStorage("twinAngel2ScreenCountSumMemory1") var screenCountSum: Int = 0
    @AppStorage("twinAngel2MbVoiceCount1Memory1") var mbVoiceCount1: Int = 0
    @AppStorage("twinAngel2MbVoiceCount2Memory1") var mbVoiceCount2: Int = 0
    @AppStorage("twinAngel2MbVoiceCount3Memory1") var mbVoiceCount3: Int = 0
    @AppStorage("twinAngel2MbVoiceCount4Memory1") var mbVoiceCount4: Int = 0
    @AppStorage("twinAngel2MbVoiceCount5Memory1") var mbVoiceCount5: Int = 0
    @AppStorage("twinAngel2MbVoiceCountSumMemory1") var mbVoiceCountSum: Int = 0
    @AppStorage("twinAngel2VoiceCount1Memory1") var voiceCount1: Int = 0
    @AppStorage("twinAngel2VoiceCount2Memory1") var voiceCount2: Int = 0
    @AppStorage("twinAngel2VoiceCount3Memory1") var voiceCount3: Int = 0
    @AppStorage("twinAngel2VoiceCount4Memory1") var voiceCount4: Int = 0
    @AppStorage("twinAngel2VoiceCountSumMemory1") var voiceCountSum: Int = 0
    @AppStorage("twinAngel2MemoMemory1") var memo = ""
    @AppStorage("twinAngel2DateMemory1") var dateDouble = 0.0
}


class TwinAngel2Memory2: ObservableObject {
    @AppStorage("twinAngel2NormalGameMemory2") var normalGame: Int = 0
    @AppStorage("twinAngel2KoyakuCountKabanMemory2") var koyakuCountKaban: Int = 0
    @AppStorage("twinAngel2KoyakuCountCherryMemory2") var koyakuCountCherry: Int = 0
    @AppStorage("twinAngel2ChofukuCountCherryMemory2") var chofukuCountCherry: Int = 0
    @AppStorage("twinAngel2FirstHitCountSbbMemory2") var firstHitCountSbb: Int = 0
    @AppStorage("twinAngel2FirstHitCountSameBbMemory2") var firstHitCountSameBb: Int = 0
    @AppStorage("twinAngel2FirstHitCountDiffBbMemory2") var firstHitCountDiffBb: Int = 0
    @AppStorage("twinAngel2FirstHitCountMbMemory2") var firstHitCountMb: Int = 0
    @AppStorage("twinAngel2RiseCountLoliMemory2") var riseCountLoli: Int = 0
    @AppStorage("twinAngel2RiseCountSuperMbMemory2") var riseCountSuperMb: Int = 0
    @AppStorage("twinAngel2ScreenCount1Memory2") var screenCount1: Int = 0
    @AppStorage("twinAngel2ScreenCount2Memory2") var screenCount2: Int = 0
    @AppStorage("twinAngel2ScreenCount3Memory2") var screenCount3: Int = 0
    @AppStorage("twinAngel2ScreenCount4Memory2") var screenCount4: Int = 0
    @AppStorage("twinAngel2ScreenCount5Memory2") var screenCount5: Int = 0
    @AppStorage("twinAngel2ScreenCount6Memory2") var screenCount6: Int = 0
    @AppStorage("twinAngel2ScreenCount7Memory2") var screenCount7: Int = 0
    @AppStorage("twinAngel2ScreenCountSumMemory2") var screenCountSum: Int = 0
    @AppStorage("twinAngel2MbVoiceCount1Memory2") var mbVoiceCount1: Int = 0
    @AppStorage("twinAngel2MbVoiceCount2Memory2") var mbVoiceCount2: Int = 0
    @AppStorage("twinAngel2MbVoiceCount3Memory2") var mbVoiceCount3: Int = 0
    @AppStorage("twinAngel2MbVoiceCount4Memory2") var mbVoiceCount4: Int = 0
    @AppStorage("twinAngel2MbVoiceCount5Memory2") var mbVoiceCount5: Int = 0
    @AppStorage("twinAngel2MbVoiceCountSumMemory2") var mbVoiceCountSum: Int = 0
    @AppStorage("twinAngel2VoiceCount1Memory2") var voiceCount1: Int = 0
    @AppStorage("twinAngel2VoiceCount2Memory2") var voiceCount2: Int = 0
    @AppStorage("twinAngel2VoiceCount3Memory2") var voiceCount3: Int = 0
    @AppStorage("twinAngel2VoiceCount4Memory2") var voiceCount4: Int = 0
    @AppStorage("twinAngel2VoiceCountSumMemory2") var voiceCountSum: Int = 0
    @AppStorage("twinAngel2MemoMemory2") var memo = ""
    @AppStorage("twinAngel2DateMemory2") var dateDouble = 0.0
}


class TwinAngel2Memory3: ObservableObject {
    @AppStorage("twinAngel2NormalGameMemory3") var normalGame: Int = 0
    @AppStorage("twinAngel2KoyakuCountKabanMemory3") var koyakuCountKaban: Int = 0
    @AppStorage("twinAngel2KoyakuCountCherryMemory3") var koyakuCountCherry: Int = 0
    @AppStorage("twinAngel2ChofukuCountCherryMemory3") var chofukuCountCherry: Int = 0
    @AppStorage("twinAngel2FirstHitCountSbbMemory3") var firstHitCountSbb: Int = 0
    @AppStorage("twinAngel2FirstHitCountSameBbMemory3") var firstHitCountSameBb: Int = 0
    @AppStorage("twinAngel2FirstHitCountDiffBbMemory3") var firstHitCountDiffBb: Int = 0
    @AppStorage("twinAngel2FirstHitCountMbMemory3") var firstHitCountMb: Int = 0
    @AppStorage("twinAngel2RiseCountLoliMemory3") var riseCountLoli: Int = 0
    @AppStorage("twinAngel2RiseCountSuperMbMemory3") var riseCountSuperMb: Int = 0
    @AppStorage("twinAngel2ScreenCount1Memory3") var screenCount1: Int = 0
    @AppStorage("twinAngel2ScreenCount2Memory3") var screenCount2: Int = 0
    @AppStorage("twinAngel2ScreenCount3Memory3") var screenCount3: Int = 0
    @AppStorage("twinAngel2ScreenCount4Memory3") var screenCount4: Int = 0
    @AppStorage("twinAngel2ScreenCount5Memory3") var screenCount5: Int = 0
    @AppStorage("twinAngel2ScreenCount6Memory3") var screenCount6: Int = 0
    @AppStorage("twinAngel2ScreenCount7Memory3") var screenCount7: Int = 0
    @AppStorage("twinAngel2ScreenCountSumMemory3") var screenCountSum: Int = 0
    @AppStorage("twinAngel2MbVoiceCount1Memory3") var mbVoiceCount1: Int = 0
    @AppStorage("twinAngel2MbVoiceCount2Memory3") var mbVoiceCount2: Int = 0
    @AppStorage("twinAngel2MbVoiceCount3Memory3") var mbVoiceCount3: Int = 0
    @AppStorage("twinAngel2MbVoiceCount4Memory3") var mbVoiceCount4: Int = 0
    @AppStorage("twinAngel2MbVoiceCount5Memory3") var mbVoiceCount5: Int = 0
    @AppStorage("twinAngel2MbVoiceCountSumMemory3") var mbVoiceCountSum: Int = 0
    @AppStorage("twinAngel2VoiceCount1Memory3") var voiceCount1: Int = 0
    @AppStorage("twinAngel2VoiceCount2Memory3") var voiceCount2: Int = 0
    @AppStorage("twinAngel2VoiceCount3Memory3") var voiceCount3: Int = 0
    @AppStorage("twinAngel2VoiceCount4Memory3") var voiceCount4: Int = 0
    @AppStorage("twinAngel2VoiceCountSumMemory3") var voiceCountSum: Int = 0
    @AppStorage("twinAngel2MemoMemory3") var memo = ""
    @AppStorage("twinAngel2DateMemory3") var dateDouble = 0.0
}
