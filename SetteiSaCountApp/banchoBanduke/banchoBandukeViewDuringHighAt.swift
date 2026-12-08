//
//  banchoBandukeViewDuringHighAt.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import SwiftUI

struct banchoBandukeViewDuringHighAt: View {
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
            // ---- 鏡対決
            Section {
                // 発生率
                unitResultRatioPercent2Line(
                    title: "発生率",
                    count: $banchoBanduke.kagamiBattleCountHit,
                    bigNumber: $banchoBanduke.kagamiBattleCountSum,
                    numberofDicimal: 0
                )

                // 参考情報）鏡対決の発生率
                unitLinkButtonViewBuilder(sheetTitle: "鏡対決の発生率") {
                    VStack(alignment: .leading) {
                        Text("・上位AT中の鏡対決の選択率に設定差あり")
                        Text("・奇数設定ほど選ばれやすく、設定5が最も選ばれやすい")
                        Text("[数えるときの注意点]")
                            .font(.title3)
                            .fontWeight(.bold)
                            .padding(.top)
                        Text("・上位AT突入時の初戦は必ず鏡対決になるので除いて数える")
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.bottom)
                    HStack(spacing: 0) {
                        unitTableSettingIndex()
                        unitTablePercent(
                            columTitle: "発生率",
                            percentList: banchoBanduke.ratioKagamiBattle,
                            numberofDicimal: 0,
                        )
                    }
                }

                // カウント
                DisclosureGroup {
                    unitLabelCautionText {
                        Text("・初戦は鏡対決確定のためカウント除外")
                    }
                    // カウントボタン横並び
                    HStack {
                        // その他の対決
                        unitCountButtonWithoutRatioWithFunc(
                            title: "その他",
                            count: $banchoBanduke.kagamiBattleCountMiss,
                            color: .personalSummerLightBlue,
                            minusBool: $banchoBanduke.minusCheck) {
                                banchoBanduke.kagamiBattleSumFunc()
                            }
                        // 鏡対決
                        unitCountButtonWithoutRatioWithFunc(
                            title: "鏡対決",
                            count: $banchoBanduke.kagamiBattleCountHit,
                            color: .personalSummerLightRed,
                            minusBool: $banchoBanduke.minusCheck) {
                                banchoBanduke.kagamiBattleSumFunc()
                            }
                    }

                    // //// 95%信頼区間グラフへのリンク
                    unitNaviLink95Ci(
                        Ci95view: AnyView(
                            banchoBandukeView95Ci(
                                banchoBanduke: banchoBanduke,
                                selection: 6,
                            )
                        )
                    )
                } label: {
                    Text("カウント")
                        .foregroundStyle(Color.blue)
                }
            } header: {
                Text("鏡対決")
            }

            // ---- 絶拳インパクト
            Section {
                // 参考情報）絶拳インパクトの発生率
                unitLinkButtonViewBuilder(sheetTitle: "絶拳インパクトの発生率") {
                    VStack(alignment: .leading) {
                        Text("・ビクトリーチャージエクスタシー中の絶拳インパクトの発生率に設定差あり")
                        Text("・奇数設定ほど発生しやすく、設定5が最も発生しやすい")
                        Text("・設定別の数値は未判明")
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
            } header: {
                Text("絶拳インパクト")
            }
        }
        // //// バッジのリセット
        .resetBadgeOnAppear($common.banchoBandukeMenuDuringHighAtBadge)
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: banchoBanduke.machineName,
                screenClass: screenClass
            )
        }
        .navigationTitle("上位AT")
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
                unitButtonReset(isShowAlert: $isShowAlert, action: banchoBanduke.resetDuringHighAt)
            }
        }
    }
}

#Preview {
    banchoBandukeViewDuringHighAt(
        banchoBanduke: BanchoBanduke(),
    )
    .environmentObject(commonVar())
    .environmentObject(Bayes())
    .environmentObject(InterstitialViewModel())
}
