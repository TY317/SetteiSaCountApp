//
//  zegapainViewNormal.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import SwiftUI

struct zegapainViewNormal: View {
    @EnvironmentObject var common: commonVar
    @EnvironmentObject var bayes: Bayes
    @EnvironmentObject var viewModel: InterstitialViewModel
    @ObservedObject var zegapain: Zegapain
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
            // ---- CZ失敗時のシステム移行
            Section {
                // 移行率
                unitResultRatioPercent2Line(
                    title: "移行率",
                    count: $zegapain.czFailSystemCountHit,
                    bigNumber: $zegapain.czFailSystemCountSum,
                    numberofDicimal: 0
                )

                // 参考情報）CZ失敗時のシステム移行
                unitLinkButtonViewBuilder(sheetTitle: "CZ失敗時のゼーガシステム移行") {
                    Text("・CZ失敗時のゼーガシステム移行率に設定差")
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.bottom)
                    HStack(spacing: 0) {
                        unitTableSettingIndex()
                        unitTablePercent(
                            columTitle: "移行率",
                            percentList: zegapain.ratioCzFailSystem,
                            numberofDicimal: 0,
                        )
                    }
                }

                // カウント
                DisclosureGroup {
                    // カウントボタン横並び
                    HStack {
                        // 移行なし
                        unitCountButtonWithoutRatioWithFunc(
                            title: "移行なし",
                            count: $zegapain.czFailSystemCountMiss,
                            color: .personalSummerLightBlue,
                            minusBool: $zegapain.minusCheck) {
                                zegapain.czFailSystemSumFunc()
                            }
                        // 移行あり
                        unitCountButtonWithoutRatioWithFunc(
                            title: "移行あり",
                            count: $zegapain.czFailSystemCountHit,
                            color: .personalSummerLightRed,
                            minusBool: $zegapain.minusCheck) {
                                zegapain.czFailSystemSumFunc()
                            }
                    }

                    // //// 95%信頼区間グラフへのリンク
                    unitNaviLink95Ci(
                        Ci95view: AnyView(
                            zegapainView95Ci(
                                zegapain: zegapain,
                                selection: 1,
                            )
                        )
                    )
                } label: {
                    Text("カウント")
                        .foregroundStyle(Color.blue)
                }
            } header: {
                Text("CZ失敗時のゼーガシステム移行")
            }

            // ---- 小役
            Section {
                // 参考情報）レア役停止系
                unitLinkButtonViewBuilder(sheetTitle: "レア役停止系") {
                    zegapainTableKoyakuPattern()
                }
            } header: {
                Text("小役")
            }

            // ---- サブ液晶の枠色
            Section {
                // 参考情報）サブ液晶のキャラ枠色
                unitLinkButtonViewBuilder(sheetTitle: "サブ液晶のキャラ枠色") {
                    zegapainTableSubLcdFrame()
                }
            } header: {
                Text("サブ液晶の枠色")
            }

            // ---- モード
            Section {
                // 参考情報）超高確モード
                unitLinkButtonViewBuilder(sheetTitle: "超高確モード") {
                    zegapainTableSuperHighMode()
                }
            } header: {
                Text("モード")
            }
        }
        // //// バッジのリセット
        .resetBadgeOnAppear($common.zegapainMenuNormalBadge)
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: zegapain.machineName,
                screenClass: screenClass
            )
        }
        .navigationTitle("通常時")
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
                unitButtonMinusCheck(minusCheck: $zegapain.minusCheck)
            }
            ToolbarItem(placement: .automatic) {
                // /// リセット
                unitButtonReset(isShowAlert: $isShowAlert, action: zegapain.resetNormal)
            }
        }
    }
}


// //// サブ液晶のキャラ枠色
struct zegapainTableSubLcdFrame: View {
    var body: some View {
        VStack {
            Text("・サブ液晶に表示されるキャラの枠色で、ZSレベルまたはCZスルーの残り回数を示唆")
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.bottom)
            HStack(spacing: 0) {
                unitTableString(
                    columTitle: "枠色",
                    stringList: ["白","青","黄","緑","桃","赤","紫","黒"],
                    maxWidth: 50,
                    lineList: [1,2,2,2,2,2,2,1],
                )
                unitTableString(
                    columTitle: "示唆",
                    stringList: [
                        "デフォルト",
                        "ZSレベル2 以上\nor CZスルー残り6回以下",
                        "ZSレベル3 以上\nor CZスルー残り5回以下",
                        "ZSレベル4 以上\nor CZスルー残り4回以下",
                        "ZSレベル5 以上\nor CZスルー残り3回以下",
                        "ZSレベル6 以上\nor CZスルー残り1回以下",
                        "ZSレベル7\nor 次回CZが上位CZ 濃厚",
                        "大チャンス",
                    ],
                    maxWidth: 200,
                    lineList: [1,2,2,2,2,2,2,1],
                    contentFont: .footnote,
                )
            }
        }
    }
}

// //// 超高確モード（移行ゲーム数）
// kitaiList：0=－　2=◯（超高確へ移行）　10=天井（CZ天井）
struct zegapainTableSuperHighMode: View {
    var body: some View {
        VStack {
            VStack(alignment: .leading) {
                Text("・モードA〜Dの4種類で、超高確へ移行するゲーム数を管理")
                Text("・天井到達時はCZに当選")
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.bottom)
            VStack {
                HStack(spacing: 0) {
                    unitTableGameIndex(
                        gameList: [100,200,300,400],
                    )
                    unitTableZoneKitai(columTitle: "モードA", kitaiList: [0,2,0,10])
                    unitTableZoneKitai(columTitle: "モードB", kitaiList: [0,2,2,10])
                    unitTableZoneKitai(columTitle: "モードC", kitaiList: [2,0,2,10])
                    unitTableZoneKitai(columTitle: "モードD", kitaiList: [2,2,2,10])
                }
                Text("・◯：超高確へ移行濃厚")
                    .foregroundStyle(Color.secondary)
                    .font(.caption)
            }
        }
    }
}

#Preview {
    zegapainViewNormal(
        zegapain: Zegapain(),
    )
    .environmentObject(commonVar())
    .environmentObject(Bayes())
    .environmentObject(InterstitialViewModel())
}
