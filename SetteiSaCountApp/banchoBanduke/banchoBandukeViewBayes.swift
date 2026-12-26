//
//  banchoBandukeViewBayes.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import SwiftUI

struct banchoBandukeViewBayes: View {
    @ObservedObject var banchoBanduke: BanchoBanduke

    // 機種ごとに見直し
    let settingList: [Int] = [1, 2, 3, 4, 5, 6]   // その機種の設定段階
    let payoutList: [Double] = [97.6, 98.6, 100.1, 105.0, 113.0, 114.0]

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
    @State var selectedBeforeGuessPattern: String = "デフォルト"
    @State var cardEnable: Bool = true
    @State var voiceEnable: Bool = true
    @State var firstHitCzEnable: Bool = true
    @State var firstHitAtEnable: Bool = true
    @State var screenEnable: Bool = true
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
                // 番長カード
                unitToggleWithQuestion(enable: self.$cardEnable, title: "番長カード") {
                    unitExView5body2image(
                        title: "番長カード",
                        textBody1: "・確定系のみ反映させます"
                    )
                }
                // 番番ゾーン終了時のボイス
                unitToggleWithQuestion(enable: self.$voiceEnable, title: "番番ゾーン終了時のボイス") {
                    unitExView5body2image(
                        title: "番番ゾーン終了時のボイス",
                        textBody1: "・確定系のみ反映させます"
                    )
                }
                // CZ初当り確率
                unitToggleWithQuestion(enable: self.$firstHitCzEnable, title: "CZ初当り確率")
                // AT初当り確率
                unitToggleWithQuestion(enable: self.$firstHitAtEnable, title: "AT初当り確率")
                // 終了画面
                unitToggleWithQuestion(enable: self.$screenEnable, title: "終了画面") {
                    unitExView5body2image(
                        title: "終了画面",
                        textBody1: "・確定系と、ストレッチの出現率を反映させます"
                    )
                }

                // トロフィー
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
        .resetBadgeOnAppear($common.banchoBandukeMenuBayesBadge)
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: banchoBanduke.machineName,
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
        // 番長カード
        // 確定系（設定4以上・5以上・6濃厚）のみ渡し、示唆系は残余バケットに吸収させる
        var logPostCard: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.cardEnable {
            logPostCard = logPostPercentMulti(
                countList: [
                    banchoBanduke.cardCount5,
                    banchoBanduke.cardCount6,
                    banchoBanduke.cardCount7,
                ],
                ratioList: [
                    banchoBanduke.ratioCardOver4,
                    banchoBanduke.ratioCardOver5,
                    banchoBanduke.ratioCardOver6,
                ],
                bigNumber: banchoBanduke.cardCountSum
            )
        }

        // 番番ゾーン終了時のボイス
        // 確定系（設定2以上・4以上・6濃厚）のみ渡し、示唆系は残余バケットに吸収させる
        var logPostVoice: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.voiceEnable {
            logPostVoice = logPostPercentMulti(
                countList: [
                    banchoBanduke.voiceCount9,
                    banchoBanduke.voiceCount11,
                    banchoBanduke.voiceCount12,
                ],
                ratioList: [
                    banchoBanduke.ratioVoiceOver2,
                    banchoBanduke.ratioVoiceOver4,
                    banchoBanduke.ratioVoiceOver6,
                ],
                bigNumber: banchoBanduke.voiceCountSum
            )
        }

        // CZ初当り確率
        var logPostFirstHitCz: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.firstHitCzEnable {
            logPostFirstHitCz = logPostDenoBino(
                ratio: banchoBanduke.ratioFirstHitCz,
                Count: banchoBanduke.activeFirstHitCountCz,
                bigNumber: banchoBanduke.activeNormalGame
            )
        }

        // AT初当り確率
        var logPostFirstHitAt: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.firstHitAtEnable {
            logPostFirstHitAt = logPostDenoBino(
                ratio: banchoBanduke.ratioFirstHitAt,
                Count: banchoBanduke.activeFirstHitCountAt,
                bigNumber: banchoBanduke.activeNormalGame
            )
        }

        // 終了画面
        // 確定系（設定4以上・6濃厚）と出現率が判明しているストレッチを渡し、その他は残余バケットに吸収させる
        var logPostScreen: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.screenEnable {
            logPostScreen = logPostPercentMulti(
                countList: [
                    banchoBanduke.screenCount5,
                    banchoBanduke.screenCount6,
                    banchoBanduke.screenCount7,
                ],
                ratioList: [
                    banchoBanduke.ratioScreenOver4,
                    banchoBanduke.ratioScreenStretch,
                    banchoBanduke.ratioScreenOver6,
                ],
                bigNumber: banchoBanduke.screenCountSum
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
            logPostCard,
            logPostVoice,
            logPostFirstHitCz,
            logPostFirstHitAt,
            logPostScreen,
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
    banchoBandukeViewBayes(
        banchoBanduke: BanchoBanduke(),
    )
    .environmentObject(commonVar())
    .environmentObject(Bayes())
    .environmentObject(InterstitialViewModel())
}
