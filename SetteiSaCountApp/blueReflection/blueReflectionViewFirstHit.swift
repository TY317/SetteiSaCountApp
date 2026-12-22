//
//  blueReflectionViewFirstHit.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import SwiftUI

struct blueReflectionViewFirstHit: View {
    @EnvironmentObject var common: commonVar
    @EnvironmentObject var bayes: Bayes
    @EnvironmentObject var viewModel: InterstitialViewModel
    @ObservedObject var blueReflection: BlueReflection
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
            // ---- 入力方式（セクションに入れず背景を透明にして上部に置く）
            Picker("", selection: $blueReflection.firstHitInputMode) {
                ForEach(blueReflection.firstHitInputModeList, id: \.self) { mode in
                    Text(mode)
                }
            }
            .pickerStyle(.segmented)
            .listRowBackground(Color.clear)

            // 履歴入力
            if blueReflection.isHistoryInputMode {
                // ---- 履歴登録
                Section {
                    // CZ／AT
                    Picker("", selection: $blueReflection.selectedCategory) {
                        ForEach(blueReflection.categoryList, id: \.self) { category in
                            Text(category)
                        }
                    }
                    .pickerStyle(.segmented)
                    // ゲーム数入力
                    unitTextFieldNumberInputWithUnit(
                        title: "ゲーム数",
                        inputValue: $blueReflection.inputGame,
                        unitText: "Ｇ"
                    )
                    .focused($isFocused)
                    // CZ
                    if blueReflection.selectedCategory == blueReflection.categoryList[0] {
                        unitPickerMenuString(
                            title: "当選契機",
                            selected: $blueReflection.selectedCzTrigger,
                            selectlist: blueReflection.czTriggerList
                        )
                    }
                    // AT
                    else {
                        unitPickerMenuString(
                            title: "当選契機",
                            selected: $blueReflection.selectedAtTrigger,
                            selectlist: blueReflection.atTriggerList
                        )
                        Text("※CZからATに当選した場合は、ゲーム数を0Gで登録してください")
                            .foregroundStyle(Color.secondary)
                            .font(.footnote)
                    }
                    // //// 登録ボタン
                    Button {
                        // マイナスチェック入っていれば最後の1行を削除
                        if blueReflection.minusCheck {
                            blueReflection.removeLastHistory()
                        }
                        // 入っていなければデータ登録
                        else {
                            blueReflection.addHistory()
                        }
                        UINotificationFeedbackGenerator().notificationOccurred(.success)
                    } label: {
                        unitButtonSubmitLabel(minusCheck: blueReflection.minusCheck)
                    }
                } header: {
                    HStack {
                        Text("初当り登録")
                        unitToolbarButtonQuestion {
                            unitExView5body2image(
                                title: "初当り登録",
                                textBody1: "・CZ、ATに当選するごとに、液晶のゲーム数（CZ間ゲーム数）と当選契機を登録してください",
                                textBody2: "・CZからATに当選した場合は、CZを登録したあと、ATを0Gで登録してください",
                                textBody3: "・登録したゲーム数をすべて足して通常ゲーム数とします",
                            )
                        }
                    }
                }

                // ---- 履歴表示
                Section {
                    ScrollView {
                        // //// 配列のデータ数が0以上なら履歴表示
                        let categoryArray = decodeStringArray(from: blueReflection.categoryArrayData)
                        if categoryArray.count > 0 {
                            let gameArray = decodeIntArray(from: blueReflection.gameArrayData)
                            let triggerArray = decodeStringArray(from: blueReflection.triggerArrayData)
                            ForEach(categoryArray.indices, id: \.self) { index in
                                let viewIndex = categoryArray.count - index - 1
                                let isCz = categoryArray[viewIndex] == blueReflection.categoryList[0]
                                HStack {
                                    // ゲーム数
                                    if gameArray.indices.contains(viewIndex) {
                                        Text("\(gameArray[viewIndex])")
                                            .lineLimit(1)
                                            .frame(maxWidth: .infinity)
                                    }
                                    // 種類
                                    Text(categoryArray[viewIndex])
                                        .lineLimit(1)
                                        .frame(maxWidth: .infinity)
                                    // 当選契機
                                    if triggerArray.indices.contains(viewIndex) {
                                        Text(triggerArray[viewIndex])
                                            .lineLimit(1)
                                            .minimumScaleFactor(0.7)
                                            .frame(maxWidth: .infinity)
                                    }
                                }
                                // CZの行はグレー
                                .foregroundStyle(isCz ? Color.secondary : Color.primary)
                                // ATの区間の区切りは赤線（1つ前の登録がATなら区切り）
                                if viewIndex > 0 && categoryArray[viewIndex - 1] == blueReflection.categoryList[1] {
                                    Divider()
                                        .overlay(Color.red)
                                } else {
                                    Divider()
                                }
                            }
                        }
                        // //// 配列のデータ数が0なら履歴なしを表示
                        else {
                            unitLabelHistoryZero()
                        }
                    }
                    .frame(height: self.scrollViewHeight)

                    // 参考情報）通常時のモード
                    unitLinkButtonViewBuilder(sheetTitle: "通常時のモード") {
                        blueReflectionTableMode()
                    }
                } header: {
                    unitHeaderHistoryColumns(
                        column1Bool: false,
                        column2: "ゲーム数",
                        column3: "種類",
                        column4: "当選契機"
                    )
                }

                // ---- 集計結果
                Section {
                    // 通常ゲーム数
                    HStack {
                        Text("通常ゲーム数")
                        Spacer()
                        Text("\(blueReflection.playGameSum)    G")
                            .foregroundStyle(Color.secondary)
                    }

                    // AT初当り確率
                    unitResultRatioDenomination2Line(
                        title: "AT初当り",
                        count: $blueReflection.activeFirstHitCountAt,
                        bigNumber: $blueReflection.activeNormalGame,
                        numberofDicimal: 0,
                    )

                    // 参考情報）初当り確率
                    unitLinkButtonViewBuilder(sheetTitle: "初当り確率") {
                        blueReflectionTableFirstHit(blueReflection: blueReflection)
                    }

                    // //// 95%信頼区間グラフへのリンク
                    unitNaviLink95Ci(
                        Ci95view: AnyView(
                            blueReflectionView95Ci(
                                blueReflection: blueReflection,
                                selection: 6,
                            )
                        )
                    )

                    // //// 設定期待値へのリンク
                    unitNaviLinkBayes {
                        blueReflectionViewBayes(
                            blueReflection: blueReflection,
                        )
                    }
                } header: {
                    Text("集計結果")
                }
            }
            // カウント入力
            else {
                Section {
                    // ゲーム数入力
                    unitTextFieldNumberInputWithUnit(
                        title: "通常ゲーム数",
                        inputValue: $blueReflection.manualNormalGame,
                        unitText: "Ｇ"
                    )
                    .focused($isFocused)

                    // AT
                    unitCountButtonVerticalDenominate(
                        title: "AT",
                        count: $blueReflection.manualFirstHitCountAt,
                        color: .personalSummerLightRed,
                        bigNumber: $blueReflection.manualNormalGame,
                        numberofDicimal: 0,
                        minusBool: $blueReflection.minusCheck
                    )
                } header: {
                    Text("カウント")
                }

                // ---- 集計結果
                Section {
                    // AT初当り確率
                    unitResultRatioDenomination2Line(
                        title: "AT初当り",
                        count: $blueReflection.activeFirstHitCountAt,
                        bigNumber: $blueReflection.activeNormalGame,
                        numberofDicimal: 0,
                    )

                    // 参考情報）初当り確率
                    unitLinkButtonViewBuilder(sheetTitle: "初当り確率") {
                        blueReflectionTableFirstHit(blueReflection: blueReflection)
                    }

                    // //// 95%信頼区間グラフへのリンク
                    unitNaviLink95Ci(
                        Ci95view: AnyView(
                            blueReflectionView95Ci(
                                blueReflection: blueReflection,
                                selection: 6,
                            )
                        )
                    )

                    // //// 設定期待値へのリンク
                    unitNaviLinkBayes {
                        blueReflectionViewBayes(
                            blueReflection: blueReflection,
                        )
                    }
                } header: {
                    Text("集計結果")
                }
            }

