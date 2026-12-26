//
//  tokyoGhoulViewDuringAt.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import SwiftUI

struct tokyoGhoulViewDuringAt: View {
    @EnvironmentObject var common: commonVar
    @EnvironmentObject var bayes: Bayes
    @EnvironmentObject var viewModel: InterstitialViewModel
    @ObservedObject var tokyoGhoul: TokyoGhoul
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
            // ---- 有馬貴将ジャッジメント
            Section {
                // 確率結果
                VStack {
                    // 最終ゲーム成功率
                    unitResultRatioPercent2Line(
                        title: "最終G その他",
                        count: $tokyoGhoul.arimaLastCountHit,
                        bigNumber: $tokyoGhoul.arimaLastCountSum,
                        numberofDicimal: 0,
                        spacerBool: false,
                    )
                }
                .frame(maxWidth: .infinity, alignment: .center)
                .popoverTip(tipVer4150TokyoGhoulArima())

                // 参考情報）有馬貴将ジャッジメント成功率
                unitLinkButtonViewBuilder(sheetTitle: "有馬貴将ジャッジメント成功率") {
                    VStack(alignment: .leading) {
                        Text("・最終ゲームで「その他」が成立した時の成功率と、トータルの成功率が判明")
                        Text("・その他はリプレイ、斜めベル、レア役以外")
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.bottom)
                    HStack(spacing: 0) {
                        unitTableSettingIndex(titleLine: 2)
                        unitTablePercent(
                            columTitle: "最終ゲーム\nその他成立時",
                            percentList: tokyoGhoul.ratioArimaLast,
                            numberofDicimal: 0,
                            titleLine: 2,
                        )
                        unitTablePercent(
                            columTitle: "トータル",
                            percentList: tokyoGhoul.ratioArimaTotal,
                            numberofDicimal: 0,
                            titleLine: 2,
                        )
                    }
                }

                // カウント
                DisclosureGroup {
                    // その他の説明
                    Text("最終ゲームでその他 成立時のみカウント\n※ その他：リプレイ、斜めベル、レア役以外")
                        .foregroundStyle(Color.secondary)
                        .font(.footnote)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    // カウントボタン横並び
                    HStack {
                        // その他 成立
                        unitCountButtonWithoutRatioWithFunc(
                            title: "その他 成立",
                            count: $tokyoGhoul.arimaLastCountSum,
                            color: .personalSummerLightBlue,
                            minusBool: $tokyoGhoul.minusCheck) {
                            }
                        // 成功
                        unitCountButtonWithoutRatioWithFunc(
                            title: "成功",
                            count: $tokyoGhoul.arimaLastCountHit,
                            color: .personalSummerLightRed,
                            minusBool: $tokyoGhoul.minusCheck) {
                            }
                    }

                    // //// 95%信頼区間グラフへのリンク
                    unitNaviLink95Ci(
                        Ci95view: AnyView(
                            tokyoGhoulView95Ci(
                                tokyoGhoul: tokyoGhoul,
                                selection: 7,
                            )
                        )
                    )

                    // //// 設定期待値へのリンク
                    unitNaviLinkBayes {
                        tokyoGhoulViewBayes(
                            tokyoGhoul: tokyoGhoul,
                            bayes: bayes,
                            viewModel: viewModel,
                        )
                    }
                } label: {
                    Text("カウント")
                        .foregroundStyle(Color.blue)
                }
            } header: {
                Text("有馬貴将ジャッジメント")
            }
        }
        // //// バッジのリセット
        .resetBadgeOnAppear($common.tokyoGhoulMenuDuringAtBadge)
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: "東京喰種",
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
                unitButtonMinusCheck(minusCheck: $tokyoGhoul.minusCheck)
            }
            ToolbarItem(placement: .automatic) {
                // /// リセット
                unitButtonReset(isShowAlert: $isShowAlert, action: tokyoGhoul.resetDuringAt)
            }
        }
    }
}

#Preview {
    tokyoGhoulViewDuringAt(
        tokyoGhoul: TokyoGhoul(),
    )
    .environmentObject(commonVar())
    .environmentObject(Bayes())
    .environmentObject(InterstitialViewModel())
}
