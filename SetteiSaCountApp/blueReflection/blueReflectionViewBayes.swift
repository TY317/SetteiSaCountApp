//
//  blueReflectionViewBayes.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import SwiftUI

struct blueReflectionViewBayes: View {
    @ObservedObject var blueReflection: BlueReflection

    // 機種ごとに見直し
    let settingList: [Int] = [1, 2, 3, 4, 5, 6]   // その機種の設定段階
    let payoutList: [Double] = [97.8, 98.8, 100.8, 103.5, 106.4, 110.6]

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
    @State var messageEnable: Bool = true
    @State var suikaHenshinEnable: Bool = true
    @State var kokoroReplayEnable: Bool = true
    @State var kokoroSuikaEnable: Bool = true
    @State var hikimodoshiEnable: Bool = true
    @State var firstHitAtEnable: Bool = true
    @State var screenEnable: Bool = true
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
                // フリスペ!メッセージ
                unitToggleWithQuestion(enable: self.$messageEnable, title: "フリスペ!メッセージ") {
                    unitExView5body2image(
                        title: "フリスペ!メッセージ",
                        textBody1: "・確定系のみ反映させます"
                    )
                }
                // スイカからの変身チャレンジ当選率
                unitToggleWithQuestion(enable: self.$suikaHenshinEnable, title: "スイカからの変身チャレンジ当選率")
                // ココロトープ移行率（リプレイ）
                unitToggleWithQuestion(enable: self.$kokoroReplayEnable, title: "ココロトープ移行率（リプレイ）")
                // ココロトープ移行率（スイカ）
                unitToggleWithQuestion(enable: self.$kokoroSuikaEnable, title: "ココロトープ移行率（スイカ）")
                // AT引き戻し
                unitToggleWithQuestion(enable: self.$hikimodoshiEnable, title: "AT引き戻し")
                // AT初当り確率
                unitToggleWithQuestion(enable: self.$firstHitAtEnable, title: "AT初当り確率")
                // AT終了画面
                unitToggleWithQuestion(enable: self.$screenEnable, title: "AT終了画面") {
                    unitExView5body2image(
                        title: "AT終了画面",
                        textBody1: "・確定系のみ反映させます"
                    )
                }

                // 隠れ凪
                DisclosureGroup("隠れ凪") {
                    unitToggleWithQuestion(enable: self.$over2Check, title: "青")
                    unitToggleWithQuestion(enable: self.$over3Check, title: "緑")
                    unitToggleWithQuestion(enable: self.$over4Check, title: "赤")
                    unitToggleWithQuestion(enable: self.$over5Check, title: "銀")
                    unitToggleWithQuestion(enable: self.$over6Check, title: "金")
                }
            }

            // //// STEP3
            bayesSubStep3Section(viewModel: viewModel) {
                self.resultGuess = bayesRatio()
            }
        }
        // //// バッジのリセット
        .resetBadgeOnAppear($common.blueReflectionMenuBayesBadge)
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: blueReflection.machineName,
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
        // フリスペ!メッセージ
        // 確定系（紫：設定2・3・4以上、金：設定5以上）のみ渡し、示唆系は残余バケットに吸収させる
        var logPostMessage: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.messageEnable {
            logPostMessage = logPostPercentMulti(
                countList: [
                    blueReflection.messageCount4,
                    blueReflection.messageCount5,
                    blueReflection.messageCount6,
                    blueReflection.messageCount7,
                ],
                ratioList: [
                    blueReflection.ratioMessageOver2,
                    blueReflection.ratioMessageOver3,
                    blueReflection.ratioMessageOver4,
                    blueReflection.ratioMessageOver5,
                ],
                bigNumber: blueReflection.messageCountSum
            )
        }

        // スイカからの変身チャレンジ当選率
        var logPostSuikaHenshin: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.suikaHenshinEnable {
            logPostSuikaHenshin = logPostPercentBino(
                ratio: blueReflection.ratioSuikaHenshin,
                Count: blueReflection.suikaHenshinCountHit,
                bigNumber: blueReflection.suikaHenshinCountSum
            )
        }

        // ココロトープ移行率（リプレイ）
        var logPostKokoroReplay: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.kokoroReplayEnable {
            logPostKokoroReplay = logPostPercentBino(
                ratio: blueReflection.ratioKokoroReplay,
                Count: blueReflection.kokoroReplayCountHit,
                bigNumber: blueReflection.kokoroReplayCountSum
            )
        }

        // ココロトープ移行率（スイカ）
        var logPostKokoroSuika: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.kokoroSuikaEnable {
            logPostKokoroSuika = logPostPercentBino(
                ratio: blueReflection.ratioKokoroSuika,
                Count: blueReflection.kokoroSuikaCountHit,
                bigNumber: blueReflection.kokoroSuikaCountSum
            )
        }

        // AT引き戻し
        var logPostHikimodoshi: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.hikimodoshiEnable {
            logPostHikimodoshi = logPostPercentBino(
                ratio: blueReflection.ratioHikimodoshi,
                Count: blueReflection.hikimodoshiCountHit,
                bigNumber: blueReflection.hikimodoshiCountSum
            )
        }

        // AT初当り確率
        var logPostFirstHitAt: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.firstHitAtEnable {
            logPostFirstHitAt = logPostDenoBino(
                ratio: blueReflection.ratioFirstHitAt,
                Count: blueReflection.activeFirstHitCountAt,
                bigNumber: blueReflection.activeNormalGame
            )
        }

        // AT終了画面
        // 確定系（設定2・3・4・5以上、設定6濃厚）のみ渡し、示唆系は残余バケットに吸収させる
        var logPostScreen: [Double] = [Double](repeating: 0, count: self.settingList.count)
        if self.screenEnable {
            logPostScreen = logPostPercentMulti(
                countList: [
                    blueReflection.screenCount4,
                    blueReflection.screenCount5,
                    blueReflection.screenCount6,
                    blueReflection.screenCount7,
                    blueReflection.screenCount8,
                ],
                ratioList: [
                    blueReflection.ratioScreenOver2,
                    blueReflection.ratioScreenOver3,
                    blueReflection.ratioScreenOver4,
                    blueReflection.ratioScreenOver5,
                    blueReflection.ratioScreenOver6,
                ],
                bigNumber: blueReflection.screenCountSum
            )
        }

        // 隠れ凪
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
            logPostMessage,
            logPostSuikaHenshin,
            logPostKokoroReplay,
            logPostKokoroSuika,
            logPostHikimodoshi,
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
    blueReflectionViewBayes(
        blueReflection: BlueReflection(),
    )
    .environmentObject(commonVar())
    .environmentObject(Bayes())
    .environmentObject(InterstitialViewModel())
}