            unitClearScrollSectionBinding(spaceHeight: self.$spaceHeight)
        }
        // //// バッジのリセット
        .resetBadgeOnAppear($common.blueReflectionMenuFirstHitBadge)
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: blueReflection.machineName,
                screenClass: screenClass
            )
        }
        .navigationTitle("初当り")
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
                unitButtonMinusCheck(minusCheck: $blueReflection.minusCheck)
            }
            ToolbarItem(placement: .automatic) {
                // /// リセット
                unitButtonReset(isShowAlert: $isShowAlert, action: blueReflection.resetFirstHit)
            }
            ToolbarItem(placement: .keyboard) {
                HStack {
                    Spacer()
                    Button(action: {
                        isFocused = false
                    }, label: {
                        Text("完了")
                            .fontWeight(.bold)
                    })
                }
            }
        }
    }
}


// ///////////////////////
// 参考情報）初当り確率（履歴入力・カウント入力で共用）
// ///////////////////////
struct blueReflectionTableFirstHit: View {
    @ObservedObject var blueReflection: BlueReflection
    var body: some View {
        VStack(alignment: .leading) {
            Text("・CZは全設定共通")
            Text("・初当り合算はCZとATの合算")
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.bottom)
        HStack(spacing: 0) {
            unitTableSettingIndex()
            unitTableDenominate(
                columTitle: "CZ",
                denominateList: blueReflection.ratioFirstHitCz,
                numberofDicimal: 0,
            )
            unitTableDenominate(
                columTitle: "AT",
                denominateList: blueReflection.ratioFirstHitAt,
                numberofDicimal: 0,
            )
            unitTableDenominate(
                columTitle: "合算",
                denominateList: blueReflection.ratioFirstHitSum,
                numberofDicimal: 0,
            )
        }
        .padding(.bottom)

        Text("[リプレイ直撃]")
            .font(.headline)
        Text("・通常時のAT直撃は通常リプレイ成立時のみ抽選（直撃＝リプレイ直撃）")
            .frame(maxWidth: .infinity, alignment: .leading)
        HStack(spacing: 0) {
            unitTableSettingIndex()
            unitTableDenominate(
                columTitle: "リプレイ直撃",
                denominateList: blueReflection.ratioReplayDirect,
                numberofDicimal: 0,
            )
        }
    }
}

#Preview {
    blueReflectionViewFirstHit(
        blueReflection: BlueReflection(),
    )
    .environmentObject(commonVar())
    .environmentObject(Bayes())
    .environmentObject(InterstitialViewModel())
}
