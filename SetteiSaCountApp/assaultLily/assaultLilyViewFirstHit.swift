//
//  assaultLilyViewFirstHit.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import SwiftUI

struct assaultLilyViewFirstHit: View {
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

    var body: some View {
        List {
            // ---- 入力方式（セクションに入れず背景を透明にして上部に置く）
            Picker("", selection: $assaultLily.firstHitInputMode) {
                ForEach(assaultLily.firstHitInputModeList, id: \.self) { mode in
                    Text(mode)
                }
            }
            .pickerStyle(.segmented)
            .listRowBackground(Color.clear)

            // 履歴入力
            if assaultLily.isHistoryInputMode {
                // ---- 履歴登録
                Section {
                    // CZ／ボーナス・AT
                    Picker("", selection: $assaultLily.selectedCategory) {
                        ForEach(assaultLily.categoryList, id: \.self) { category in
                            Text(category)
                        }
                    }
                    .pickerStyle(.segmented)
                    // ゲーム数入力
                    unitTextFieldNumberInputWithUnit(
                        title: "ゲーム数",
                        inputValue: $assaultLily.inputGame,
                        unitText: "Ｇ"
                    )
                    .focused($isFocused)
                    // CZ
                    if assaultLily.selectedCategory == assaultLily.categoryList[0] {
                        unitPickerMenuString(
                            title: "種類",
                            selected: $assaultLily.selectedCzKind,
                            selectlist: assaultLily.czKindList
                        )
                    }
                    // ボーナス・AT
                    else {
                        unitPickerMenuString(
                            title: "種類",
                            selected: $assaultLily.selectedBonusKind,
                            selectlist: assaultLily.bonusKindList
                        )
                        // ボーナスのときだけAT当否を選択
                        if assaultLily.selectedBonusKind == assaultLily.bonusKindList[0] {
                            unitPickerMenuString(
                                title: "AT当否",
                                selected: $assaultLily.selectedAtHit,
                                selectlist: assaultLily.atHitList
                            )
                        }
                    }
                    // //// 登録ボタン
                    Button {
                        // マイナスチェック入っていれば最後の1行を削除
                        if assaultLily.minusCheck {
                            assaultLily.removeLastHistory()
                        }
                        // 入っていなければデータ登録
                        else {
                            assaultLily.addHistory()
                        }
                        UINotificationFeedbackGenerator().notificationOccurred(.success)
                    } label: {
                        unitButtonSubmitLabel(minusCheck: assaultLily.minusCheck)
                    }
                } header: {
                    HStack {
                        Text("初当り登録")
                        unitToolbarButtonQuestion {
                            unitExView5body2image(
                                title: "初当り登録",
                                textBody1: "・CZ、ボーナス、ATに当選するごとに、液晶のゲーム数と種類を登録してください",
                                textBody2: "・CZではゲーム数がリセットされないため、CZ後の初当りは液晶のゲーム数をそのまま入力してください",
                                textBody3: "・ATの回数はAT直撃などに加え、ボーナスからAT当選した回数も含みます",
                            )
                        }
                    }
                }

                // ---- 履歴表示
                Section {
                    ScrollView {
                        // //// 配列のデータ数が0以上なら履歴表示
                        let categoryArray = decodeStringArray(from: assaultLily.categoryArrayData)
                        if categoryArray.count > 0 {
                            let gameArray = decodeIntArray(from: assaultLily.gameArrayData)
                            let kindArray = decodeStringArray(from: assaultLily.kindArrayData)
                            let atHitArray = decodeStringArray(from: assaultLily.atHitArrayData)
                            ForEach(categoryArray.indices, id: \.self) { index in
                                let viewIndex = categoryArray.count - index - 1
                                let isCz = categoryArray[viewIndex] == assaultLily.categoryList[0]
                                HStack {
                                    // ゲーム数（CZは()付きグレー）
                                    if gameArray.indices.contains(viewIndex) {
                                        if isCz {
                                            Text("(\(gameArray[viewIndex]))")
                                                .lineLimit(1)
                                                .frame(maxWidth: .infinity)
                                        } else {
                                            Text("\(gameArray[viewIndex])")
                                                .lineLimit(1)
                                                .frame(maxWidth: .infinity)
                                        }
                                    }
                                    // 種類
                                    if kindArray.indices.contains(viewIndex) {
                                        Text(isCz ? "CZ \(kindArray[viewIndex])" : kindArray[viewIndex])
                                            .lineLimit(1)
                                            .frame(maxWidth: .infinity)
                                    }
                                    // AT当否
                                    if atHitArray.indices.contains(viewIndex) {
                                        Text(atHitArray[viewIndex])
                                            .lineLimit(1)
                                            .frame(maxWidth: .infinity)
                                    }
                                }
                                // CZの行はグレー
                                .foregroundStyle(isCz ? Color.secondary : Color.primary)
                                // ボーナス・ATの区間の区切りは赤線（1つ前の登録がボーナス・ATなら区切り）
                                if viewIndex > 0 && categoryArray[viewIndex - 1] == assaultLily.categoryList[1] {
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
                        column4: "AT当否"
                    )
                }

                // ---- 集計結果
                Section {
                    // 通常ゲーム数
                    HStack {
                        Text("通常ゲーム数")
                        Spacer()
                        Text("\(assaultLily.playGameSum)    G")
                            .foregroundStyle(Color.secondary)
                    }

                    // 確率横並び
                    HStack {
                        // CZ
                        unitResultRatioDenomination2Line(
                            title: "CZ",
                            count: $assaultLily.activeFirstHitCountCz,
                            bigNumber: $assaultLily.activeNormalGame,
                            numberofDicimal: 0,
                            spacerBool: false,
                        )
                        // ボーナス
                        unitResultRatioDenomination2Line(
                            title: "ボーナス",
                            count: $assaultLily.activeFirstHitCountBonus,
                            bigNumber: $assaultLily.activeNormalGame,
                            numberofDicimal: 0,
                            spacerBool: false,
                        )
                        // AT
                        unitResultRatioDenomination2Line(
                            title: "AT",
                            count: $assaultLily.activeFirstHitCountAt,
                            bigNumber: $assaultLily.activeNormalGame,
                            numberofDicimal: 0,
                            spacerBool: false,
                        )
                    }
                    .frame(maxWidth: .infinity, alignment: .center)
                    // ボーナス＋AT合算
                    unitResultRatioDenomination2Line(
                        title: "ボーナス＋AT合算",
                        count: $assaultLily.activeFirstHitCountSum,
                        bigNumber: $assaultLily.activeNormalGame,
                        numberofDicimal: 0,
                    )

                    // 参考情報）初当り確率
                    unitLinkButtonViewBuilder(sheetTitle: "初当り確率") {
//                        VStack(alignment: .leading) {
//                            Text("・ATはボーナス経由を含む")
//                            Text("・CZ、ボーナスは設定1のみ判明")
//                        }
//                        .frame(maxWidth: .infinity, alignment: .leading)
//                        .padding(.bottom)
                        HStack(spacing: 0) {
                            unitTableSettingIndex()
                            unitTableDenominate(
                                columTitle: "CZ",
                                denominateList: assaultLily.ratioFirstHitCz,
                                numberofDicimal: 0,
                            )
                            unitTableDenominate(
                                columTitle: "ボーナス",
                                denominateList: assaultLily.ratioFirstHitBonus,
                                numberofDicimal: 0,
                            )
                            unitTableDenominate(
                                columTitle: "AT",
                                denominateList: assaultLily.ratioFirstHitAt,
                                numberofDicimal: 0,
                            )
                        }
                        HStack(spacing: 0) {
                            unitTableSettingIndex()
                            unitTableDenominate(
                                columTitle: "ボーナス＋AT初当り",
                                denominateList: assaultLily.ratioFirstHitSum,
                                numberofDicimal: 0,
                                maxWidth: 250,
                            )
                        }
                    }

                    // //// 95%信頼区間グラフへのリンク
                    unitNaviLink95Ci(
                        Ci95view: AnyView(
                            assaultLilyView95Ci(
                                assaultLily: assaultLily,
                                selection: 1,
                            )
                        )
                    )

                    // //// 設定期待値へのリンク
                    unitNaviLinkBayes {
                        assaultLilyViewBayes(
                            assaultLily: assaultLily,
                        )
                    }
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
                        inputValue: $assaultLily.manualNormalGame,
                        unitText: "Ｇ"
                    )
                    .focused($isFocused)

                    // カウントボタン横並び
                    HStack {
                        // CZ
                        unitCountButtonVerticalDenominate(
                            title: "CZ",
                            count: $assaultLily.manualFirstHitCountCz,
                            color: .personalSummerLightBlue,
                            bigNumber: $assaultLily.manualNormalGame,
                            numberofDicimal: 0,
                            minusBool: $assaultLily.minusCheck
                        )
                        // ボーナス
                        unitCountButtonVerticalDenominate(
                            title: "ボーナス",
                            count: $assaultLily.manualFirstHitCountBonus,
                            color: .personalSummerLightRed,
                            bigNumber: $assaultLily.manualNormalGame,
                            numberofDicimal: 0,
                            minusBool: $assaultLily.minusCheck
                        )
                        // AT
                        unitCountButtonVerticalDenominate(
                            title: "AT",
                            count: $assaultLily.manualFirstHitCountAt,
                            color: .personalSummerLightPurple,
                            bigNumber: $assaultLily.manualNormalGame,
                            numberofDicimal: 0,
                            minusBool: $assaultLily.minusCheck
                        )
                    }

                    // ボーナス＋AT合算
                    unitResultRatioDenomination2Line(
                        title: "ボーナス＋AT合算",
                        count: $assaultLily.activeFirstHitCountSum,
                        bigNumber: $assaultLily.activeNormalGame,
                        numberofDicimal: 0,
                    )

                    // 参考情報）初当り確率
                    unitLinkButtonViewBuilder(sheetTitle: "初当り確率") {
                        VStack(alignment: .leading) {
                            Text("・ATはボーナス経由を含む")
                            Text("・CZ、ボーナスは設定1のみ判明")
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.bottom)
                        HStack(spacing: 0) {
                            unitTableSettingIndex()
                            unitTableDenominate(
                                columTitle: "CZ",
                                denominateList: assaultLily.ratioFirstHitCz,
                                numberofDicimal: 0,
                            )
                            unitTableDenominate(
                                columTitle: "ボーナス",
                                denominateList: assaultLily.ratioFirstHitBonus,
                                numberofDicimal: 0,
                            )
                            unitTableDenominate(
                                columTitle: "AT",
                                denominateList: assaultLily.ratioFirstHitAt,
                                numberofDicimal: 0,
                            )
                            unitTableDenominate(
                                columTitle: "合算",
                                denominateList: assaultLily.ratioFirstHitSum,
                                numberofDicimal: 0,
                            )
                        }
                    }

                    // //// 95%信頼区間グラフへのリンク
                    unitNaviLink95Ci(
                        Ci95view: AnyView(
                            assaultLilyView95Ci(
                                assaultLily: assaultLily,
                                selection: 1,
                            )
                        )
                    )

                    // //// 設定期待値へのリンク
                    unitNaviLinkBayes {
                        assaultLilyViewBayes(
                            assaultLily: assaultLily,
                        )
                    }
                } header: {
                    Text("カウント")
                }
            }

            // ---- リフレインモード（入力方式に関係なく表示）
            Section {
                // 白7揃い時の当選率
                unitResultRatioPercent2Line(
                    title: "白7揃い時の当選率",
                    count: $assaultLily.refrainHitCount,
                    bigNumber: $assaultLily.refrainWhite7Count,
                    numberofDicimal: 1,
                )
                .popoverTip(tipVer4150AssaultLilyRefrain())

                // 参考情報）リフレインモード
                unitLinkButtonViewBuilder(sheetTitle: "リフレインモード") {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("・滞在中は通常時の初当りがすべてATになる")
                        Text("・ボーナス（赤7揃い）に当選すれば滞在否定")
                        Text("・滞在中のAT突入時は50%で継続")
                        Text("・白7揃い時の当選率に設定差あり")
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.bottom)

                    // 抽選タイミング別の当選率（設定差があるのは白7揃い時のみ）
                    HStack(spacing: 0) {
                        unitTableSettingIndex(titleLine: 2)
                        unitTablePercent(
                            columTitle: "白7揃い時",
                            percentList: assaultLily.ratioRefrainHit,
                            numberofDicimal: 1,
                            titleLine: 2,
                        )
                        unitTablePercent(
                            columTitle: "上位AT中の\nｴﾋﾟｿｰﾄﾞ当選時",
                            percentList: [37.5],
                            numberofDicimal: 0,
                            titleLine: 2,
                            lineList: [6],
                        )
                        unitTablePercent(
                            columTitle: "上位AT\n終了時",
                            percentList: [50.0],
                            numberofDicimal: 0,
                            titleLine: 2,
                            lineList: [6],
                        )
                    }
                }

                // カウント
                DisclosureGroup {
                    // 注意書き
                    unitLabelCautionText {
                        Text("上位AT後、リフレインモード滞在中はカウント除外を推奨")
                    }

                    // カウントボタン横並び
                    HStack {
                        // 白7揃い
                        unitCountButtonWithoutRatioWithFunc(
                            title: "白7揃い",
                            count: $assaultLily.refrainWhite7Count,
                            color: .personalSummerLightPurple,
                            minusBool: $assaultLily.minusCheck) {
                            }
                        // リフレインモード
                        unitCountButtonWithoutRatioWithFunc(
                            title: "リフレインモード",
                            count: $assaultLily.refrainHitCount,
                            color: .purple,
                            minusBool: $assaultLily.minusCheck) {
                            }
                    }
                    
                    // 参考情報）裏ボタンでの確認
                    unitLinkButtonViewBuilder(sheetTitle: "裏ボタンでの確認") {
                        VStack(alignment: .leading, spacing: 10) {
                            Text("・AT突入画面で、白7が揃っている状態でPUSH")
                            Text("・美鈴のボイス「待っていたよ、君を」が発生すればリフレインモード滞在濃厚")
                            Text("・滞在時の50%で発生するため、発生しなくても滞在否定にはならない")
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }

                    // //// 95%信頼区間グラフへのリンク
                    unitNaviLink95Ci(
                        Ci95view: AnyView(
                            assaultLilyView95Ci(
                                assaultLily: assaultLily,
                                selection: 8,
                            )
                        )
                    )

                    // //// 設定期待値へのリンク
                    unitNaviLinkBayes {
                        assaultLilyViewBayes(
                            assaultLily: assaultLily,
                        )
                    }
                } label: {
                    Text("カウント")
                        .foregroundStyle(Color.blue)
                }
            } header: {
                Text("リフレインモード")
            }

            unitClearScrollSectionBinding(spaceHeight: self.$spaceHeight)
        }
        // //// バッジのリセット
        .resetBadgeOnAppear($common.assaultLilyMenuFirstHitBadge)
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: assaultLily.machineName,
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
                unitButtonMinusCheck(minusCheck: $assaultLily.minusCheck)
            }
            ToolbarItem(placement: .automatic) {
                // /// リセット
                unitButtonReset(isShowAlert: $isShowAlert, action: assaultLily.resetFirstHit)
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
    assaultLilyViewFirstHit(
        assaultLily: AssaultLily(),
    )
    .environmentObject(commonVar())
    .environmentObject(Bayes())
    .environmentObject(InterstitialViewModel())
}
