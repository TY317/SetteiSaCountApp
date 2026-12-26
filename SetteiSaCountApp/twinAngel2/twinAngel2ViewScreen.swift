//
//  twinAngel2ViewScreen.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import SwiftUI

struct twinAngel2ViewScreen: View {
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

    @State var selectedImageName: String = ""
    let imageNameList: [String] = [
        "twinAngel2Screen1",
        "twinAngel2Screen2",
        "twinAngel2Screen3",
        "twinAngel2Screen4",
        "twinAngel2Screen5",
        "twinAngel2Screen6",
        "twinAngel2Screen7",
    ]
    let upperBeltTextList: [String] = [
        "連続演出対応画面",
        "ツインエンジェル",
        "テスラ＆ナイン",
        "ミスティナイト",
        "ミニキャラ集合",
        "トゥニエイツ",
        "犬のハート",
    ]
    let lowerBeltTextList: [String] = [
        "デフォルト",
        "???",
        "???",
        "???",
        "???",
        "???",
        "???",
    ]
    let flashColorList: [Color] = [
        .gray,
        .red,
        .blue,
        .purple,
        .yellow,
        .green,
        .pink,
    ]
    @State var selectedMode: String = "ツイン2モード"
    let modeList: [String] = ["ツイン2モード", "BREAKモード"]
    // モードごとに表示する画面（先頭の「右記以外」は両モード共通）
    var indexList: [Int] {
        self.selectedMode == self.modeList[0] ? [0,1,2,3] : [0,4,5,6]
    }
    var body: some View {
        List {
            // 画面カウント
            Section {
                // 注意書き
                unitLabelCautionText {
                    Text("連続演出に対応した画面以外が出れば高設定示唆")
                    Text("示唆の詳細は調査中")
                }

                // モード選択
                Picker("", selection: self.$selectedMode) {
                    ForEach(self.modeList, id: \.self) { mode in
                        Text(mode)
                    }
                }
                .pickerStyle(.segmented)
                .onChange(of: self.selectedMode) {
                    self.selectedImageName = ""
                }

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
                                        minusCheck: $twinAngel2.minusCheck,
                                        action: twinAngel2.screenSumFunc,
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
                            title: index == 0 ? self.lowerBeltTextList[index] : self.upperBeltTextList[index],
                            count: bindingForScreenCount(index: index),
                            flashColor: self.flashColorList[index],
                            bigNumber: $twinAngel2.screenCountSum,
                            numberofDigit: 0,
                            titleFont: .body,
                        )
                    }
                }
            } header: {
                unitLabelHeaderScreenCount()
            }
        }
        // //// バッジのリセット
        .resetBadgeOnAppear($common.twinAngel2MenuScreenBadge)
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: twinAngel2.machineName,
                screenClass: screenClass
            )
        }
        .navigationTitle("ボーナス確定画面")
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
                unitButtonMinusCheck(minusCheck: $twinAngel2.minusCheck)
            }
            ToolbarItem(placement: .automatic) {
                // /// リセット
                unitButtonReset(isShowAlert: $isShowAlert, action: twinAngel2.resetScreen)
            }
        }
    }
    func bindingForScreenCount(index: Int) -> Binding<Int> {
        switch index {
        case 0: return $twinAngel2.screenCount1
        case 1: return $twinAngel2.screenCount2
        case 2: return $twinAngel2.screenCount3
        case 3: return $twinAngel2.screenCount4
        case 4: return $twinAngel2.screenCount5
        case 5: return $twinAngel2.screenCount6
        case 6: return $twinAngel2.screenCount7
        default: return .constant(0)
        }
    }
}

#Preview {
    twinAngel2ViewScreen(
        twinAngel2: TwinAngel2(),
    )
    .environmentObject(commonVar())
    .environmentObject(Bayes())
    .environmentObject(InterstitialViewModel())
}
