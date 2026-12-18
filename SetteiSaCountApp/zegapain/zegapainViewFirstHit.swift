//
//  zegapainViewFirstHit.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import SwiftUI

struct zegapainViewFirstHit: View {
    @EnvironmentObject var common: commonVar
    @EnvironmentObject var bayes: Bayes
    @EnvironmentObject var viewModel: InterstitialViewModel
    @ObservedObject var zegapain: Zegapain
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
    // エピソードの種類
    @State var selectedItem: String = "01 エンタングル"
    let selectList: [String] = [
        "01 エンタングル",
        "06 幻体",
        "09 ウェットダメージ",
        "11 残るまぼろし",
        "20 イェル、シズノ",
        "26 森羅万象・前編",
    ]
    let sisaList: [String] = [
        "デフォルト",
        "偶数示唆",
        "設定3・5 示唆",
        "設定4・6 示唆",
        "設定5 示唆",
        "設定6 示唆",
    ]
    var body: some View {
        List {
            // ---- 入力方式（セクションに入れず背景を透明にして上部に置く）
            Picker("", selection: $zegapain.firstHitInputMode) {
                ForEach(zegapain.firstHitInputModeList, id: \.self) { mode in
                    Text(mode)
                }
            }
            .pickerStyle(.segmented)
            .listRowBackground(Color.clear)

            // 履歴入力
            if zegapain.isHistoryInputMode {
                // ---- 履歴登録
                Section {
                    // ゲーム数入力
                    unitTextFieldNumberInputWithUnit(
                        title: "ゲーム数",
                        inputValue: $zegapain.inputGame,
                        unitText: "Ｇ"
                    )
                    .focused($isFocused)
                    // 種類
                    unitPickerMenuString(
                        title: "種類",
                        selected: $zegapain.selectedKind,
                        selectlist: zegapain.kindList
                    )
                    // ボーナス当否
                    unitPickerMenuString(
                        title: "ボーナス",
                        selected: $zegapain.selectedBonusHit,
                        selectlist: zegapain.bonusHitList
                    )
                    // //// 登録ボタン
                    Button {
                        // マイナスチェック入っていれば最後の1行を削除
                        if zegapain.minusCheck {
                            zegapain.removeLastHistory()
                        }
                        // 入っていなければデータ登録
                        else {
                            zegapain.addHistory()
                        }
                        UINotificationFeedbackGenerator().notificationOccurred(.success)
                    } label: {
                        unitButtonSubmitLabel(minusCheck: zegapain.minusCheck)
                    }
                } header: {
                    HStack {
                        Text("初当り登録")
                        unitToolbarButtonQuestion {
                            unitExView5body2image(
                                title: "初当り登録",
                                textBody1: "・CZ、エピソード、直撃などの初当りごとに、前回の登録からのゲーム数、種類、ボーナス当否を登録してください",
                                textBody2: "・ゲーム数の合計を通常ゲーム数とします",
                                textBody3: "・種類が覚醒、覚醒EX、輪廻の絆の回数をCZ回数、ボーナス当選の回数をボーナス回数として初当り確率を算出します",
                            )
                        }
                    }
                }

                // ---- 履歴表示
                Section {
                    ScrollView {
                        // //// 配列のデータ数が0以上なら履歴表示
                        let kindArray = decodeStringArray(from: zegapain.kindArrayData)
                        if kindArray.count > 0 {
                            let gameArray = decodeIntArray(from: zegapain.gameArrayData)
                            let bonusHitArray = decodeStringArray(from: zegapain.bonusHitArrayData)
                            ForEach(kindArray.indices, id: \.self) { index in
                                let viewIndex = kindArray.count - index - 1
                                HStack {
                                    // ゲーム数
                                    if gameArray.indices.contains(viewIndex) {
                                        Text("\(gameArray[viewIndex])G")
                                            .lineLimit(1)
                                            .frame(maxWidth: .infinity)
                                    }
                                    // 種類
                                    Text(kindArray[viewIndex])
                                        .lineLimit(1)
                                        .frame(maxWidth: .infinity)
                                    // ボーナス当否
                                    if bonusHitArray.indices.contains(viewIndex) {
                                        Text(bonusHitArray[viewIndex])
                                            .lineLimit(1)
                                            .frame(maxWidth: .infinity)
                                    }
                                }
                                Divider()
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
                        column4: "ボーナス"
                    )
                }

                // ---- 集計結果
                Section {
                    // 通常ゲーム数
                    HStack {
                        Text("通常ゲーム数")
                        Spacer()
                        Text("\(zegapain.playGameSum)    G")
                            .foregroundStyle(Color.secondary)
                    }

                    // 確率横並び
                    HStack {
                        // CZ
                        unitResultRatioDenomination2Line(
                            title: "CZ",
                            count: $zegapain.firstHitCountCz,
                            bigNumber: $zegapain.playGameSum,
                            numberofDicimal: 0,
                            spacerBool: false,
                        )
                        // ボーナス
                        unitResultRatioDenomination2Line(
                            title: "ボーナス",
                            count: $zegapain.firstHitCountBonus,
                            bigNumber: $zegapain.playGameSum,
                            numberofDicimal: 0,
                            spacerBool: false,
                        )
                    }
                    .frame(maxWidth: .infinity, alignment: .center)

                    // 参考情報）初当り確率
                    unitLinkButtonViewBuilder(sheetTitle: "初当り確率") {
                        Text("・ボーナス間天井以外の契機で成功濃厚のCZが発生すれば高設定の期待度アップ（ゼーガ目からなら高設定濃厚）")
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.bottom)
                        HStack(spacing: 0) {
                            unitTableSettingIndex()
                            unitTableDenominate(
                                columTitle: "CZ",
                                denominateList: zegapain.ratioFirstHitCz,
                                numberofDicimal: 0,
                            )
                            unitTableDenominate(
                                columTitle: "ボーナス",
                                denominateList: zegapain.ratioFirstHitBonus,
                                numberofDicimal: 0,
                            )
                            unitTableDenominate(
                                columTitle: "エピソード",
                                denominateList: zegapain.ratioEpisode,
                                numberofDicimal: 0,
                                titleLine: 1,
                            )
                        }
                    }

                    // //// 95%信頼区間グラフへのリンク
                    unitNaviLink95Ci(
                        Ci95view: AnyView(
                            zegapainView95Ci(
                                zegapain: zegapain,
                                selection: 2,
                            )
                        )
                    )

                    // //// 設定期待値へのリンク
                    unitNaviLinkBayes {
                        zegapainViewBayes(
                            zegapain: zegapain,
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
                        inputValue: $zegapain.manualNormalGame,
                        unitText: "Ｇ"
                    )
                    .focused($isFocused)

                    // カウントボタン横並び
                    HStack {
                        // CZ
                        unitCountButtonVerticalDenominate(
                            title: "CZ",
                            count: $zegapain.manualFirstHitCountCz,
                            color: .personalSummerLightBlue,
                            bigNumber: $zegapain.manualNormalGame,
                            numberofDicimal: 0,
                            minusBool: $zegapain.minusCheck
                        )
                        // ボーナス
                        unitCountButtonVerticalDenominate(
                            title: "ボーナス",
                            count: $zegapain.manualFirstHitCountBonus,
                            color: .personalSummerLightRed,
                            bigNumber: $zegapain.manualNormalGame,
                            numberofDicimal: 0,
                            minusBool: $zegapain.minusCheck
                        )
                    }

                    // 参考情報）初当り確率
                    unitLinkButtonViewBuilder(sheetTitle: "初当り確率") {
                        Text("・ボーナス間天井以外の契機で成功濃厚のCZが発生すれば高設定の期待度アップ（ゼーガ目からなら高設定濃厚）")
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.bottom)
                        HStack(spacing: 0) {
                            unitTableSettingIndex()
                            unitTableDenominate(
                                columTitle: "CZ",
                                denominateList: zegapain.ratioFirstHitCz,
                                numberofDicimal: 0,
                            )
                            unitTableDenominate(
                                columTitle: "ボーナス",
                                denominateList: zegapain.ratioFirstHitBonus,
                                numberofDicimal: 0,
                            )
                            unitTableDenominate(
                                columTitle: "エピソード\n直撃",
                                denominateList: zegapain.ratioEpisode,
                                numberofDicimal: 0,
                                titleLine: 2,
                            )
                        }
                    }

                    // //// 95%信頼区間グラフへのリンク
                    unitNaviLink95Ci(
                        Ci95view: AnyView(
                            zegapainView95Ci(
                                zegapain: zegapain,
                                selection: 2,
                            )
                        )
                    )

                    // //// 設定期待値へのリンク
                    unitNaviLinkBayes {
                        zegapainViewBayes(
                            zegapain: zegapain,
                        )
                    }
                } header: {
                    Text("カウント")
                }
            }

            // ---- エピソードの種類
            Section {
                // 参考情報）エピソードの示唆
                unitLinkButtonViewBuilder(sheetTitle: "エピソードの示唆") {
                    HStack(spacing: 0) {
                        unitTableString(
                            columTitle: "エピソード",
                            stringList: self.selectList,
                            maxWidth: 200,
                        )
                        unitTableString(
                            columTitle: "示唆",
                            stringList: self.sisaList,
                        )
                    }
                }

                DisclosureGroup {
//                    Text("通常時に直撃したエピソードの種類をカウント")
//                        .foregroundStyle(Color.secondary)
//                        .font(.caption)
                    // サークルピッカー
                    Picker("", selection: self.$selectedItem) {
                        ForEach(self.selectList, id: \.self) { item in
                            Text(item)
                        }
                    }
                    .pickerStyle(.wheel)
                    .frame(height: 150)

                    // //// 示唆＆登録ボタン
                    unitCountSubmitWithResult(
                        title: sisaText(item: self.selectedItem),
                        count: bindingEpisode(item: self.selectedItem),
                        bigNumber: $zegapain.episodeCountSum,
                        flushColor: flushColor(item: self.selectedItem),
                        minusCheck: $zegapain.minusCheck) {
                            zegapain.episodeSumFunc()
                        }

                    // 空白スペース
                    Text("")
                        .listRowBackground(Color(UIColor.systemGroupedBackground))
                        .listRowSeparator(.hidden)

                    // //// カウント結果
                    ForEach(self.selectList, id: \.self) { item in
                        unitResultCountListPercent(
                            title: sisaText(item: item),
                            count: bindingEpisode(item: item),
                            flashColor: flushColor(item: item),
                            bigNumber: $zegapain.episodeCountSum,
                            titleFont: .subheadline,
                        )
                    }
                } label: {
                    Text("カウント")
                        .foregroundStyle(Color.blue)
                }
            } header: {
                Text("エピソードの種類")
            }

            unitClearScrollSectionBinding(spaceHeight: self.$spaceHeight)
        }
        // //// バッジのリセット
        .resetBadgeOnAppear($common.zegapainMenuFirstHitBadge)
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: zegapain.machineName,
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
                unitButtonMinusCheck(minusCheck: $zegapain.minusCheck)
            }
            ToolbarItem(placement: .automatic) {
                // /// リセット
                unitButtonReset(isShowAlert: $isShowAlert, action: zegapain.resetFirstHit)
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

    private func sisaText(item: String) -> String {
        guard let index = self.selectList.firstIndex(of: item), self.sisaList.indices.contains(index) else { return "???" }
        return self.sisaList[index]
    }

    private func bindingEpisode(item: String) -> Binding<Int> {
        switch item {
        case self.selectList[0]: return $zegapain.episodeCount1
        case self.selectList[1]: return $zegapain.episodeCount2
        case self.selectList[2]: return $zegapain.episodeCount3
        case self.selectList[3]: return $zegapain.episodeCount4
        case self.selectList[4]: return $zegapain.episodeCount5
        case self.selectList[5]: return $zegapain.episodeCount6
        default: return .constant(0)
        }
    }

    private func flushColor(item: String) -> Color {
        switch item {
        case self.selectList[0]: return .blue
        case self.selectList[1]: return .orange
        case self.selectList[2]: return .green
        case self.selectList[3]: return .yellow
        case self.selectList[4]: return .cyan
        case self.selectList[5]: return .red
        default: return .gray
        }
    }
}

#Preview {
    zegapainViewFirstHit(
        zegapain: Zegapain(),
    )
    .environmentObject(commonVar())
    .environmentObject(Bayes())
    .environmentObject(InterstitialViewModel())
}
