//
//  sao2ViewDuringAt.swift
//  SetteiSaCountApp
//
//  Created by 横田徹 on 2026/06/07.
//

import SwiftUI

struct sao2ViewDuringAt: View {
    @ObservedObject var sao2: Sao2
    @ObservedObject var bayes: Bayes
    @ObservedObject var viewModel: InterstitialViewModel
    @EnvironmentObject var common: commonVar
    @State var isShowAlert: Bool = false
    var body: some View {
        List {

            // ---- AT開始時のステージ
            Section {
                // 荒野ステージ率
                HStack {
                    unitResultRatioPercent2Line(
                        title: "荒野",
                        count: $sao2.startStageCountHit,
                        bigNumber: $sao2.startStageCountSum,
                        numberofDicimal: 0,
                        spacerBool: false,
                    )
                    unitResultRatioPercent2Line(
                        title: "バギー",
                        count: $sao2.startStageCountMiss,
                        bigNumber: $sao2.startStageCountSum,
                        numberofDicimal: 0,
                        spacerBool: false,
                    )
                }
                .frame(maxWidth: .infinity, alignment: .center)

                // 参考情報）AT開始時のステージ
                unitLinkButtonViewBuilder(sheetTitle: "AT開始時のステージ") {
                    HStack(spacing: 0) {
                        unitTableSettingIndex()
                        unitTablePercent(
                            columTitle: "荒野",
                            percentList: sao2.ratioStartStageKouya
                        )
                        unitTablePercent(
                            columTitle: "バギー",
                            percentList: sao2.ratioStartStageBuggy
                        )
                    }
                }

                // カウント
                DisclosureGroup {
                    // カウントボタン横並び
                    HStack {
                        // 荒野
                        unitCountButtonWithoutRatioWithFunc(
                            title: "荒野",
                            count: $sao2.startStageCountHit,
                            color: .personalSummerLightBlue,
                            minusBool: $sao2.minusCheck) {
                                sao2.startStageSumFunc()
                            }
                        // バギー
                        unitCountButtonWithoutRatioWithFunc(
                            title: "バギー",
                            count: $sao2.startStageCountMiss,
                            color: .personalSpringLightYellow,
                            minusBool: $sao2.minusCheck) {
                                sao2.startStageSumFunc()
                            }
                    }

                    // //// 95%信頼区間グラフへのリンク
                    unitNaviLink95Ci(
                        Ci95view: AnyView(
                            sao2View95Ci(
                                sao2: sao2,
                                selection: 8,
                            )
                        )
                    )

                    // //// 設定期待値へのリンク
                    unitNaviLinkBayes {
                        sao2ViewBayes(
                            sao2: sao2,
                            bayes: bayes,
                            viewModel: viewModel,
                        )
                    }
                } label: {
                    Text("カウント")
                        .foregroundStyle(Color.blue)
                }
            } header: {
                Text("AT開始時のステージ")
            }
            
            // ---- デスガン選択率
            Section {
                // デスガン選択率
                unitResultRatioPercent2Line(
                    title: "デスガン選択率",
                    count: $sao2.deathGunCountHit,
                    bigNumber: $sao2.deathGunCountSum,
                    numberofDicimal: 1
                )

                // 参考情報）デスガン選択率
                unitLinkButtonViewBuilder(sheetTitle: "デスガン選択率") {
                    Text("・スナイパーチャンス1戦目と2戦目の合算での選択率")
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.bottom)
                    HStack(spacing: 0) {
                        unitTableSettingIndex()
                        unitTablePercent(
                            columTitle: "デスガン選択率",
                            percentList: sao2.ratioDeathGun,
                            numberofDicimal: 1,
                        )
                    }
                }
                .popoverTip(tipVer4140Sao2DeathGun())

                // カウント
                DisclosureGroup {
                    Text("・スナイパーチャンス2戦目まで消化した時点で、デスガンのあり・なしをカウントしてください")
                        .foregroundStyle(Color.secondary)
                        .font(.footnote)
                    // カウントボタン横並び
                    HStack {
                        // デスガンなし
                        unitCountButtonWithoutRatioWithFunc(
                            title: "デスガンなし",
                            count: $sao2.deathGunCountMiss,
                            color: .personalSummerLightBlue,
                            minusBool: $sao2.minusCheck) {
                                sao2.deathGunSumFunc()
                            }
                        // デスガンあり
                        unitCountButtonWithoutRatioWithFunc(
                            title: "デスガンあり",
                            count: $sao2.deathGunCountHit,
                            color: .personalSummerLightRed,
                            minusBool: $sao2.minusCheck) {
                                sao2.deathGunSumFunc()
                            }
                    }

                    // //// 95%信頼区間グラフへのリンク
                    unitNaviLink95Ci(
                        Ci95view: AnyView(
                            sao2View95Ci(
                                sao2: sao2,
                                selection: 15,
                            )
                        )
                    )

                    // //// 設定期待値へのリンク
                    unitNaviLinkBayes {
                        sao2ViewBayes(
                            sao2: sao2,
                            bayes: bayes,
                            viewModel: viewModel,
                        )
                    }
                } label: {
                    Text("カウント")
                        .foregroundStyle(Color.blue)
                }
            } header: {
                Text("デスガン選択率")
            }

            // ---- 絶剣の選択率
            Section {
                // 絶剣の選択率
                unitResultRatioPercent2Line(
                    title: "絶剣 選択率",
                    count: $sao2.zekkenCountHit,
                    bigNumber: $sao2.zekkenCountSum,
                    numberofDicimal: 0
                )

                // 参考情報）絶剣の選択率
                unitLinkButtonViewBuilder(sheetTitle: "デスガン成功後の絶剣選択率") {
                    HStack(spacing: 0) {
                        unitTableSettingIndex()
                        unitTablePercent(
                            columTitle: "絶剣の選択率",
                            percentList: sao2.ratioZekken,
                            numberofDicimal: 1,
                        )
                    }
                }
//                .popoverTip(tipVer4130Sao2Zekken())

                // カウント
                DisclosureGroup {
                    // カウントボタン横並び
                    HStack {
                        // 絶剣なし
                        unitCountButtonWithoutRatioWithFunc(
                            title: "絶剣なし",
                            count: $sao2.zekkenCountMiss,
                            color: .personalSummerLightBlue,
                            minusBool: $sao2.minusCheck) {
                                sao2.zekkenSumFunc()
                            }
                        // 絶剣
                        unitCountButtonWithoutRatioWithFunc(
                            title: "絶剣",
                            count: $sao2.zekkenCountHit,
                            color: .personalSummerLightRed,
                            minusBool: $sao2.minusCheck) {
                                sao2.zekkenSumFunc()
                            }
                    }

                    // //// 95%信頼区間グラフへのリンク
                    unitNaviLink95Ci(
                        Ci95view: AnyView(
                            sao2View95Ci(
                                sao2: sao2,
                                selection: 14,
                            )
                        )
                    )

                    // //// 設定期待値へのリンク
                    unitNaviLinkBayes {
                        sao2ViewBayes(
                            sao2: sao2,
                            bayes: bayes,
                            viewModel: viewModel,
                        )
                    }
                } label: {
                    Text("カウント")
                        .foregroundStyle(Color.blue)
                }
            } header: {
                Text("デスガン成功後の絶剣")
            }

            // ---- AT終了時のセット継続率
            Section {
                // セット継続率
                unitResultRatioPercent2Line(
                    title: "セット継続率",
                    count: $sao2.atSetContinueCountHit,
                    bigNumber: $sao2.atSetContinueCountSum,
                    numberofDicimal: 1
                )

                // 参考情報）AT終了時のセット継続率
                unitLinkButtonViewBuilder(sheetTitle: "AT終了時のセット継続率") {
                    Text("・ATの枚数が0枚になるたびに、下表の確率でセット継続を抽選")
                        .frame(maxWidth: .infinity, alignment: .leading)
                    HStack(spacing: 0) {
                        unitTableSettingIndex()
                        unitTablePercent(
                            columTitle: "セット継続率",
                            percentList: sao2.ratioAtSetContinue,
                            numberofDicimal: 1,
                        )
                    }
                }
//                .popoverTip(tipVer4110Sao2AtSetContinue())

                // カウント
                DisclosureGroup {
                    // 注意書き
                    unitLabelCautionText {
                        Text("・内部的に複数セットを持っていることがあるため、楽曲変化など複数セットが見込まれる場合はカウントから除外を推奨")
                    }

                    // カウントボタン横並び
                    HStack {
                        // 継続なし
                        unitCountButtonWithoutRatioWithFunc(
                            title: "継続なし",
                            count: $sao2.atSetContinueCountMiss,
                            color: .personalSummerLightBlue,
                            minusBool: $sao2.minusCheck) {
                                sao2.atSetContinueSumFunc()
                            }
                        // 継続あり
                        unitCountButtonWithoutRatioWithFunc(
                            title: "継続あり",
                            count: $sao2.atSetContinueCountHit,
                            color: .personalSummerLightRed,
                            minusBool: $sao2.minusCheck) {
                                sao2.atSetContinueSumFunc()
                            }
                    }

                    // //// 95%信頼区間グラフへのリンク
                    unitNaviLink95Ci(
                        Ci95view: AnyView(
                            sao2View95Ci(
                                sao2: sao2,
                                selection: 11,
                            )
                        )
                    )

                    // //// 設定期待値へのリンク
                    unitNaviLinkBayes {
                        sao2ViewBayes(
                            sao2: sao2,
                            bayes: bayes,
                            viewModel: viewModel,
                        )
                    }
                } label: {
                    Text("カウント")
                        .foregroundStyle(Color.blue)
                }
            } header: {
                Text("AT終了時のセット継続率")
            }
        }
        // //// バッジのリセット
        .resetBadgeOnAppear($common.sao2MenuDuringAtBadge)
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: sao2.machineName,
                screenClass: screenClass
            )
        }
        .navigationTitle("AT中")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .automatic) {
                // //// マイナスチェック
                unitButtonMinusCheck(minusCheck: $sao2.minusCheck)
            }
            ToolbarItem(placement: .automatic) {
                // /// リセット
                unitButtonReset(isShowAlert: $isShowAlert, action: sao2.resetDuringAt)
            }
        }
    }
}

#Preview {
    sao2ViewDuringAt(
        sao2: Sao2(),
        bayes: Bayes(),
        viewModel: InterstitialViewModel(),
    )
    .environmentObject(commonVar())
}
