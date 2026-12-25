//
//  banchoBandukeViewScreen.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import SwiftUI

struct banchoBandukeViewScreen: View {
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

    @State var selectedImageName: String = ""
    let imageNameList: [String] = [
        "banchoBandukeScreen1",
        "banchoBandukeScreen2",
        "banchoBandukeScreen3",
        "banchoBandukeScreen4",
        "banchoBandukeScreen5",
        "banchoBandukeScreen6",
        "banchoBandukeScreen7",
        "banchoBandukeScreen8",
        "banchoBandukeScreen9",
    ]
    let upperBeltTextList: [String] = [
        "日中",
        "雷雲",
        "夕方",
        "宗次郎",
        "応援団",
        "ストレッチ",
        "ビアガール",
        "花火",
        "星空",
    ]
    let lowerBeltTextList: [String] = [
        "デフォルト",
        "250pt以内 or 引き戻し示唆",
        "偶数設定示唆",
        "高設定示唆",
        "設定4 以上濃厚",
        "設定5 示唆",
        "設定6 濃厚",
        "エンディング時のデフォルト",
        "復活濃厚",
    ]
    let flashColorList: [Color] = [
        .blue,
        .gray,
        .orange,
        .yellow,
        .green,
        .cyan,
        .red,
        .brown,
        .purple,
    ]
    let indexList: [Int] = [0,1,2,3,4,5,6,7,8]
    var body: some View {
        List {
            // 画面カウント
            Section {
                VStack {
                    // カウントボタン
                    ScrollView(.horizontal) {
                        HStack(spacing: 20) {
                            ForEach(self.indexList, id: \.self) { index in
                                if self.imageNameList.indices.contains(index) &&
                                    self.upperBeltTextList.indices.contains(index) &&
                                    self.lowerBeltTextList.indices.contains(index) {
                                    unitButtonScreenChoiceVer3(
                                        screen: unitScreenOnlyDisplay(
                                            image: Image(self.imageNameList[index]),
                                            upperBeltText: self.upperBeltTextList[index],
                                            lowerBeltText: self.lowerBeltTextList[index],
                                        ),
                                        screenName: self.imageNameList[index],
                                        selectedScreen: self.$selectedImageName,
                                        count: bindingForScreenCount(index: index),
                                        minusCheck: $banchoBanduke.minusCheck,
                                        action: banchoBanduke.screenSumFunc,
                                    )
                                }
                            }
                        }
                    }
                    .frame(height: common.screenScrollHeight)
                }

                // //// カウント結果
                ForEach(self.indexList, id: \.self) { index in
                    if self.lowerBeltTextList.indices.contains(index) &&
                        self.flashColorList.indices.contains(index) {
                        unitResultCountListPercent(
                            title: self.lowerBeltTextList[index],
                            count: bindingForScreenCount(index: index),
                            flashColor: self.flashColorList[index],
                            bigNumber: $banchoBanduke.screenCountSum,
                            numberofDigit: 0,
                            titleFont: .body,
                        )
                    }
                }

                // 参考情報）ストレッチの出現率
                unitLinkButtonViewBuilder(sheetTitle: "設定5 示唆の出現率") {
                    HStack(spacing: 0) {
                        unitTableSettingIndex()
                        unitTablePercent(
                            columTitle: "設定5 示唆",
                            percentList: banchoBanduke.ratioScreenStretch,
                            numberofDicimal: 0,
                        )
                    }
                }
                .popoverTip(tipVer4150BanchoBandukeStretch())
            } header: {
                unitLabelHeaderScreenCount()
            }
        }
        // //// バッジのリセット
        .resetBadgeOnAppear($common.banchoBandukeMenuScreenBadge)
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: banchoBanduke.machineName,
                screenClass: screenClass
            )
        }
        .navigationTitle("終了画面")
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
                // //// 画面選択解除
                unitButtonToolbarScreenSelectReset(
                    currentKeyword: self.$selectedImageName
                )
            }
            ToolbarItem(placement: .automatic) {
                // //// マイナスチェック
                unitButtonMinusCheck(minusCheck: $banchoBanduke.minusCheck)
            }
            ToolbarItem(placement: .automatic) {
                // /// リセット
                unitButtonReset(isShowAlert: $isShowAlert, action: banchoBanduke.resetScreen)
            }
        }
    }
    func bindingForScreenCount(index: Int) -> Binding<Int> {
        switch index {
        case 0: return $banchoBanduke.screenCount1
        case 1: return $banchoBanduke.screenCount2
        case 2: return $banchoBanduke.screenCount3
        case 3: return $banchoBanduke.screenCount4
        case 4: return $banchoBanduke.screenCount5
        case 5: return $banchoBanduke.screenCount6
        case 6: return $banchoBanduke.screenCount7
        case 7: return $banchoBanduke.screenCount8
        case 8: return $banchoBanduke.screenCount9
        default: return .constant(0)
        }
    }
}

#Preview {
    banchoBandukeViewScreen(
        banchoBanduke: BanchoBanduke(),
    )
    .environmentObject(commonVar())
    .environmentObject(Bayes())
    .environmentObject(InterstitialViewModel())
}
