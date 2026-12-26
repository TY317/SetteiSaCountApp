//
//  twinAngel2ViewNormal.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import SwiftUI

struct twinAngel2ViewNormal: View {
    @EnvironmentObject var common: commonVar
    @EnvironmentObject var bayes: Bayes
    @EnvironmentObject var viewModel: InterstitialViewModel
    @ObservedObject var twinAngel2: TwinAngel2
    @State var isShowDestination: Bool = false
    @State var isShowAlert: Bool = false
    enum TwinAngel2Field: Hashable {
        case game
        case count(Int)
    }
    @FocusState var focusedField: TwinAngel2Field?
    @State var selectedSegment: String = "小役カウント"
    let segmentList: [String] = ["小役カウント", "重複当選"]
    let kindList: [String] = ["カバン", "🍒", "🍒重複当選"]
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
            // ---- 小役
            Section {
                HStack {
                    // カバン
                    unitResultRatioDenomination2Line(
                        title: "カバン",
                        count: $twinAngel2.koyakuCountKaban,
                        bigNumber: $twinAngel2.normalGame,
                        numberofDicimal: 0,
                        spacerBool: false
                    )
                    // 🍒
                    unitResultRatioDenomination2Line(
                        title: "🍒",
                        count: $twinAngel2.koyakuCountCherry,
                        bigNumber: $twinAngel2.normalGame,
                        numberofDicimal: 0,
                        spacerBool: false
                    )
                    // 🍒重複
                    unitResultRatioPercent2Line(
                        title: "🍒重複",
                        count: $twinAngel2.chofukuCountCherry,
                        bigNumber: $twinAngel2.koyakuCountCherry,
                        numberofDicimal: 0,
                        spacerBool: false
                    )
                }
                .frame(maxWidth: .infinity, alignment: .center)

                // 参考情報）小役確率
                unitLinkButtonViewBuilder(sheetTitle: "小役確率") {
                    HStack(spacing: 0) {
                        unitTableSettingIndex()
                        unitTableDenominate(
                            columTitle: "カバン",
                            denominateList: twinAngel2.ratioKoyakuKaban,
                            numberofDicimal: 0,
                        )
                        unitTableDenominate(
                            columTitle: "🍒",
                            denominateList: twinAngel2.ratioKoyakuCherry,
                            numberofDicimal: 0,
                        )
                        unitTableDenominate(
                            columTitle: "合算",
                            denominateList: twinAngel2.ratioKoyakuSum,
                            numberofDicimal: 0,
                        )
                    }
                }

                // 参考情報）🍒重複当選率
                unitLinkButtonViewBuilder(sheetTitle: "🍒重複当選率") {
                    HStack(spacing: 0) {
                        unitTableSettingIndex()
                        unitTablePercent(
                            columTitle: "🍒",
                            percentList: twinAngel2.ratioChofukuCherry,
                            numberofDicimal: 1,
                        )
                    }
                }

                // カウント
                DisclosureGroup {
                    // セグメントピッカー
                    Picker("", selection: self.$selectedSegment) {
                        ForEach(self.segmentList, id: \.self) { segment in
                            Text(segment)
                        }
                    }
                    .pickerStyle(.segmented)

                    // 小役カウント
                    if self.selectedSegment == self.segmentList[0] {
                        // ゲーム数入力
                        unitTextFieldNumberInputWithUnit(
                            title: "ゲーム数",
                            inputValue: $twinAngel2.normalGame,
                            unitText: "Ｇ",
                        )
                        .focused($focusedField, equals: .game)

                        // カウントボタン横並び
                        HStack {
                            // カバン
                            unitCountButtonDenominateWithFunc(
                                title: "カバン",
                                count: $twinAngel2.koyakuCountKaban,
                                color: .personalSummerLightGreen,
                                bigNumber: $twinAngel2.normalGame,
                                numberofDicimal: 0,
                                minusBool: $twinAngel2.minusCheck
                            ) { }
                            // 🍒
                            unitCountButtonDenominateWithFunc(
                                title: "🍒",
                                count: $twinAngel2.koyakuCountCherry,
                                color: .personalSummerLightRed,
                                bigNumber: $twinAngel2.normalGame,
                                numberofDicimal: 0,
                                minusBool: $twinAngel2.minusCheck
                            ) { }
                        }
                    }
                    // 重複当選
                    else {
                        // 🍒重複当選
                        unitCountButtonPercentWithFunc(
                            title: "🍒重複当選",
                            count: $twinAngel2.chofukuCountCherry,
                            color: .red,
                            bigNumber: $twinAngel2.koyakuCountCherry,
                            numberofDicimal: 0,
                            minusBool: $twinAngel2.minusCheck
                        ) { }
                    }

                    // //// 95%信頼区間グラフへのリンク
                    unitNaviLink95Ci(
                        Ci95view: AnyView(
                            twinAngel2View95Ci(
                                twinAngel2: twinAngel2,
                                selection: 1,
                            )
                        )
                    )

                    // //// 設定期待値へのリンク
                    unitNaviLinkBayes {
                        twinAngel2ViewBayes(
                            twinAngel2: twinAngel2,
                        )
                    }
                } label: {
                    Text("カウント")
                        .foregroundStyle(Color.blue)
                }
            } header: {
                Text("小役")
            }

