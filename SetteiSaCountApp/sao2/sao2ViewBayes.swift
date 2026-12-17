//
//  sao2ViewBayes.swift
//  SetteiSaCountApp
//
//  Created by 横田徹 on 2026/05/30.
//

import SwiftUI

struct sao2ViewBayes: View {
    @ObservedObject var sao2: Sao2
    
    // 機種ごとに見直し
    let settingList: [Int] = [1,2,3,4,5,6]   // その機種の設定段階
    let payoutList: [Double] = [97.6, 98.8, 100.2, 105.3, 110.4, 114.9]
    @State var lowSuikaHitEnable: Bool = true
    @State var lowKyoCherryHitEnable: Bool = true
    @State var highKyoCherryHitEnable: Bool = true
    @State var kyoChanceBEnable: Bool = true
    @State var ggoKiritoEnable: Bool = true
    @State var czGyakutenEnable: Bool = true
    @State var czItemGetEnable: Bool = true
    @State var czKettouGetEnable: Bool = true
    @State var firstHitCzEnable: Bool = true
    @State var firstHitAtEnable: Bool = true
    @State var screenEnable: Bool = true
    @State var endingEnable: Bool = true
    @State var mothersEnable: Bool = true
    @State var startStageEnable: Bool = true
    @State var deathGunEnable: Bool = true
    @State var zekkenEnable: Bool = true
    @State var atSetContinueEnable: Bool = true

    
    // 全機種共通
    @EnvironmentObject var common: commonVar
    @ObservedObject var bayes: Bayes   // BayesClassのインスタンス
    @ObservedObject var viewModel: InterstitialViewModel   // 広告クラスのインスタンス
    @State var guessCustom1: [Int] = []   // カスタム配分1用の入れ物
    @State var guessCustom2: [Int] = []   // カスタム配分2用の入れ物
    @State var guessCustom3: [Int] = []   // カスタム配分3用の入れ物
    @State var resultGuess: [Double] = []   // 計算結果の入れ物
    @State var isShowResult: Bool = false   // 結果シートの表示トリガー
    @State var over2Check: Bool = false   // 2以上濃厚
    @State var over3Check: Bool = false   // 3以上濃厚
    @State var over4Check: Bool = false   // 4以上濃厚
    @State var over5Check: Bool = false   // 5以上濃厚
    @State var over6Check: Bool = false   // 6以上濃厚
    @State var selectedBeforeGuessPattern: String = "デフォルト"
    var body: some View {
        List {
            // //// STEP1
            bayesSubStep1Section(
                bayes: bayes,
                settingList: self.settingList,
                guessCustom1: self.$guessCustom1,
                guessCustom2: self.$guessCustom2,
                guessCustom3: self.$guessCustom3,
                selectedBeforeGuessPattern: self.$selectedBeforeGuessPattern,
            )
            
            // //// STEP2
            bayesSubStep2Section {
                // 初当り確率
                unitToggleWithQuestion(enable: self.$lowSuikaHitEnable, title: "低確 🍉からのシューティングチャージ当選率")
                unitToggleWithQuestion(enable: self.$lowKyoCherryHitEnable, title: "低確 強🍒からのCZ当選率")
                unitToggleWithQuestion(enable: self.$highKyoCherryHitEnable, title: "高確 強🍒からのCZ当選率")
                unitToggleWithQuestion(enable: self.$kyoChanceBEnable, title: "強チャンス目B確率")
                unitToggleWithQuestion(enable: self.$ggoKiritoEnable, title: "GGOモード キリトモード移行率")
                unitToggleWithQuestion(enable: self.$czGyakutenEnable, title: "CZ前半パートでの逆転当選率")
                unitToggleWithQuestion(enable: self.$czItemGetEnable, title: "CZ失敗時のアイテム獲得率")
//                unitToggleWithQuestion(enable: self.$czKettouGetEnable, title: "CZ失敗時の曠野の決闘 突入率")
                // 初当り確率
                unitToggleWithQuestion(enable: self.$firstHitCzEnable, title: "CZ初当り確率")
                // 初当り確率
                unitToggleWithQuestion(enable: self.$firstHitAtEnable, title: "AT初当り確率")

                // AT開始時のステージ
                unitToggleWithQuestion(enable: self.$startStageEnable, title: "AT開始時のステージ")
                unitToggleWithQuestion(enable: self.$deathGunEnable, title: "デスガン選択率")
                unitToggleWithQuestion(enable: self.$zekkenEnable, title: "絶剣の選択率")
                unitToggleWithQuestion(enable: self.$atSetContinueEnable, title: "AT終了時のセット継続率")
                // 終了画面
                unitToggleWithQuestion(enable: self.$screenEnable, title: "終了画面") {
                    unitExView5body2image(
                        title: "終了画面",
                        textBody1: "・確定系のみ反映させます"
                    )
                }
                // エンディング中ミニキャラ
                unitToggleWithQuestion(enable: self.$endingEnable, title: "ミニキャラ示唆") {
                    unitExView5body2image(
                        title: "ミニキャラ示唆",
                        textBody1: "・確定系のみ反映させます"
                    )
                }
                // コパンダトロフィー
                DisclosureGroup("コパンダトロフィー") {
                    unitToggleWithQuestion(enable: self.$over2Check, title: "銅")
                    unitToggleWithQuestion(enable: self.$over3Check, title: "銀")
                    unitToggleWithQuestion(enable: self.$over4Check, title: "金")
                    unitToggleWithQuestion(enable: self.$over5Check, title: "イナズマ柄")
                    unitToggleWithQuestion(enable: self.$over6Check, title: "虹")
                }
            }
            
            // //// STEP3
            bayesSubStep3Section(viewModel: viewModel) {
                self.resultGuess = bayesRatio()
            }
        }
        // //// バッジのリセット
        .resetBadgeOnAppear($common.sao2MenuBayesBadge)
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: sao2.machineName,
                screenClass: screenClass
            )
        }
        .navigationTitle("設定期待値")
        .navigationBarTitleDisplayMode(.inline)
        // //// 画面表示時の処理
        .bayesOnAppear(
            bayes: bayes,
            viewModel: viewModel,
            settingList: self.settingList,
            guessCustom1: self.$guessCustom1,
            guessCustom2: self.$guessCustom2,
            guessCustom3: self.$guessCustom3
        )
        // //// 計算結果シートの表示発火処理
        .onChange(of: viewModel.isAdDismissed) {
            if viewModel.isAdDismissed {
                self.isShowResult = true
            }
        }
        .sheet(isPresented: self.$isShowResult) {
            bayesResultView(
                settingList: self.settingList,
                resultGuess: self.resultGuess,
                payoutList: self.payoutList,
            )
                .presentationDetents([.large])
        }
        // //// ツールバー
        .toolbar {
            ToolbarItem(placement: .automatic) {
                unitToolbarButtonCustomSheet(
                    settingList: self.settingList,
                    bayes: bayes,
                    guessCustom1: self.$guessCustom1,
                    guessCustom2: self.$guessCustom2,
                    guessCustom3: self.$guessCustom3,
                    selectedBeforeGuessPattern: self.$selectedBeforeGuessPattern,
                )
            }
            ToolbarItem(placement: .automatic) {
                bayesInfoButtonBayes()
            }
        }
    }
    // //// 事後確率の算出
    private func bayesRatio() -> [Double] {
        // 低確スイカからのシューティングチャージ当選率
        var logPostLowSuikaHit: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.lowSuikaHitEnable {
            logPostLowSuikaHit = logPostPercentBino(
                ratio: sao2.ratioLowSuikaShooting,
                Count: sao2.lowSuikaCountShootingHit,
                bigNumber: sao2.lowSuikaCount
            )
        }
        
        // 低確強チェリーからのCZ当選率
        var logPostLowStrongCherryHit: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.lowKyoCherryHitEnable {
            logPostLowStrongCherryHit = logPostPercentBino(
                ratio: sao2.ratioKyoCherryCz,
                Count: sao2.kyoCherryCountCzHit,
                bigNumber: sao2.kyoCherryCount
            )
        }
        
        // 高確強チェリーからのCZ当選率
        var logPostHighStrongCherryHit: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.highKyoCherryHitEnable {
            logPostHighStrongCherryHit = logPostPercentBino(
                ratio: sao2.ratioHighKyoCherryCz,
                Count: sao2.highKyoCherryCountCzHit,
                bigNumber: sao2.highKyoCherryCount
            )
        }
        
        // CZ前半パートでの逆転当選率
        var logPostCzGyakuten: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.czGyakutenEnable {
            logPostCzGyakuten = logPostPercentBino(
                ratio: sao2.ratioCzGyakuten,
                Count: sao2.czGyakutenCountHit,
                bigNumber: sao2.czGyakutenCountSum
            )
        }
        
        // CZ失敗時のアイテム獲得率
        var logPostCzFailItem: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.czItemGetEnable {
            logPostCzFailItem = logPostPercentBino(
                ratio: sao2.ratioCzItemGet,
                Count: sao2.czItemCountHit,
                bigNumber: sao2.czItemCountSum
            )
        }
        
        // CZ失敗時の決闘突入率
//        var logPostCzFailKettou: [Double] = [Double](repeating: 0, count: self.settingList.count)
//        if self.czKettouGetEnable {
//            logPostCzFailKettou = logPostPercentBino(
//                ratio: sao2.ratioCzKettouGet,
//                Count: sao2.czKettouCountHit,
//                bigNumber: sao2.czKettouCountSum
//            )
//        }
        
        // 強チャンス目B確率
        var logPostKyoChanceB: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.kyoChanceBEnable {
            logPostKyoChanceB = logPostDenoBino(
                ratio: sao2.ratioKyoChanceB,
                Count: sao2.kyoChanceBCount,
                bigNumber: sao2.gameNumberPlay
            )
        }

        // GGOモード キリトモード移行率
        var logPostGgoKirito: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.ggoKiritoEnable {
            logPostGgoKirito = logPostPercentBino(
                ratio: sao2.ratioGgoKirito,
                Count: sao2.ggoKiritoCountHit,
                bigNumber: sao2.ggoKiritoCountSum
            )
        }
        
        // CZ初当り確率
        var logPostFirstHitCz: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.firstHitCzEnable {
            logPostFirstHitCz = logPostDenoBino(
                ratio: sao2.ratioFirstHitCz,
                Count: sao2.firstHitCountCz,
                bigNumber: sao2.normalGame
            )
        }
        
        // AT初当り確率
        var logPostFirstHitAt: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.firstHitAtEnable {
            logPostFirstHitAt = logPostDenoBino(
                ratio: sao2.ratioFirstHitAt,
                Count: sao2.firstHitCountAt,
                bigNumber: sao2.normalGame
            )
        }
        
        // 終了画面
        var logPostScreen: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.screenEnable {
            if sao2.screenCount7 > 0 {
                logPostScreen[0] = -Double.infinity
            }
            if sao2.screenCount8 > 0 {
                logPostScreen[0] = -Double.infinity
                logPostScreen[1] = -Double.infinity
            }
            if sao2.screenCount9 > 0 {
                logPostScreen[0] = -Double.infinity
                logPostScreen[1] = -Double.infinity
                logPostScreen[2] = -Double.infinity
            }
            if sao2.screenCount10 > 0 {
                logPostScreen[0] = -Double.infinity
                logPostScreen[1] = -Double.infinity
                logPostScreen[2] = -Double.infinity
                logPostScreen[3] = -Double.infinity
                logPostScreen[4] = -Double.infinity
            }
        }
        
        // エンディング中ミニキャラ
        var logPostEnding: [Double] = [Double](repeating: 0, count: self.settingList.count)
        var logPostMothers: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.endingEnable {
            logPostEnding = logPostPercentMulti(
                countList: [sao2.miniCharaCount7, sao2.miniCharaCount8],
                ratioList: [sao2.ratioMiniCharaOver4, sao2.ratioMiniCharaOver6],
                bigNumber: sao2.miniCharaCountSum
            )
            logPostMothers = logPostPercentMulti(
                countList: [sao2.motherMiniCharaCount7, sao2.motherMiniCharaCount8],
                ratioList: [sao2.ratioMotherMiniCharaOver4, sao2.ratioMotherMiniCharaOver6],
                bigNumber: sao2.motherMiniCharaCountSum
            )
        }

        // マザーズ・ロザリオ中ミニキャラ示唆
//        var logPostMothers: [Double] = [Double](repeating: 0, count: self.settingList.count)
//        if self.mothersEnable {
//            logPostMothers = logPostPercentMulti(
//                countList: [sao2.motherMiniCharaCount7, sao2.motherMiniCharaCount8],
//                ratioList: [sao2.ratioMotherMiniCharaOver4, sao2.ratioMotherMiniCharaOver6],
//                bigNumber: sao2.motherMiniCharaCountSum
//            )
//        }
        // AT開始時のステージ
        var logPostStartStage: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.startStageEnable {
            logPostStartStage = logPostPercentBino(
                ratio: sao2.ratioStartStageKouya,
                Count: sao2.startStageCountHit,
                bigNumber: sao2.startStageCountSum
            )
        }
        // デスガン選択率
        var logPostDeathGun: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.deathGunEnable {
            logPostDeathGun = logPostPercentBino(
                ratio: sao2.ratioDeathGun,
                Count: sao2.deathGunCountHit,
                bigNumber: sao2.deathGunCountSum
            )
        }
        // 絶剣の選択率
        var logPostZekken: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.zekkenEnable {
            logPostZekken = logPostPercentBino(
                ratio: sao2.ratioZekken,
                Count: sao2.zekkenCountHit,
                bigNumber: sao2.zekkenCountSum
            )
        }
        // AT終了時のセット継続率
        var logPostAtSetContinue: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.atSetContinueEnable {
            logPostAtSetContinue = logPostPercentBino(
                ratio: sao2.ratioAtSetContinue,
                Count: sao2.atSetContinueCountHit,
                bigNumber: sao2.atSetContinueCountSum
            )
        }


        // トロフィー
        var logPostTrophy: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.over2Check {
            logPostTrophy[0] = -Double.infinity
        }
        if self.over3Check {
            logPostTrophy[0] = -Double.infinity
            logPostTrophy[1] = -Double.infinity
        }
        if self.over4Check {
            logPostTrophy[0] = -Double.infinity
            logPostTrophy[1] = -Double.infinity
            logPostTrophy[2] = -Double.infinity
        }
        if self.over5Check {
            logPostTrophy[0] = -Double.infinity
            logPostTrophy[1] = -Double.infinity
            logPostTrophy[2] = -Double.infinity
            logPostTrophy[3] = -Double.infinity
        }
        if self.over6Check {
            logPostTrophy[0] = -Double.infinity
            logPostTrophy[1] = -Double.infinity
            logPostTrophy[2] = -Double.infinity
            logPostTrophy[3] = -Double.infinity
            logPostTrophy[4] = -Double.infinity
        }
        
        // 事前確率の対数尤度
        let logPostBefore = logPostBeforeFunc(
            guess: selectedGuess(
                pattern: self.selectedBeforeGuessPattern
            )
        )
        
        // 判別要素の尤度合算
        let logPostSum: [Double] = arraySumDouble([
            logPostLowSuikaHit,
            logPostLowStrongCherryHit,
            logPostHighStrongCherryHit,
            logPostKyoChanceB,
            logPostGgoKirito,
            logPostCzGyakuten,
            logPostCzFailItem,
//            logPostCzFailKettou,
            logPostFirstHitCz,
            logPostFirstHitAt,
            logPostScreen,
            logPostEnding,
            logPostMothers,

            logPostStartStage,
            logPostDeathGun,
            logPostZekken,
            logPostAtSetContinue,
            logPostTrophy,
            logPostBefore,
        ])
        
        // 事後確率の算出
        let afterGuess = bayesResultRatioFunc(logPost: logPostSum)
        
        return afterGuess
    }
    
    // //// 選択した設定配分配列を返す
    func selectedGuess(pattern: String) -> [Int] {
        switch pattern {
        case bayes.guessPatternList[0]: return bayes.guess6Default
        case bayes.guessPatternList[1]: return bayes.guess6JugDefault
        case bayes.guessPatternList[2]: return bayes.guess6Evenly
        case bayes.guessPatternList[3]: return bayes.guess6Half
        case bayes.guessPatternList[4]: return bayes.guess6Quater
        case bayes.guessPatternList[5]: return self.guessCustom1
        case bayes.guessPatternList[6]: return self.guessCustom2
        case bayes.guessPatternList[7]: return self.guessCustom3
        default: return bayes.guess6Default
        }
    }
}

#Preview {
    sao2ViewBayes(
        sao2: Sao2(),
        bayes: Bayes(),
        viewModel: InterstitialViewModel(),
    )
}
