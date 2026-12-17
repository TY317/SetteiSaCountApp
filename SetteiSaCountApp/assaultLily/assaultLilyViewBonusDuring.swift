//
//  assaultLilyViewBonusDuring.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import SwiftUI

struct assaultLilyViewBonusDuring: View {
    @EnvironmentObject var common: commonVar
    @EnvironmentObject var bayes: Bayes
    @EnvironmentObject var viewModel: InterstitialViewModel
    @ObservedObject var assaultLily: AssaultLily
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
        "assaultLilyChance1",
        "assaultLilyChance2",
    ]
    let upperBeltTextList: [String] = [
        "通過A",
        "通過B",
    ]
    let lowerBeltTextList: [String] = [
        "奇数示唆",
        "偶数示唆",
    ]
    let flashColorList: [Color] = [
        .blue,
        .red,
    ]
    let indexList: [Int] = [0,1]
    // 告知の種類
    let yokokuModeList: [String] = ["チャンス告知", "完全告知", "最終告知"]
    @State var selectedYokokuMode: String = "チャンス告知"
    var body: some View {
        List {
            // ---- 告知の種類（セクションに入れず背景を透明にして上部に置く）
            Picker("", selection: self.$selectedYokokuMode) {
                ForEach(self.yokokuModeList, id: \.self) { mode in
                    Text(mode)
                }
            }
            .pickerStyle(.segmented)
            .listRowBackground(Color.clear)

            // チャンス告知
            if self.selectedYokokuMode == self.yokokuModeList[0] {
                Section {
                    Text("チャンス告知中に発生するチャンス予告の通過演出で奇数・偶数を示唆")
                        .foregroundStyle(Color.secondary)
                        .font(.footnote)
                    // カウントボタン
                    VStack {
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
                                            minusCheck: $assaultLily.minusCheck,
                                            action: assaultLily.chanceSumFunc,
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
                                bigNumber: $assaultLily.chanceCountSum,
                                numberofDigit: 0,
                                titleFont: .body,
                            )
                        }
                    }
                } header: {
                    Text("チャンス予告")
                }
            }
            // 完全告知
            else if self.selectedYokokuMode == self.yokokuModeList[1] {
                Section {
                    Text("完全告知中に発生するラムネ予告は、吹き出す泡の色で設定を示唆")
                    HStack(spacing: 0) {
                        unitTableString(
                            columTitle: "泡の色",
                            stringList: ["青", "虹"],
                            lineList: [1,1],
                        )
                        unitTableString(
                            columTitle: "示唆",
                            stringList: ["デフォルト", "設定6濃厚"],
                            lineList: [1,1],
                        )
                    }
                    .frame(maxWidth: .infinity, alignment: .center)
                } header: {
                    Text("ラムネ予告")
                }
            }
            // 最終告知
            else {
                Section {
                    Text("最終告知中のルーン解析予告は、告知時の星の数で設定を示唆")
                    HStack(spacing: 0) {
                        unitTableString(
                            columTitle: "告知",
                            stringList: ["デフォルト告知", "星4告知", "星5告知"],
                            lineList: [1,1,1],
                        )
                        unitTableString(
                            columTitle: "示唆",
                            stringList: ["デフォルト", "設定4以上濃厚", "設定5以上濃厚"],
                            lineList: [1,1,1],
                        )
                    }
                    .frame(maxWidth: .infinity, alignment: .center)
                } header: {
                    Text("ルーン解析予告")
                }
            }

            unitClearScrollSectionBinding(spaceHeight: self.$spaceHeight)
        }
        // //// バッジのリセット
        .resetBadgeOnAppear($common.assaultLilyMenuBonusDuringBadge)
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: assaultLily.machineName,
                screenClass: screenClass
            )
        }
        .navigationTitle("ボーナス中")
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
                unitButtonMinusCheck(minusCheck: $assaultLily.minusCheck)
            }
            ToolbarItem(placement: .automatic) {
                // /// リセット
                unitButtonReset(isShowAlert: $isShowAlert, action: assaultLily.resetBonusDuring)
            }
        }
    }
    func bindingForScreenCount(index: Int) -> Binding<Int> {
        switch index {
        case 0: return $assaultLily.chanceCount1
        case 1: return $assaultLily.chanceCount2
        default: return .constant(0)
        }
    }
}

#Preview {
    assaultLilyViewBonusDuring(
        assaultLily: AssaultLily(),
    )
    .environmentObject(commonVar())
    .environmentObject(Bayes())
    .environmentObject(InterstitialViewModel())
}
