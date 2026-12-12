//
//  banchoBandukeViewFirstHit.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import SwiftUI

struct banchoBandukeViewFirstHit: View {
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
            // ---- 入力方式（セクションに入れず背景を透明にして上部に置く）
            Picker("", selection: $banchoBanduke.firstHitInputMode) {
                ForEach(banchoBanduke.firstHitInputModeList, id: \.self) { mode in
                    Text(mode)
                }
            }
            .pickerStyle(.segmented)
            .listRowBackground(Color.clear)

            // 履歴入力
            if banchoBanduke.isHistoryInputMode {
                // ---- 履歴登録
                Section {
                    // 履歴の種類（CZ／AT）
                    Picker("", selection: $banchoBanduke.selectedHistoryKind) {
                        ForEach(banchoBanduke.historyKindList, id: \.self) { kind in
                            Text(kind)
                        }
                    }
                    .pickerStyle(.segmented)

                    // CZ
                    if banchoBanduke.selectedHistoryKind == banchoBanduke.historyKindList[0] {
                        // 押忍pt入力
                        unitTextFieldNumberInputWithUnit(
                            title: "押忍pt",
                            inputValue: $banchoBanduke.inputPoint,
                            unitText: "pt"
                        )
                        .focused($isFocused)
                        // CZ種類
                        unitPickerMenuString(
                            title: "CZ種類",
                            selected: $banchoBanduke.selectedCzKind,
                            selectlist: banchoBanduke.czKindList
                        )
                        // 契機
                        unitPickerMenuString(
                            title: "契機",
                            selected: $banchoBanduke.selectedCzTrigger,
                            selectlist: banchoBanduke.czTriggerList
                        )
                    }
                    // AT
                    else {
                        // ゲーム数入力
                        unitTextFieldNumberInputWithUnit(
                            title: "ゲーム数",
                            inputValue: $banchoBanduke.inputGame,
                            unitText: "Ｇ"
                        )
                        .focused($isFocused)
                        // 契機
                        unitPickerMenuString(
                            title: "契機",
                            selected: $banchoBanduke.selectedAtTrigger,
                            selectlist: banchoBanduke.atTriggerList
                        )
                    }
                    // //// 登録ボタン
                    Button {
                        let isCz = banchoBanduke.selectedHistoryKind == banchoBanduke.historyKindList[0]
                        // マイナスチェック入っていれば最後の1行を削除（CZ・AT問わず）
                        if banchoBanduke.minusCheck {
                            banchoBanduke.removeLastHistory()
                            UINotificationFeedbackGenerator().notificationOccurred(.success)
                        }
                        // 入っていなければデータ登録
                        else {
                            if isCz {
                                banchoBanduke.addCzHistory()
                            } else {
                                banchoBanduke.addAtHistory()
                            }
                            UINotificationFeedbackGenerator().notificationOccurred(.success)
                        }
                    } label: {
                        unitButtonSubmitLabel(minusCheck: banchoBanduke.minusCheck)
                    }
                } header: {
                    HStack {
                        Text("初当り登録")
                        unitToolbarButtonQuestion {
                            unitExView5body2image(
                                title: "初当り登録",
                                textBody1: "・CZはCZに当選するごとに、当選時の押忍ptを登録してください",
                                textBody2: "・ATはATに当選するごとに、前回のATから当選までのゲーム数を登録してください",
                                textBody3: "・AT履歴のゲーム数の合計を通常ゲーム数として、CZ、ATの初当り確率を算出します",
                            )
                        }
                    }
                }

                // ---- 履歴表示
                Section {
                    ScrollView {
                        // //// 配列のデータ数が0以上なら履歴表示
                        let kindArray = decodeStringArray(from: banchoBanduke.kindArrayData)
                        if kindArray.count > 0 {
                            let valueArray = decodeIntArray(from: banchoBanduke.valueArrayData)
                            let czKindArray = decodeStringArray(from: banchoBanduke.czKindArrayData)
                            let triggerArray = decodeStringArray(from: banchoBanduke.triggerArrayData)
                            let startFlagList = banchoBanduke.atIntervalStartFlagList
                            ForEach(kindArray.indices, id: \.self) { index in
                                let viewIndex = kindArray.count - index - 1
                                let isCz = kindArray[viewIndex] == banchoBanduke.historyKindList[0]
                                HStack {
                                    // 押忍pt／ゲーム数
                                    if valueArray.indices.contains(viewIndex) {
                                        Text(isCz ? "\(valueArray[viewIndex])pt" : "\(valueArray[viewIndex])G")
                                            .lineLimit(1)
                                            .frame(maxWidth: .infinity)
                                    }
                                    // 種類（CZはCZ種類、ATは「AT」）
                                    if czKindArray.indices.contains(viewIndex) {
                                        Text(isCz ? banchoBanduke.czKindShortName(czKindArray[viewIndex]) : kindArray[viewIndex])
                                            .lineLimit(1)
                                            .frame(maxWidth: .infinity)
                                    }
                                    // 契機
                                    if triggerArray.indices.contains(viewIndex) {
                                        Text(triggerArray[viewIndex])
                                            .lineLimit(1)
                                            .frame(maxWidth: .infinity)
                                    }
                                }
                                // CZの履歴はグレーで区別
                                .foregroundStyle(isCz ? Color.secondary : Color.primary)
                                // AT区間の区切りは赤線
                                if startFlagList.indices.contains(viewIndex) && startFlagList[viewIndex] {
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
                } header: {
                    unitHeaderHistoryColumns(
                        column1Bool: false,
                        column2: "ゲーム数\n押忍pt",
                        column3: "種類",
                        column4: "契機"
                    )
                }

                // ---- 集計結果
                Section {
                    // 通常ゲーム数
                    HStack {
                        Text("通常ゲーム数")
                        Spacer()
                        Text("\(banchoBanduke.playGameSum)    G")
                            .foregroundStyle(Color.secondary)
                    }

                    // 確率横並び
                    HStack {
                        // CZ
                        unitResultRatioDenomination2Line(
                            title: "CZ",
                            count: $banchoBanduke.firstHitCountCz,
                            bigNumber: $banchoBanduke.playGameSum,
                            numberofDicimal: 0,
                            spacerBool: false,
                        )
                        // AT
                        unitResultRatioDenomination2Line(
                            title: "AT",
                            count: $banchoBanduke.firstHitCountAt,
                            bigNumber: $banchoBanduke.playGameSum,
                            numberofDicimal: 0,
                            spacerBool: false,
                        )
                    }
                    .frame(maxWidth: .infinity, alignment: .center)

                    // 参考情報）初当り確率
                    unitLinkButtonViewBuilder(sheetTitle: "初当り確率") {
                        Text("・偶数設定ほど初当りが軽い")
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.bottom)
                        HStack(spacing: 0) {
                            unitTableSettingIndex()
                            unitTableDenominate(
                                columTitle: "CZ",
                                denominateList: banchoBanduke.ratioFirstHitCz
                            )
                            unitTableDenominate(
                                columTitle: "AT",
                                denominateList: banchoBanduke.ratioFirstHitAt
                            )
                        }
                    }

                    // //// 95%信頼区間グラフへのリンク
                    unitNaviLink95Ci(
                        Ci95view: AnyView(
                            banchoBandukeView95Ci(
                                banchoBanduke: banchoBanduke,
                                selection: 2,
                            )
                        )
                    )

                    // //// 設定期待値へのリンク
                    unitNaviLinkBayes {
                        banchoBandukeViewBayes(
                            banchoBanduke: banchoBanduke,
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
                        inputValue: $banchoBanduke.manualNormalGame,
                        unitText: "Ｇ"
                    )
                    .focused($isFocused)

                    // カウントボタン横並び
                    HStack {
                        // CZ
                        unitCountButtonVerticalDenominate(
                            title: "CZ",
                            count: $banchoBanduke.manualFirstHitCountCz,
                            color: .personalSummerLightBlue,
                            bigNumber: $banchoBanduke.manualNormalGame,
                            numberofDicimal: 0,
                            minusBool: $banchoBanduke.minusCheck
                        )
                        // AT
                        unitCountButtonVerticalDenominate(
                            title: "AT",
                            count: $banchoBanduke.manualFirstHitCountAt,
                            color: .personalSummerLightRed,
                            bigNumber: $banchoBanduke.manualNormalGame,
                            numberofDicimal: 0,
                            minusBool: $banchoBanduke.minusCheck
                        )
                    }

                    // 参考情報）初当り確率
                    unitLinkButtonViewBuilder(sheetTitle: "初当り確率") {
                        Text("・偶数設定ほど初当りが軽い")
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.bottom)
                        HStack(spacing: 0) {
                            unitTableSettingIndex()
                            unitTableDenominate(
                                columTitle: "CZ",
                                denominateList: banchoBanduke.ratioFirstHitCz
                            )
                            unitTableDenominate(
                                columTitle: "AT",
                                denominateList: banchoBanduke.ratioFirstHitAt
                            )
                        }
                    }

                    // //// 95%信頼区間グラフへのリンク
                    unitNaviLink95Ci(
                        Ci95view: AnyView(
                            banchoBandukeView95Ci(
                                banchoBanduke: banchoBanduke,
                                selection: 2,
                            )
                        )
                    )

                    // //// 設定期待値へのリンク
                    unitNaviLinkBayes {
                        banchoBandukeViewBayes(
                            banchoBanduke: banchoBanduke,
                        )
                    }
                } header: {
                    Text("カウント")
                }
            }

            unitClearScrollSectionBinding(spaceHeight: self.$spaceHeight)
        }
        // //// バッジのリセット
        .resetBadgeOnAppear($common.banchoBandukeMenuFirstHitBadge)
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: banchoBanduke.machineName,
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
                unitButtonMinusCheck(minusCheck: $banchoBanduke.minusCheck)
            }
            ToolbarItem(placement: .automatic) {
                // /// リセット
                unitButtonReset(isShowAlert: $isShowAlert, action: banchoBanduke.resetFirstHit)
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

#Preview {
    banchoBandukeViewFirstHit(
        banchoBanduke: BanchoBanduke(),
    )
    .environmentObject(commonVar())
    .environmentObject(Bayes())
    .environmentObject(InterstitialViewModel())
}
