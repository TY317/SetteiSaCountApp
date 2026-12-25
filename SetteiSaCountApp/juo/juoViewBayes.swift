//
//  juoViewBayes.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import SwiftUI

struct juoViewBayes: View {
    @ObservedObject var juo: Juo

    // 機種ごとに見直し
    let settingList: [Int] = [1, 2, 4, 5, 6]   // その機種の設定段階
    let payoutList: [Double] = [97.8, 98.7, 105.6, 108.6, 114.3]
    @State var firstHitScEnable: Bool = true
    @State var cherryScHighEnable: Bool = true
    @State var rareReplayScHighEnable: Bool = true
    @State var scHighRareReplayHitEnable: Bool = true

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
                // ここに小役確率など機種固有の判別要素トグルを後で追加する
                // サバンナチャンス初当り確率
                // レア役成立時のSC高確移行率
                unitToggleWithQuestion(enable: self.$cherryScHighEnable, title: "🍒成立時のSC高確移行率")
                unitToggleWithQuestion(enable: self.$rareReplayScHighEnable, title: "レアリプレイ成立時のSC高確移行率")
                unitToggleWithQuestion(enable: self.$scHighRareReplayHitEnable, title: "SC高確中 レアリプレイからのSC当選率")
                unitToggleWithQuestion(enable: self.$firstHitScEnable, title: "サバンナチャンス初当り確率")


                // トロフィー
                DisclosureGroup("サミートロフィー") {
                    unitToggleWithQuestion(enable: self.$over2Check, title: "銅")
                    unitToggleWithQuestion(enable: self.$over4Check, title: "金")
                    unitToggleWithQuestion(enable: self.$over5Check, title: "キリン柄")
                    unitToggleWithQuestion(enable: self.$over6Check, title: "虹")
                }
            }

            // //// STEP3
            bayesSubStep3Section(viewModel: viewModel) {
                self.resultGuess = bayesRatio()
            }
        }
        // //// バッジのリセット
        .resetBadgeOnAppear($common.juoMenuBayesBadge)
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: juo.machineName,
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
        // ここに小役確率など機種固有の対数尤度を後で追加し、下の logPostSum に足す
        // チェリー成立時のSC高確移行率
        var logPostCherryScHigh: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.cherryScHighEnable {
            logPostCherryScHigh = logPostPercentBino(
                ratio: juo.ratioCherryScHigh,
                Count: juo.cherryCountScHigh,
                bigNumber: juo.cherryCount
            )
        }

        // レアリプレイ成立時のSC高確移行率
        var logPostRareReplayScHigh: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.rareReplayScHighEnable {
            logPostRareReplayScHigh = logPostPercentBino(
                ratio: juo.ratioRareReplayScHigh,
                Count: juo.rareReplayCountScHigh,
                bigNumber: juo.rareReplayCount
            )
        }

        // SC高確中 レアリプレイからのSC当選率
        var logPostScHighRareReplayHit: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.scHighRareReplayHitEnable {
            logPostScHighRareReplayHit = logPostPercentBino(
                ratio: juo.ratioScHighRareReplayHit,
                Count: juo.scHighRareReplayCountHit,
                bigNumber: juo.scHighRareReplayCount
            )
        }

        // サバンナチャンス初当り確率
        var logPostFirstHitSc: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.firstHitScEnable {
            logPostFirstHitSc = logPostDenoBino(
                ratio: juo.ratioFirstHitSc,
                Count: juo.firstHitCountSc,
                bigNumber: juo.normalGame
            )
        }


        // トロフィー
        var logPostTrophy: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.over2Check {
            logPostTrophy[0] = -Double.infinity
        }
        if self.over4Check {
            logPostTrophy[0] = -Double.infinity
            logPostTrophy[1] = -Double.infinity
        }
        if self.over5Check {
            logPostTrophy[0] = -Double.infinity
            logPostTrophy[1] = -Double.infinity
            logPostTrophy[2] = -Double.infinity
        }
        if self.over6Check {
            logPostTrophy[0] = -Double.infinity
            logPostTrophy[1] = -Double.infinity
            logPostTrophy[2] = -Double.infinity
            logPostTrophy[3] = -Double.infinity
        }

        // 事前確率の対数尤度
        let logPostBefore = logPostBeforeFunc(
            guess: selectedGuess(
                pattern: self.selectedBeforeGuessPattern
            )
        )

        // 判別要素の尤度合算
        let logPostSum: [Double] = arraySumDouble([
            logPostCherryScHigh,
            logPostRareReplayScHigh,
            logPostScHighRareReplayHit,
            logPostFirstHitSc,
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
        case bayes.guessPatternList[0]: return bayes.guess5Default
        case bayes.guessPatternList[1]: return bayes.guess5JugDefault
        case bayes.guessPatternList[2]: return bayes.guess5Evenly
        case bayes.guessPatternList[3]: return bayes.guess5Half
        case bayes.guessPatternList[4]: return bayes.guess5Quater
        case bayes.guessPatternList[5]: return self.guessCustom1
        case bayes.guessPatternList[6]: return self.guessCustom2
        case bayes.guessPatternList[7]: return self.guessCustom3
        default: return bayes.guess5Default
        }
    }
}

#Preview {
    juoViewBayes(
        juo: Juo(),
    )
    .environmentObject(commonVar())
    .environmentObject(Bayes())
    .environmentObject(InterstitialViewModel())
}
