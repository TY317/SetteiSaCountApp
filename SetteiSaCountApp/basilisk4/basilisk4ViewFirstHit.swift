//
//  basilisk4ViewFirstHit.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import SwiftUI

struct basilisk4ViewFirstHit: View {
    @EnvironmentObject var common: commonVar
    @EnvironmentObject var bayes: Bayes
    @EnvironmentObject var viewModel: InterstitialViewModel
    @ObservedObject var basilisk4: Basilisk4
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
            Picker("", selection: $basilisk4.firstHitInputMode) {
                ForEach(basilisk4.firstHitInputModeList, id: \.self) { mode in
                    Text(mode)
                }
            }
            .pickerStyle(.segmented)
            .listRowBackground(Color.clear)

            // 履歴入力
            if basilisk4.isHistoryInputMode {
                // ---- 履歴登録
                Section {
                    // CZ／BT
                    Picker("", selection: $basilisk4.selectedCategory) {
                        ForEach(basilisk4.categoryList, id: \.self) { category in
                            Text(category)
                        }
                    }
                    .pickerStyle(.segmented)
                    // ゲーム数入力
                    unitTextFieldNumberInputWithUnit(
                        title: "ゲーム数",
                        inputValue: $basilisk4.inputGame,
                        unitText: "Ｇ"
                    )
                    .focused($isFocused)
                    // CZ
                    if basilisk4.selectedCategory == basilisk4.categoryList[0] {
                        unitPickerMenuString(
                            title: "種類",
                            selected: $basilisk4.selectedCzKind,
                            selectlist: basilisk4.czKindList
                        )
                    }
                    // BT
                    else {
                        unitPickerMenuString(
                            title: "契機",
                            selected: $basilisk4.selectedBtKind,
                            selectlist: basilisk4.btKindList
                        )
                    }
                    // //// 登録ボタン
                    Button {
                        // マイナスチェック入っていれば最後の1行を削除
                        if basilisk4.minusCheck {
                            basilisk4.removeLastHistory()
                        }
                        // 入っていなければデータ登録
                        else {
                            basilisk4.addHistory()
                        }
                        UINotificationFeedbackGenerator().notificationOccurred(.success)
                    } label: {
                        unitButtonSubmitLabel(minusCheck: basilisk4.minusCheck)
                    }
                } header: {
                    HStack {
                        Text("初当り登録")
                        unitToolbarButtonQuestion {
                            unitExView5body2image(
                                title: "初当り登録",
                                textBody1: "・CZ、BTに当選するごとに、ゲーム数と種類・契機を登録してください",
                                textBody2: "・CZからBTに当選した時は、CZとBTをそれぞれ登録してください",
                                textBody3: "・CZではゲーム数がリセットされないため、CZ後の当選はデータカウンターのゲーム数をそのまま入力してください",
                                textBody4: "・BT終了後32G以内の当選は引き戻し（連チャン継続）となるため、登録しないでください",
                            )
                        }
                    }
                }

                // ---- 履歴表示
                Section {
                    ScrollView {
                        // //// 配列のデータ数が0以上なら履歴表示
                        let categoryArray = decodeStringArray(from: basilisk4.categoryArrayData)
                        if categoryArray.count > 0 {
                            let gameArray = decodeIntArray(from: basilisk4.gameArrayData)
                            let kindArray = decodeStringArray(from: basilisk4.kindArrayData)
                            ForEach(categoryArray.indices, id: \.self) { index in
                                let viewIndex = categoryArray.count - index - 1
                                let isCz = categoryArray[viewIndex] == basilisk4.categoryList[0]
                                let kind = kindArray.indices.contains(viewIndex) ? kindArray[viewIndex] : "-"
                                HStack {
                                    // ゲーム数（CZはリセットされないため括弧付き）
                                    if gameArray.indices.contains(viewIndex) {
                                        Text(isCz ? "(\(gameArray[viewIndex]))" : "\(gameArray[viewIndex])")
                                            .lineLimit(1)
                                            .frame(maxWidth: .infinity)
                                    }
                                    // 種類（CZは開眼・破幻の略称だけ表示）
                                    Text(isCz ? kind : categoryArray[viewIndex])
                                        .lineLimit(1)
                                        .frame(maxWidth: .infinity)
                                    // 契機（BTのみ）
                                    Text(isCz ? "-" : kind)
                                        .lineLimit(1)
                                        .frame(maxWidth: .infinity)
                                }
                                // CZの行はグレー
                                .foregroundStyle(isCz ? Color.secondary : Color.primary)
                                // BT区間は赤線で区切る（1つ古い履歴がBTなら、その間に赤線）
                                if viewIndex > 0 && categoryArray[viewIndex - 1] == basilisk4.categoryList[1] {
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
                        column2: "ゲーム数",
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
                        Text("\(basilisk4.playGameSum)    G")
                            .foregroundStyle(Color.secondary)
                    }

                    // 確率横並び
                    HStack {
                        // CZ
                        unitResultRatioDenomination2Line(
                            title: "CZ",
                            count: $basilisk4.activeFirstHitCountCz,
                            bigNumber: $basilisk4.activeNormalGame,
                            numberofDicimal: 0,
                            spacerBool: false,
                        )
                        // BT
                        unitResultRatioDenomination2Line(
                            title: "BT",
                            count: $basilisk4.activeFirstHitCountBt,
                            bigNumber: $basilisk4.activeNormalGame,
                            numberofDicimal: 0,
                            spacerBool: false,
                        )
                    }
                    .frame(maxWidth: .infinity, alignment: .center)

                    // 参考情報・グラフ・設定期待値
                    self.firstHitLinks
                } header: {
                    Text("集計結果")
                }
            }
            // カウント入力（確率はボタン上に出るので集計結果セクションは無し）
            else {
                Section {
                    // ゲーム数入力
                    unitTextFieldNumberInputWithUnit(
                        title: "通常ゲーム数",
                        inputValue: $basilisk4.manualNormalGame,
                        unitText: "Ｇ"
                    )
                    .focused($isFocused)

                    // カウントボタン横並び
                    HStack {
                        // CZ
                        unitCountButtonVerticalDenominate(
                            title: "CZ",
                            count: $basilisk4.manualFirstHitCountCz,
                            color: .personalSummerLightBlue,
                            bigNumber: $basilisk4.manualNormalGame,
                            numberofDicimal: 0,
                            minusBool: $basilisk4.minusCheck
                        )
                        // BT
                        unitCountButtonVerticalDenominate(
                            title: "BT",
                            count: $basilisk4.manualFirstHitCountBt,
                            color: .personalSummerLightRed,
                            bigNumber: $basilisk4.manualNormalGame,
                            numberofDicimal: 0,
                            minusBool: $basilisk4.minusCheck
                        )
                    }

                    // 参考情報・グラフ・設定期待値
                    self.firstHitLinks
                } header: {
                    Text("カウント")
                }
            }

            // ---- CZ失敗時のボイス
            Section {
                VStack(alignment: .leading, spacing: 10) {
                    Text("・CZ失敗の次ゲームで液晶下部の水晶が光ったら、タッチするかCHANCEボタンを押すとボイスが発生")
                    Text("・示唆内容の詳細は調査中。破幻ラインの示唆も行っている模様")
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            } header: {
                Text("CZ失敗時のボイス")
            }

            unitClearScrollSectionBinding(spaceHeight: self.$spaceHeight)
        }
        // //// バッジのリセット
        .resetBadgeOnAppear($common.basilisk4MenuFirstHitBadge)
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: basilisk4.machineName,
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
                unitButtonMinusCheck(minusCheck: $basilisk4.minusCheck)
            }
            ToolbarItem(placement: .automatic) {
                // /// リセット
                unitButtonReset(isShowAlert: $isShowAlert, action: basilisk4.resetFirstHit)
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

    // //// 参考情報・95%信頼区間グラフ・設定期待値へのリンク（履歴入力とカウント入力で共通）
    @ViewBuilder
    private var firstHitLinks: some View {
        // 参考情報）初当り確率
        unitLinkButtonViewBuilder(sheetTitle: "初当り確率") {
            Text("・CZは開眼チャレンジと破幻チャレンジの合算")
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.bottom)
            HStack(spacing: 0) {
                unitTableSettingIndex()
                unitTableDenominate(
                    columTitle: "CZ",
                    denominateList: basilisk4.ratioFirstHitCz,
                    numberofDicimal: 0,
                )
                unitTableDenominate(
                    columTitle: "BT",
                    denominateList: basilisk4.ratioFirstHitBt,
                    numberofDicimal: 0,
                )
            }
        }

        // //// 95%信頼区間グラフへのリンク
        unitNaviLink95Ci(
            Ci95view: AnyView(
                basilisk4View95Ci(
                    basilisk4: basilisk4,
                    selection: 1,
                )
            )
        )

        // //// 設定期待値へのリンク
        unitNaviLinkBayes {
            basilisk4ViewBayes(
                basilisk4: basilisk4,
            )
        }
    }
}

#Preview {
    basilisk4ViewFirstHit(
        basilisk4: Basilisk4(),
    )
    .environmentObject(commonVar())
    .environmentObject(Bayes())
    .environmentObject(InterstitialViewModel())
}
