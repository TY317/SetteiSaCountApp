//
//  ggoViewBayes.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import SwiftUI

struct ggoViewBayes: View {
    @ObservedObject var ggo: Ggo

    // 機種ごとに見直し
    let settingList: [Int] = [1, 2, 3, 4, 5, 6]   // その機種の設定段階
    let payoutList: [Double] = [97.9, 98.8, 100.9, 104.2, 109.7, 114.5]

    // 全機種共通
    @EnvironmentObject var common: commonVar
    @EnvironmentObject var bayes: Bayes
    @EnvironmentObject var viewModel: InterstitialViewModel
    @State var guessCustom1: [Int] = []   // カスタム配分1用の入れ物
    @State var guessCustom2: [Int] = []   // カスタム配分2用の入れ物
    @State var guessCustom3: [Int] = []   // カスタム配分3用の入れ物
    @State var resultGuess: [Double] = []   // 計算結果の入れ物
    @State var isShowResult: Bool = false   // 結果シートの表示トリガー
    @State var modeHeavenEnable: Bool = true
    @State var grenadeEnable: Bool = true
    @State var firstHitBonusEnable: Bool = true
    @State var firstHitStEnable: Bool = true
    @State var setStartEnable: Bool = true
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
                // ここに小役確率など機種固有の判別要素トグルを後で追加する
                // グレネードジャッジ報酬
                unitToggleWithQuestion(enable: self.$grenadeEnable, title: "グレネードジャッジ報酬")
                // 天国選択率
                unitToggleWithQuestion(enable: self.$modeHeavenEnable, title: "天国選択率")
                // 初当り
                unitToggleWithQuestion(enable: self.$firstHitBonusEnable, title: "ボーナス合算確率")
                unitToggleWithQuestion(enable: self.$firstHitStEnable, title: "ST初当り確率")
                // 上位ST中
                unitToggleWithQuestion(enable: self.$setStartEnable, title: "上位ST中 セット開始画面")

                // トロフィー
                DisclosureGroup("玉ちゃんトロフィー") {
                    unitToggleWithQuestion(enable: self.$over2Check, title: "銅")
                    unitToggleWithQuestion(enable: self.$over3Check, title: "銀")
                    unitToggleWithQuestion(enable: self.$over4Check, title: "金")
                    unitToggleWithQuestion(enable: self.$over5Check, title: "ゼブラ柄")
                    unitToggleWithQuestion(enable: self.$over6Check, title: "虹")
                }
            }

            // //// STEP3
            bayesSubStep3Section(viewModel: viewModel) {
                self.resultGuess = bayesRatio()
            }
        }
        // //// バッジのリセット
        .resetBadgeOnAppear($common.ggoMenuBayesBadge)
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: ggo.machineName,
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

        // 天国選択率
        var logPostModeHeaven: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.modeHeavenEnable {
            logPostModeHeaven = logPostPercentBino(
                ratio: ggo.ratioModeHeaven,
                Count: ggo.modeHeavenCountHit,
                bigNumber: ggo.modeHeavenCountSum
            )
        }
        // グレネードジャッジ報酬（その他は残余に吸収）
        var logPostGrenade: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.grenadeEnable {
            logPostGrenade = logPostPercentMulti(
                countList: [
                    ggo.grenadeCountBonus,
                    ggo.grenadeCountYesMam,
                ],
                ratioList: [
                    ggo.ratioGrenadeBonus,
                    ggo.ratioGrenadeYesMam,
                ],
                bigNumber: ggo.grenadeCountSum
            )
        }
        // ボーナス合算確率
        var logPostFirstHitBonus: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.firstHitBonusEnable {
            logPostFirstHitBonus = logPostDenoBino(
                ratio: ggo.ratioFirstHitBonus,
                Count: ggo.activeFirstHitCountBonus,
                bigNumber: ggo.activeNormalGame
            )
        }
        // ST初当り確率
        var logPostFirstHitSt: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.firstHitStEnable {
            logPostFirstHitSt = logPostDenoBino(
                ratio: ggo.ratioFirstHitSt,
                Count: ggo.activeFirstHitCountSt,
                bigNumber: ggo.activeNormalGame
            )
        }

        // 上位ST中 セット開始画面
        // レン以外の4画面を渡し、レン（デフォルト）は残余バケット＝レンの出現率そのものとして扱う
        var logPostSetStart: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.setStartEnable {
            logPostSetStart = logPostPercentMulti(
                countList: [
                    ggo.setStartCount2,
                    ggo.setStartCount3,
                    ggo.setStartCount4,
                    ggo.setStartCount5,
                ],
                ratioList: [
                    ggo.ratioSetStartPitohui,
                    ggo.ratioSetStartKaren,
                    ggo.ratioSetStartFuka,
                    ggo.ratioSetStartElsa,
                ],
                bigNumber: ggo.setStartCountSum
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
            logPostModeHeaven,
            logPostGrenade,
            logPostFirstHitBonus,
            logPostFirstHitSt,
            logPostSetStart,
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
    ggoViewBayes(
        ggo: Ggo(),
    )
    .environmentObject(commonVar())
    .environmentObject(Bayes())
    .environmentObject(InterstitialViewModel())
}
