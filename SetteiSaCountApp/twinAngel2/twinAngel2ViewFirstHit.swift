//
//  twinAngel2ViewFirstHit.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import SwiftUI

struct twinAngel2ViewFirstHit: View {
    @EnvironmentObject var common: commonVar
    @EnvironmentObject var bayes: Bayes
    @EnvironmentObject var viewModel: InterstitialViewModel
    @ObservedObject var twinAngel2: TwinAngel2
    @State var isShowDestination: Bool = false
    @State var isShowAlert: Bool = false
    @FocusState var isFocused: Bool
    @State private var orientation: UIDeviceOrientation = UIDevice.current.orientation
    @State private var lastOrientation: UIDeviceOrientation = .portrait // 直前の向き
    let scrollViewHeightPortrait = 250.0
    let scrollViewHeightLandscape = 150.0
    @State var scrollViewHeight = 250.0
    let spaceHeightPortrait = 250.0
    let spaceHeightLandscape = 0.0
    @State var spaceHeight = 250.0
    let lazyVGridCountPortrait: Int = 3
    let lazyVGridCountLandscape: Int = 5
    @State var lazyVGridCount: Int = 3
    var body: some View {
        List {
            // ---- ボーナス回数
            Section {
                // ゲーム数入力
                unitTextFieldNumberInputWithUnit(
                    title: "ゲーム数",
                    inputValue: $twinAngel2.normalGame,
                    unitText: "Ｇ",
                )
                .focused(self.$isFocused)

                // カウントボタン横並び
                HStack {
                    // SBB
                    unitCountButtonDenominateWithFunc(
                        title: "SBB",
                        count: $twinAngel2.firstHitCountSbb,
                        color: .personalSummerLightPurple,
                        bigNumber: $twinAngel2.normalGame,
                        numberofDicimal: 0,
                        minusBool: $twinAngel2.minusCheck
                    ) { }
                    // 同色BB
                    unitCountButtonDenominateWithFunc(
                        title: "同色BB",
                        count: $twinAngel2.firstHitCountSameBb,
                        color: .personalSummerLightRed,
                        bigNumber: $twinAngel2.normalGame,
                        numberofDicimal: 0,
                        minusBool: $twinAngel2.minusCheck
                    ) { }
                    // 異色BB
                    unitCountButtonDenominateWithFunc(
                        title: "異色BB",
                        count: $twinAngel2.firstHitCountDiffBb,
                        color: .personalSummerLightBlue,
                        bigNumber: $twinAngel2.normalGame,
                        numberofDicimal: 0,
                        minusBool: $twinAngel2.minusCheck
                    ) { }
                    // MB
                    unitCountButtonDenominateWithFunc(
                        title: "MB",
                        count: $twinAngel2.firstHitCountMb,
                        color: .personalSummerLightGreen,
                        bigNumber: $twinAngel2.normalGame,
                        numberofDicimal: 0,
                        minusBool: $twinAngel2.minusCheck
                    ) { }
                }

                // 参考情報）ボーナス確率
                unitLinkButtonViewBuilder(sheetTitle: "ボーナス確率") {
                    VStack {
                        HStack(spacing: 0) {
                            unitTableSettingIndex()
                            unitTableDenominate(
                                columTitle: "SBB",
                                denominateList: twinAngel2.ratioFirstHitSbb,
                                numberofDicimal: 0,
                            )
                            unitTableDenominate(
                                columTitle: "同色BB",
                                denominateList: twinAngel2.ratioFirstHitSameBb,
                                numberofDicimal: 0,
                            )
                            unitTableDenominate(
                                columTitle: "異色BB",
                                denominateList: twinAngel2.ratioFirstHitDiffBb,
                                numberofDicimal: 0,
                            )
                            unitTableDenominate(
                                columTitle: "MB",
                                denominateList: twinAngel2.ratioFirstHitMb,
                                numberofDicimal: 0,
                            )
                        }
                        .padding(.bottom)
                        Text("[ボーナスごとの詳細]")
                            .font(.title2)
                        HStack(spacing: 0) {
                            unitTableSettingIndex(titleLine: 2)
                            unitTableDenominate(
                                columTitle: "SBB",
                                denominateList: twinAngel2.ratioFirstHitSbb,
                                numberofDicimal: 0,
                                titleLine: 2,
                            )
                            unitTableDenominate(
                                columTitle: "赤同色\nBB",
                                denominateList: twinAngel2.ratioFirstHitRedSameBb,
                                numberofDicimal: 0,
                                titleLine: 2,
                            )
                            unitTableDenominate(
                                columTitle: "青同色\nBB",
                                denominateList: twinAngel2.ratioFirstHitBlueSameBb,
                                numberofDicimal: 0,
                                titleLine: 2,
                            )
                        }
                        .padding(.bottom)
                        HStack(spacing: 0) {
                            unitTableSettingIndex(titleLine: 2)
                            unitTableDenominate(
                                columTitle: "赤異色\nBB",
                                denominateList: twinAngel2.ratioFirstHitRedDiffBb,
                                numberofDicimal: 0,
                                titleLine: 2,
                            )
                            unitTableDenominate(
                                columTitle: "青異色\nBB",
                                denominateList: twinAngel2.ratioFirstHitBlueDiffBb,
                                numberofDicimal: 0,
                                titleLine: 2,
                            )
                            unitTableDenominate(
                                columTitle: "赤MB",
                                denominateList: twinAngel2.ratioFirstHitRedMb,
                                numberofDicimal: 0,
                                titleLine: 2,
                            )
                            unitTableDenominate(
                                columTitle: "青MB",
                                denominateList: twinAngel2.ratioFirstHitBlueMb,
                                numberofDicimal: 0,
                                titleLine: 2,
                            )
                        }
                        .padding(.bottom)
                        Text("[データ表示器上のボーナス確率]")
                            .font(.title2)
                        Text("途中から打ち始めた場合の参考用")
                            .foregroundStyle(Color.secondary)
                            .font(.caption)
                        HStack(spacing: 0) {
                            unitTableSettingIndex()
                            unitTableDenominate(
                                columTitle: "ボーナス合算",
                                denominateList: twinAngel2.ratioFirstHitDataCounter,
                                numberofDicimal: 0,
                            )
                        }
                    }
                }

                // 参考情報）設定差のある当選契機
                unitLinkButtonViewBuilder(sheetTitle: "設定差のある当選契機") {
                    VStack(alignment: .leading) {
                        Text("・ボーナスごとに、設定差のある当選契機が異なる")
                        Text("・ボーナス図柄を揃えた直後のPUSHボタンの色で契機を確認できる")
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    HStack(spacing: 0) {
                        unitTableString(
                            columTitle: "ボーナス",
                            stringList: [
                                "SBB",
                                "赤同色BB",
                                "青同色BB",
                                "赤異色BB",
                                "青異色BB",
                                "赤MB",
                                "青MB",
                            ],
                            maxWidth: 130,
                            lineList: [1,1,1,1,1,1,1],
                        )
                        unitTableString(
                            columTitle: "契機",
                            stringList: [
                                "カバン",
                                "共通3枚ベル",
                                "共通10枚ベル",
                                "🍒",
                                "弱チャンス目",
                                "🍒",
                                "弱チャンス目",
                            ],
                            maxWidth: 170,
                            lineList: [1,1,1,1,1,1,1],
                        )
                    }
                    .padding(.bottom)
                    Text("[PUSHボタンの色]")
                        .font(.title2)
                    HStack(spacing: 0) {
                        unitTableString(
                            columTitle: "色",
                            stringList: [
                                "赤",
                                "紫",
                                "ピンク",
                            ],
                            maxWidth: 130,
                            lineList: [1,1,1],
                        )
                        unitTableString(
                            columTitle: "契機",
                            stringList: [
                                "🍒",
                                "チャンス目",
                                "弱チャンス目",
                            ],
                            maxWidth: 170,
                            lineList: [1,1,1],
                        )
                    }
                }

                // //// 95%信頼区間グラフへのリンク
                unitNaviLink95Ci(
                    Ci95view: AnyView(
                        twinAngel2View95Ci(
                            twinAngel2: twinAngel2,
                            selection: 4,
                        )
                    )
                )

                // //// 設定期待値へのリンク
                unitNaviLinkBayes {
                    twinAngel2ViewBayes(
                        twinAngel2: twinAngel2,
                    )
                }
            } header: {
                Text("ボーナス回数")
            }

            // ---- 特殊ボーナスへの昇格
            Section {
                HStack {
                    // 異色BB→ﾛﾘﾛﾘBIG
                    unitResultRatioPercent2Line(
                        title: "異色BB→ﾛﾘﾛﾘBIG",
                        count: $twinAngel2.riseCountLoli,
                        bigNumber: $twinAngel2.firstHitCountDiffBb,
                        numberofDicimal: 1,
                        spacerBool: false
                    )
                    // MB→超MB
                    unitResultRatioPercent2Line(
                        title: "MB→超MB",
                        count: $twinAngel2.riseCountSuperMb,
                        bigNumber: $twinAngel2.firstHitCountMb,
                        numberofDicimal: 1,
                        spacerBool: false
                    )
                }
                .frame(maxWidth: .infinity, alignment: .center)

                // 参考情報）特殊ボーナスへの昇格率
                unitLinkButtonViewBuilder(sheetTitle: "特殊ボーナスへの昇格率") {
                    VStack(alignment: .leading) {
                        Text("・異色BB、MBからの昇格率")
                        Text("・設定変更後とストック高確率中は除く")
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    HStack(spacing: 0) {
                        unitTableSettingIndex()
                        unitTablePercent(
                            columTitle: "異色BB→ﾛﾘﾛﾘBIG",
                            percentList: twinAngel2.ratioRiseLoli,
                            numberofDicimal: 1,
                        )
                        unitTablePercent(
                            columTitle: "MB→超MB",
                            percentList: twinAngel2.ratioRiseSuperMb,
                            numberofDicimal: 1,
                        )
                    }
                }

                // カウント
                DisclosureGroup {
                    // 注意書き
                    unitLabelCautionText {
                        Text("異色BB、MBの回数は上のボーナス回数を使います")
                        Text("設定変更後とストック高確率中の昇格は、カウント除外を推奨")
                    }

                    // カウントボタン横並び
                    HStack {
                        // 異色BB→ﾛﾘﾛﾘBIG
                        unitCountButtonPercentWithFunc(
                            title: "異色BB→ﾛﾘﾛﾘBIG",
                            count: $twinAngel2.riseCountLoli,
                            color: .blue,
                            bigNumber: $twinAngel2.firstHitCountDiffBb,
                            numberofDicimal: 1,
                            minusBool: $twinAngel2.minusCheck
                        ) { }
                        // MB→超MB
                        unitCountButtonPercentWithFunc(
                            title: "MB→超MB",
                            count: $twinAngel2.riseCountSuperMb,
                            color: .green,
                            bigNumber: $twinAngel2.firstHitCountMb,
                            numberofDicimal: 1,
                            minusBool: $twinAngel2.minusCheck
                        ) { }
                    }

                    // //// 95%信頼区間グラフへのリンク
                    unitNaviLink95Ci(
                        Ci95view: AnyView(
                            twinAngel2View95Ci(
                                twinAngel2: twinAngel2,
                                selection: 8,
                            )
                        )
                    )

                    // //// 設定期待値へのリンク
                    unitNaviLinkBayes {
                        twinAngel2ViewBayes(
                            twinAngel2: twinAngel2,
                        )
                    }
                } label: {
                    Text("カウント")
                        .foregroundStyle(Color.blue)
                }
            } header: {
                Text("特殊ボーナスへの昇格")
            }
        }
        // //// バッジのリセット
        .resetBadgeOnAppear($common.twinAngel2MenuFirstHitBadge)
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: twinAngel2.machineName,
                screenClass: screenClass
            )
        }
        .navigationTitle("初当り")
        .navigationBarTitleDisplayMode(.inline)
        // //// 画面の向き情報の取得部分
        .applyOrientationHandling(
            orientation: self.$orientation,
            lastOrientation: self.$lastOrientation,
            scrollViewHeight: self.$scrollViewHeight,
            spaceHeight: self.$spaceHeight,
            lazyVGridCount: self.$lazyVGridCount,
            scrollViewHeightPortrait: self.scrollViewHeightPortrait,
            scrollViewHeightLandscape: self.scrollViewHeightLandscape,
            spaceHeightPortrait: self.spaceHeightPortrait,
            spaceHeightLandscape: self.spaceHeightLandscape,
            lazyVGridCountPortrait: self.lazyVGridCountPortrait,
            lazyVGridCountLandscape: self.lazyVGridCountLandscape
        )
        .toolbar {
            ToolbarItem(placement: .automatic) {
                // //// マイナスチェック
                unitButtonMinusCheck(minusCheck: $twinAngel2.minusCheck)
            }
            ToolbarItem(placement: .automatic) {
                // /// リセット
                unitButtonReset(isShowAlert: $isShowAlert, action: twinAngel2.resetFirstHit)
            }
            ToolbarItem(placement: .keyboard) {
                HStack {
                    Spacer()
                    Button(action: {
                        isFocused = false
                    }, label: {
                        Text("完了")
                            .fontWeight(.bold)
                    })
                }
            }
        }
    }
}

#Preview {
    twinAngel2ViewFirstHit(
        twinAngel2: TwinAngel2(),
    )
    .environmentObject(commonVar())
    .environmentObject(Bayes())
    .environmentObject(InterstitialViewModel())
}
