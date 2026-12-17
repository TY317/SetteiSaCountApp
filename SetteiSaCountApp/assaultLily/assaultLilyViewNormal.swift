//
//  assaultLilyViewNormal.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import SwiftUI

struct assaultLilyViewNormal: View {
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
        "assaultLilyEyecatch1",
        "assaultLilyEyecatch2",
        "assaultLilyEyecatch3",
        "assaultLilyEyecatch4",
        "assaultLilyEyecatch5",
        "assaultLilyEyecatch6",
        "assaultLilyEyecatch7",
        "assaultLilyEyecatch8",
        "assaultLilyEyecatch9",
        "assaultLilyEyecatch10",
    ]
    let upperBeltTextList: [String] = [
        "梨璃",
        "楓",
        "二水",
        "神琳",
        "雨嘉",
        "梅",
        "夢結",
        "鶴紗",
        "ミリアム",
        "美鈴",
    ]
    let lowerBeltTextList: [String] = [
        "デフォルト",
        "偶数示唆 弱",
        "奇数示唆 弱",
        "偶数&高設定示唆 弱",
        "奇数&高設定示唆 弱",
        "本前兆示唆 中",
        "本前兆示唆 強",
        "ﾘﾌﾚｲﾝﾓｰﾄﾞor高設定示唆 中 ",
        "ﾘﾌﾚｲﾝﾓｰﾄﾞor高設定示唆 強",
        "次回AT濃厚ﾎﾞｰﾅｽ示唆",
    ]
    let flashColorList: [Color] = [
        .gray,
        .red,
        .blue,
        .red,
        .blue,
        .yellow,
        .yellow,
        .purple,
        .purple,
        .green,
    ]
    let indexList: [Int] = [0,1,2,3,4,5,6,7,8,9]
    var body: some View {
        List {
            // ---- アイキャッチ
            Section {
                // 画面と示唆の一覧
                unitLinkButtonViewBuilder(sheetTitle: "アイキャッチでの示唆") {
                    HStack(spacing: 0) {
                        unitTableString(
                            columTitle: "キャラ",
                            stringList: self.upperBeltTextList,
                            maxWidth: 80,
                            lineList: [1,1,1,1,1,1,1,1,1,1],
                        )
                        unitTableString(
                            columTitle: "示唆",
                            stringList: self.lowerBeltTextList,
                            maxWidth: 250,
                            lineList: [1,1,1,1,1,1,1,1,1,1],
                            contentFont: .subheadline,
                        )
                    }
                }

                // カウント
                DisclosureGroup {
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
                                            action: assaultLily.eyecatchSumFunc,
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
                                bigNumber: $assaultLily.eyecatchCountSum,
                                numberofDigit: 0,
                                titleFont: .body,
                            )
                        }
                    }
                } label: {
                    Text("カウント")
                        .foregroundStyle(Color.blue)
                }
            } header: {
                Text("アイキャッチ")
            }
            
            // ---- チケット
            Section {
                unitLinkButtonViewBuilder(sheetTitle: "チケットでの示唆") {
                    Text("通常時に表示されるチケットの色で、規定ゲーム数までの残りゲーム数などを示唆")
                        .padding(.bottom)
                    HStack(spacing: 0) {
                        unitTableString(
                            columTitle: "色",
                            stringList: ["白", "青", "黄", "緑", "赤", "紫", "黒", "虹"],
                            maxWidth: 60,
                            lineList: [1,1,1,1,1,1,1,1],
                        )
                        unitTableString(
                            columTitle: "示唆",
                            stringList: [
                                "デフォルト",
                                "天井800G否定示唆 弱",
                                "天井800G否定示唆 強",
                                "残り300G以内!?",
                                "残り200G以内!?",
                                "残り100G以内!?",
                                "設定2 以上濃厚",
                                "設定6濃厚",
                            ],
                            maxWidth: 250,
                            lineList: [1,1,1,1,1,1,1,1],
                        )
                    }
                }
            } header: {
                Text("チケット")
            }

            // ---- 小役
            Section {
                // レア役停止系
                unitLinkButtonViewBuilder(sheetTitle: "レア役停止系") {
                    assaultLilyTableKoyakuPattern()
                }
            } header: {
                Text("小役")
            }

            // ---- モード
            Section {
                unitLinkButtonViewBuilder(sheetTitle: "リフレインモード") {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("・上位AT終了後などの一部で突入")
                        Text("・滞在中は通常時の初当りがすべてATになる")
                        Text("・ボーナス（赤7揃い）に当選すれば滞在否定")
                        Text("・高設定ほど移行しやすい")
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
            } header: {
                Text("モード")
            }

            unitClearScrollSectionBinding(spaceHeight: self.$spaceHeight)
        }
        // //// バッジのリセット
        .resetBadgeOnAppear($common.assaultLilyMenuNormalBadge)
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: assaultLily.machineName,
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
                unitButtonReset(isShowAlert: $isShowAlert, action: assaultLily.resetNormal)
            }
        }
    }
    func bindingForScreenCount(index: Int) -> Binding<Int> {
        switch index {
        case 0: return $assaultLily.eyecatchCount1
        case 1: return $assaultLily.eyecatchCount2
        case 2: return $assaultLily.eyecatchCount3
        case 3: return $assaultLily.eyecatchCount4
        case 4: return $assaultLily.eyecatchCount5
        case 5: return $assaultLily.eyecatchCount6
        case 6: return $assaultLily.eyecatchCount7
        case 7: return $assaultLily.eyecatchCount8
        case 8: return $assaultLily.eyecatchCount9
        case 9: return $assaultLily.eyecatchCount10
        default: return .constant(0)
        }
    }
}

#Preview {
    assaultLilyViewNormal(
        assaultLily: AssaultLily(),
    )
    .environmentObject(commonVar())
    .environmentObject(Bayes())
    .environmentObject(InterstitialViewModel())
}