            // ---- レア役
            Section {
                // 参考情報）レア役停止系
                unitLinkButtonViewBuilder(sheetTitle: "レア役停止系") {
                    twinAngel2TableKoyakuPattern()
                }
            } header: {
                Text("レア役")
            }

            // ---- モード
            Section {
                // 参考情報）高確の示唆
                unitLinkButtonViewBuilder(sheetTitle: "高確の示唆") {
                    VStack(alignment: .leading) {
                        Text("・夕方ステージは高確示唆")
                        Text("・🍒、カバン成立時に高確移行を抽選")
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
            } header: {
                Text("モード")
            }
        }
        // //// バッジのリセット
        .resetBadgeOnAppear($common.twinAngel2MenuNormalBadge)
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: twinAngel2.machineName,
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
                // カウント入力
                UnitToolbarButtonCountDirectInputEnumFocus<TwinAngel2Field, AnyView>(
                    focus: $focusedField,
                    inputView: {
                        AnyView(
                            ForEach(self.kindList.indices, id: \.self) { index in
                                UnitTextFieldNumberInputWithUnitEnumFocus<TwinAngel2Field>(
                                    title: self.kindList[index],
                                    inputValue: bindingCount(index),
                                    focusedField: $focusedField,
                                    thisField: .count(index)
                                )
                            }
                        )
                    }
                )
            }
            ToolbarItem(placement: .automatic) {
                // //// マイナスチェック
                unitButtonMinusCheck(minusCheck: $twinAngel2.minusCheck)
            }
            ToolbarItem(placement: .automatic) {
                // /// リセット
                unitButtonReset(isShowAlert: $isShowAlert, action: twinAngel2.resetNormal)
            }
            ToolbarItem(placement: .keyboard) {
                HStack {
                    Spacer()
                    Button(action: {
                        focusedField = nil
                    }, label: {
                        Text("完了")
                            .fontWeight(.bold)
                    })
                }
            }
        }
    }

    // kindList の並びと対応させる
    private func bindingCount(_ index: Int) -> Binding<Int> {
        switch index {
        case 0: return $twinAngel2.koyakuCountKaban
        case 1: return $twinAngel2.koyakuCountCherry
        case 2: return $twinAngel2.chofukuCountCherry
        default: return .constant(0)
        }
    }
}

#Preview {
    twinAngel2ViewNormal(
        twinAngel2: TwinAngel2(),
    )
    .environmentObject(commonVar())
    .environmentObject(Bayes())
    .environmentObject(InterstitialViewModel())
}
