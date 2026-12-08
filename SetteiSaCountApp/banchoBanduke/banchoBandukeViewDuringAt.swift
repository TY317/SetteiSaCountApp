//
//  banchoBandukeViewDuringAt.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import SwiftUI

struct banchoBandukeViewDuringAt: View {
    @EnvironmentObject var common: commonVar
    @EnvironmentObject var bayes: Bayes
    @EnvironmentObject var viewModel: InterstitialViewModel
    @ObservedObject var banchoBanduke: BanchoBanduke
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
            // ---- ビクトリーチャージ
            Section {
                // 参考情報）金パネルの出現率
                unitLinkButtonViewBuilder(sheetTitle: "金パネルの出現率") {
                    VStack(alignment: .leading) {
                        Text("・書道・ロボコンの金パネルの出現率に設定差あり")
                        Text("・奇数設定ほど出現しやすく、設定5が最も出現しやすい")
                        Text("・設定別の数値は未判明")
                        Text("[数えるときの注意点]")
                            .font(.title3)
                            .fontWeight(.bold)
                            .padding(.top)
                        Text("・金パネルは最初から出ているものだけを数える。レア役で昇格した金パネルは対象外")
                        Text("・青V揃いスタート後や漢技ジャッジ成功後は、報酬の昇格抽選を受けている可能性がある")
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
            } header: {
                Text("ビクトリーチャージ")
            }

            // ---- 伍王像
            Section {
                // 継続率
                unitResultRatioPercent2Line(
                    title: "継続率",
                    count: $banchoBanduke.goouzouContinueCountHit,
                    bigNumber: $banchoBanduke.goouzouContinueCountSum,
                    numberofDicimal: 0
                )

                // 参考情報）伍王像の継続率
                unitLinkButtonViewBuilder(sheetTitle: "伍王像の継続率") {
                    VStack(alignment: .leading) {
                        Text("・継続率に設定差あり")
                        Text("・設定1以外の数値は未判明")
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.bottom)
                    HStack(spacing: 0) {
                        unitTableSettingIndex()
                        unitTablePercent(
                            columTitle: "継続率",
                            percentList: banchoBanduke.ratioGoouzouContinue,
                            numberofDicimal: 0,
                        )
                    }
                }

                // カウント
                DisclosureGroup {
                    // カウントボタン横並び
                    HStack {
                        // 非継続
                        unitCountButtonWithoutRatioWithFunc(
                            title: "非継続",
                            count: $banchoBanduke.goouzouContinueCountMiss,
                            color: .personalSummerLightBlue,
                            minusBool: $banchoBanduke.minusCheck) {
                                banchoBanduke.goouzouContinueSumFunc()
                            }
                        // 継続
                        unitCountButtonWithoutRatioWithFunc(
                            title: "継続",
                            count: $banchoBanduke.goouzouContinueCountHit,
                            color: .personalSummerLightRed,
                            minusBool: $banchoBanduke.minusCheck) {
                                banchoBanduke.goouzouContinueSumFunc()
                            }
                    }

                    // //// 95%信頼区間グラフへのリンク
                    unitNaviLink95Ci(
                        Ci95view: AnyView(
                            banchoBandukeView95Ci(
                                banchoBanduke: banchoBanduke,
                                selection: 4,
                            )
                        )
                    )
                } label: {
                    Text("カウント")
                        .foregroundStyle(Color.blue)
                }
            } header: {
                Text("伍王像")
            }

            // ---- CCCジャッジメント
            Section {
                // 突入率
                unitResultRatioPercent2Line(
                    title: "500枚獲得時 突入率",
                    count: $banchoBanduke.cccEntryCountHit,
                    bigNumber: $banchoBanduke.cccEntryCountSum,
                    numberofDicimal: 0
                )

                // 参考情報）CCCジャッジメントの突入率
                unitLinkButtonViewBuilder(sheetTitle: "CCCジャッジメントの突入率") {
                    VStack(alignment: .leading) {
                        Text("・500枚獲得後の伍王像突破時の突入率に設定差あり")
                        Text("・1000枚以上獲得後やAT8連時は突入濃厚のため数えない")
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.bottom)
                    HStack(spacing: 0) {
                        unitTableSettingIndex()
                        unitTablePercent(
                            columTitle: "突入率",
                            percentList: banchoBanduke.ratioCccEntry,
                            numberofDicimal: 0,
                        )
                    }
                }

                // カウント
                DisclosureGroup {
                    Text("500枚獲得後の伍王像突破時の突入・非突入をカウント")
                        .foregroundStyle(Color.secondary)
                        .font(.caption)
                    // カウントボタン横並び
                    HStack {
                        // 非突入
                        unitCountButtonWithoutRatioWithFunc(
                            title: "非突入",
                            count: $banchoBanduke.cccEntryCountMiss,
                            color: .personalSummerLightBlue,
                            minusBool: $banchoBanduke.minusCheck) {
                                banchoBanduke.cccEntrySumFunc()
                            }
                        // 突入
                        unitCountButtonWithoutRatioWithFunc(
                            title: "突入",
                            count: $banchoBanduke.cccEntryCountHit,
                            color: .personalSummerLightRed,
                            minusBool: $banchoBanduke.minusCheck) {
                                banchoBanduke.cccEntrySumFunc()
                            }
                    }

                    // //// 95%信頼区間グラフへのリンク
                    unitNaviLink95Ci(
                        Ci95view: AnyView(
                            banchoBandukeView95Ci(
                                banchoBanduke: banchoBanduke,
                                selection: 5,
                            )
                        )
                    )
                } label: {
                    Text("カウント")
                        .foregroundStyle(Color.blue)
                }
            } header: {
                Text("CCCジャッジメント")
            }
        }
        // //// バッジのリセット
        .resetBadgeOnAppear($common.banchoBandukeMenuDuringAtBadge)
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: banchoBanduke.machineName,
                screenClass: screenClass
            )
        }
        .navigationTitle("AT中")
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
                unitButtonMinusCheck(minusCheck: $banchoBanduke.minusCheck)
            }
            ToolbarItem(placement: .automatic) {
                // /// リセット
                unitButtonReset(isShowAlert: $isShowAlert, action: banchoBanduke.resetDuringAt)
            }
        }
    }
}

#Preview {
    banchoBandukeViewDuringAt(
        banchoBanduke: BanchoBanduke(),
    )
    .environmentObject(commonVar())
    .environmentObject(Bayes())
    .environmentObject(InterstitialViewModel())
}
