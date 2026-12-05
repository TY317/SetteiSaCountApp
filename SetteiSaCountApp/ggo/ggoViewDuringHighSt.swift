//
//  ggoViewDuringHighSt.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import SwiftUI

struct ggoViewDuringHighSt: View {
    @EnvironmentObject var common: commonVar
    @EnvironmentObject var bayes: Bayes
    @EnvironmentObject var viewModel: InterstitialViewModel
    @ObservedObject var ggo: Ggo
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

    // セット開始画面
    @State var selectedImageName: String = ""
    let imageNameList: [String] = [
        "ggoSetStart1",
        "ggoSetStart2",
        "ggoSetStart3",
        "ggoSetStart4",
        "ggoSetStart5",
        "ggoSetStart6",
        "ggoSetStart7",
    ]
    let upperBeltTextList: [String] = [
        "レン①",
        "レン②",
        "レン③",
        "レンVSピトフーイ",
        "香蓮&レン",
        "レン&フカ次郎",
        "神崎エルザ",
    ]
    let lowerBeltTextList: [String] = [
        "デフォルト",
        "デフォルト",
        "デフォルト",
        "設定4 以上示唆",
        "設定4 以上濃厚",
        "設定5 以上濃厚",
        "設定6 濃厚",
    ]
    let indexList: [Int] = [0,1,2,3,4,5,6]
    // 結果表示用（レン①〜③はデフォルトにまとめる）
    let resultTitleList: [String] = [
        "デフォルト",
        "設定4 以上示唆",
        "設定4 以上濃厚",
        "設定5 以上濃厚",
        "設定6 濃厚",
    ]
    let flashColorList: [Color] = [
        .blue,
        .green,
        .orange,
        .cyan,
        .purple,
    ]
    let resultIndexList: [Int] = [0,1,2,3,4]

    var body: some View {
        List {
            // ---- セット開始画面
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
                                        minusCheck: $ggo.minusCheck,
                                        action: ggo.setStartSumFunc,
                                    )
                                }
                            }
                        }
                    }
                    .frame(height: common.screenScrollHeight)
                    .popoverTip(tipVer4130GgoSetStart())
                }

                // //// カウント結果
                ForEach(self.resultIndexList, id: \.self) { index in
                    if self.resultTitleList.indices.contains(index) &&
                        self.flashColorList.indices.contains(index) {
                        unitResultCountListPercent(
                            title: self.resultTitleList[index],
                            count: bindingForResultCount(index: index),
                            flashColor: self.flashColorList[index],
                            bigNumber: $ggo.setStartCountSum,
                            numberofDigit: 0,
                            titleFont: .body,
                        )
                    }
                }

                // 参考情報）開始画面振り分け
                unitLinkButtonViewBuilder(sheetTitle: "開始画面振り分け") {
                    VStack(alignment: .leading) {
                        Text("・レンは3種類あり、いずれもデフォルト")
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.bottom)
                    HStack(spacing: 0) {
                        unitTableString(
                            columTitle: "",
                            stringList: self.resultTitleList,
                            maxWidth: 120,
                        )
                        unitTablePercent(
                            columTitle: "設定1",
                            percentList: setStartRatioList(index: 0),
                            numberofDicimal: 1,
                            maxWidth: 65,
                        )
                        unitTablePercent(
                            columTitle: "設定2",
                            percentList: setStartRatioList(index: 1),
                            numberofDicimal: 1,
                            maxWidth: 65,
                        )
                        unitTablePercent(
                            columTitle: "設定3",
                            percentList: setStartRatioList(index: 2),
                            numberofDicimal: 1,
                            maxWidth: 65,
                        )
                    }
                    .padding(.bottom)
                    HStack(spacing: 0) {
                        unitTableString(
                            columTitle: "",
                            stringList: self.resultTitleList,
                            maxWidth: 120,
                        )
                        unitTablePercent(
                            columTitle: "設定4",
                            percentList: setStartRatioList(index: 3),
                            numberofDicimal: 1,
                            maxWidth: 65,
                        )
                        unitTablePercent(
                            columTitle: "設定5",
                            percentList: setStartRatioList(index: 4),
                            numberofDicimal: 1,
                            maxWidth: 65,
                        )
                        unitTablePercent(
                            columTitle: "設定6",
                            percentList: setStartRatioList(index: 5),
                            numberofDicimal: 1,
                            maxWidth: 65,
                        )
                    }
                }

                // //// 設定期待値へのリンク
                unitNaviLinkBayes {
                    ggoViewBayes(
                        ggo: ggo,
                    )
                }
            } header: {
                unitLabelHeaderScreenCount()
            }

        }
        // //// バッジのリセット
        .resetBadgeOnAppear($common.ggoMenuDuringHighStBadge)
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: ggo.machineName,
                screenClass: screenClass
            )
        }
        .navigationTitle("上位ST中")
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
                unitButtonMinusCheck(minusCheck: $ggo.minusCheck)
            }
            ToolbarItem(placement: .automatic) {
                // /// リセット
                unitButtonReset(isShowAlert: $isShowAlert, action: ggo.resetDuringHighSt)
            }
        }
    }
    // 画面ボタン用（レン①〜③はデフォルト共通の setStartCount1 に加算）
    func bindingForScreenCount(index: Int) -> Binding<Int> {
        switch index {
        case 0, 1, 2: return $ggo.setStartCount1
        case 3: return $ggo.setStartCount2
        case 4: return $ggo.setStartCount3
        case 5: return $ggo.setStartCount4
        case 6: return $ggo.setStartCount5
        default: return .constant(0)
        }
    }
    // 結果表示用
    func bindingForResultCount(index: Int) -> Binding<Int> {
        switch index {
        case 0: return $ggo.setStartCount1
        case 1: return $ggo.setStartCount2
        case 2: return $ggo.setStartCount3
        case 3: return $ggo.setStartCount4
        case 4: return $ggo.setStartCount5
        default: return .constant(0)
        }
    }
    // 指定した設定の5種類の出現率を返す（resultTitleList の並びと対応）
    private func setStartRatioList(index: Int) -> [Double] {
        [
            ggo.ratioSetStartRen[index],
            ggo.ratioSetStartPitohui[index],
            ggo.ratioSetStartKaren[index],
            ggo.ratioSetStartFuka[index],
            ggo.ratioSetStartElsa[index],
        ]
    }
}

#Preview {
    ggoViewDuringHighSt(
        ggo: Ggo(),
    )
    .environmentObject(commonVar())
    .environmentObject(Bayes())
    .environmentObject(InterstitialViewModel())
}
