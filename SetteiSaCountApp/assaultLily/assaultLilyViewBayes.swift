//
//  assaultLilyViewBayes.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import SwiftUI

struct assaultLilyViewBayes: View {
    @ObservedObject var assaultLily: AssaultLily

    // 機種ごとに見直し
    let settingList: [Int] = [1, 2, 3, 4, 5, 6]   // その機種の設定段階
    let payoutList: [Double] = [97.5, 98.8, 100.5, 104.3, 107.8, 112.5]

    // 全機種共通
    @EnvironmentObject var common: commonVar
    @EnvironmentObject var bayes: Bayes
    @EnvironmentObject var viewModel: InterstitialViewModel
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
    @State var pt500CzEnable: Bool = true
    @State var firstHitSumEnable: Bool = true
    @State var firstHitAtEnable: Bool = true
    @State var refrainEnable: Bool = true
    @State var screenEnable: Bool = true
    @State var endingEnable: Bool = true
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
                // 500pt到達時のCZ当選率
                unitToggleWithQuestion(enable: self.$pt500CzEnable, title: "500pt到達時のCZ当選率")
                // 初当り合算確率
                unitToggleWithQuestion(enable: self.$firstHitSumEnable, title: "初当り合算確率")
                // AT初当り確率
                unitToggleWithQuestion(enable: self.$firstHitAtEnable, title: "AT初当り確率")
                // リフレインモード当選率
                unitToggleWithQuestion(enable: self.$refrainEnable, title: "リフレインモード当選率")
                // AT終了画面
                unitToggleWithQuestion(enable: self.$screenEnable, title: "AT終了画面") {
                    unitExView5body2image(
                        title: "AT終了画面",
                        textBody1: "・確定系のみ反映させます"
                    )
                }
                // エンディング中のボイス
                unitToggleWithQuestion(enable: self.$endingEnable, title: "エンディング中のボイス") {
                    unitExView5body2image(
                        title: "エンディング中のボイス",
                        textBody1: "・確定系のみ反映させます"
                    )
                }

                // トロフィー
                DisclosureGroup("ナミちゃんトロフィー") {
                    unitToggleWithQuestion(enable: self.$over2Check, title: "銅")
                    unitToggleWithQuestion(enable: self.$over3Check, title: "銀")
                    unitToggleWithQuestion(enable: self.$over4Check, title: "金")
                    unitToggleWithQuestion(enable: self.$over5Check, title: "HAPPY柄")
                    unitToggleWithQuestion(enable: self.$over6Check, title: "虹")
                }
            }

            // //// STEP3
            bayesSubStep3Section(viewModel: viewModel) {
                self.resultGuess = bayesRatio()
            }
        }
        // //// バッジのリセット
        .resetBadgeOnAppear($common.assaultLilyMenuBayesBadge)
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: assaultLily.machineName,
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
        // 500pt到達時のCZ当選率（梨璃・夢結・梨璃＆夢結）
        var logPostPt500CzRiri: [Double] = [Double](repeating: 0, count: self.settingList.count)
        var logPostPt500CzYuyu: [Double] = [Double](repeating: 0, count: self.settingList.count)
        var logPostPt500CzBoth: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.pt500CzEnable {
            logPostPt500CzRiri = logPostPercentBino(
                ratio: assaultLily.ratioPt500CzRiri,
                Count: assaultLily.pt500CzCountRiri,
                bigNumber: assaultLily.pt500CountRiri
            )
            logPostPt500CzYuyu = logPostPercentBino(
                ratio: assaultLily.ratioPt500CzYuyu,
                Count: assaultLily.pt500CzCountYuyu,
                bigNumber: assaultLily.pt500CountYuyu
            )
            logPostPt500CzBoth = logPostPercentBino(
                ratio: assaultLily.ratioPt500CzBoth,
                Count: assaultLily.pt500CzCountBoth,
                bigNumber: assaultLily.pt500CountBoth
            )
        }

        // 初当り合算確率
        var logPostFirstHitSum: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.firstHitSumEnable {
            logPostFirstHitSum = logPostDenoBino(
                ratio: assaultLily.ratioFirstHitSum,
                Count: assaultLily.activeFirstHitCountSum,
                bigNumber: assaultLily.activeNormalGame
            )
        }

        // AT初当り確率
        var logPostFirstHitAt: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.firstHitAtEnable {
            logPostFirstHitAt = logPostDenoBino(
                ratio: assaultLily.ratioFirstHitAt,
                Count: assaultLily.activeFirstHitCountAt,
                bigNumber: assaultLily.activeNormalGame
            )
        }

        // リフレインモード当選率（白7揃い時）
        var logPostRefrain: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.refrainEnable {
            logPostRefrain = logPostPercentBino(
                ratio: assaultLily.ratioRefrainHit,
                Count: assaultLily.refrainHitCount,
                bigNumber: assaultLily.refrainWhite7Count
            )
        }

        // AT終了画面
        // 確定系（設定2・4・5以上、設定6濃厚）のみ渡し、示唆系は残余バケットに吸収させる
        var logPostScreen: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.screenEnable {
            logPostScreen = logPostPercentMulti(
                countList: [
                    assaultLily.screenCount7,
                    assaultLily.screenCount8,
                    assaultLily.screenCount9,
                    assaultLily.screenCount10,
                ],
                ratioList: [
                    assaultLily.ratioScreenOver2,
                    assaultLily.ratioScreenOver4,
                    assaultLily.ratioScreenOver5,
                    assaultLily.ratioScreenOver6,
                ],
                bigNumber: assaultLily.screenCountSum
            )
        }

        // エンディング中のボイス
        // 確定系（偶数・設定2以上・設定5以上・設定6濃厚）のみ渡し、示唆系は残余バケットに吸収させる
        var logPostEnding: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.endingEnable {
            logPostEnding = logPostPercentMulti(
                countList: [
                    assaultLily.endingCount8,
                    assaultLily.endingCount9,
                    assaultLily.endingCount10,
                    assaultLily.endingCount11,
                ],
                ratioList: [
                    assaultLily.ratioEndingNegate135,
                    assaultLily.ratioEndingOver2,
                    assaultLily.ratioEndingOver5,
                    assaultLily.ratioEndingOver6,
                ],
                bigNumber: assaultLily.endingCountSum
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
            logPostPt500CzRiri,
            logPostPt500CzYuyu,
            logPostPt500CzBoth,
            logPostFirstHitSum,
            logPostFirstHitAt,
            logPostRefrain,
            logPostScreen,
            logPostEnding,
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
    assaultLilyViewBayes(
        assaultLily: AssaultLily(),
    )
    .environmentObject(commonVar())
    .environmentObject(Bayes())
    .environmentObject(InterstitialViewModel())
}
