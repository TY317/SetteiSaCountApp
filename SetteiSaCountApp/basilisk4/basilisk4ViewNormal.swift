//
//  basilisk4ViewNormal.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import SwiftUI

struct basilisk4ViewNormal: View {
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

    // レア役からのCZ・BT当選率
    let rareRoleItems: [String] = ["巻物", "強🍒", "強🔔"]
    @State var selectedRareRole: String = "巻物"
    let kyoCherryStateItems: [String] = ["通常", "高確A・B"]
    @State var selectedKyoCherryState: String = "通常"
    let kyoBellStateItems: [String] = ["通常", "高確A", "高確B"]
    @State var selectedKyoBellState: String = "通常"

    var body: some View {
        List {
            // ---- レア役からのCZ・BT当選率
            Section {
                // 確率結果（同じ確率の役は合算。CZ：巻物＋強🔔／BT：強🍒＋強🔔）
                HStack {
                    VStack(spacing: 3) {
                        unitResultRatioPercent2Line(
                            title: "巻物・強🔔→CZ",
                            count: $basilisk4.rareCzCount,
                            bigNumber: $basilisk4.rareCountForCz,
                            numberofDicimal: 0,
                            spacerBool: false,
                            titelFont: .subheadline,
                        )
                        Text("通常・高確A")
                            .font(.caption)
                            .foregroundStyle(Color.secondary)
                    }
                    VStack(spacing: 3) {
                        unitResultRatioPercent2Line(
                            title: "強🍒・強🔔→BT",
                            count: $basilisk4.rareBtCountNormal,
                            bigNumber: $basilisk4.rareCountForBtNormal,
                            numberofDicimal: 0,
                            spacerBool: false,
                            titelFont: .subheadline,
                        )
                        Text("通常")
                            .font(.caption)
                            .foregroundStyle(Color.secondary)
                    }
                    VStack(spacing: 3) {
                        unitResultRatioPercent2Line(
                            title: "強🍒・強🔔→BT",
                            count: $basilisk4.rareBtCountHigh,
                            bigNumber: $basilisk4.rareCountForBtHigh,
                            numberofDicimal: 0,
                            spacerBool: false,
                            titelFont: .subheadline,
                        )
                        Text("高確A・B")
                            .font(.caption)
                            .foregroundStyle(Color.secondary)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .center)

                // 参考情報）レア役からのCZ・BT当選率
                unitLinkButtonViewBuilder(sheetTitle: "レア役からのCZ・BT当選率") {
                    Text("[巻物・強🔔からのCZ当選率]")
                        .font(.headline)
                    HStack(spacing: 0) {
                        unitTableSettingIndex()
                        unitTablePercent(
                            columTitle: "通常・高確A",
                            percentList: basilisk4.ratioRareCz,
                            numberofDicimal: 0,
                        )
                        unitTablePercent(
                            columTitle: "高確B",
                            percentList: basilisk4.ratioRareCzHighB,
                            numberofDicimal: 0,
                            lineList: [6],
                        )
                    }
                    .padding(.bottom)
                    Text("[強🍒・強🔔からのBT直撃率]")
                        .font(.headline)
                    HStack(spacing: 0) {
                        unitTableSettingIndex()
                        unitTablePercent(
                            columTitle: "通常",
                            percentList: basilisk4.ratioRareBtNormal,
                            numberofDicimal: 0,
                        )
                        unitTablePercent(
                            columTitle: "高確A・B",
                            percentList: basilisk4.ratioRareBtHigh,
                            numberofDicimal: 0,
                        )
                    }
                }

                // カウント
                DisclosureGroup {
                    // 役の選択
                    Picker("", selection: self.$selectedRareRole) {
                        ForEach(self.rareRoleItems, id: \.self) { item in
                            Text(item)
                        }
                    }
                    .pickerStyle(.segmented)

                    // 状態の選択（巻物は無し）
                    if self.selectedRareRole == self.rareRoleItems[1] {
                        Picker("", selection: self.$selectedKyoCherryState) {
                            ForEach(self.kyoCherryStateItems, id: \.self) { item in
                                Text(item)
                            }
                        }
                        .pickerStyle(.segmented)
                    } else if self.selectedRareRole == self.rareRoleItems[2] {
                        Picker("", selection: self.$selectedKyoBellState) {
                            ForEach(self.kyoBellStateItems, id: \.self) { item in
                                Text(item)
                            }
                        }
                        .pickerStyle(.segmented)
                    }

                    // 注意書き
                    if self.selectedRareRole == self.rareRoleItems[0] {
                        Text("※高確B中は設定差がないため、カウントから除外してください")
                            .foregroundStyle(Color.secondary)
                            .font(.footnote)
                    } else if self.selectedRareRole == self.rareRoleItems[2] && self.selectedKyoBellState == self.kyoBellStateItems[2] {
                        Text("※高確B中のCZ当選は設定差がないため、CZ当選率の計算には含みません")
                            .foregroundStyle(Color.secondary)
                            .font(.footnote)
                    }

                    // カウントボタン横並び
                    HStack {
                        // 成立
                        if let count = self.rareBinding(kind: 0) {
                            unitCountButtonWithoutRatioWithFunc(
                                title: "\(self.selectedRareRole)成立",
                                count: count,
                                color: self.rareButtonColor(kind: 0),
                                minusBool: $basilisk4.minusCheck) {
                                }
                        }
                        // CZ当選
                        if let count = self.rareBinding(kind: 1) {
                            unitCountButtonWithoutRatioWithFunc(
                                title: "CZ当選",
                                count: count,
                                color: self.rareButtonColor(kind: 1),
                                minusBool: $basilisk4.minusCheck) {
                                }
                        }
                        // BT直撃
                        if let count = self.rareBinding(kind: 2) {
                            unitCountButtonWithoutRatioWithFunc(
                                title: "BT直撃",
                                count: count,
                                color: self.rareButtonColor(kind: 2),
                                minusBool: $basilisk4.minusCheck) {
                                }
                        }
                    }
                    // 役・状態の切替でボタンを作り直す
                    .id(self.selectedRareRole + self.selectedRareState())

                    // 参考情報）高確の示唆演出
                    unitLinkButtonViewBuilder(sheetTitle: "高確の示唆演出") {
                        basilisk4TableKokakuSisa()
                    }

                    // //// 95%信頼区間グラフへのリンク
                    unitNaviLink95Ci(
                        Ci95view: AnyView(
                            basilisk4View95Ci(
                                basilisk4: basilisk4,
                                selection: self.rare95CiTag(),
                            )
                        )
                    )
                    // Ci95viewは@Stateで初回の値を保持するので、選択が変わったら作り直す
                    .id(self.rare95CiTag())
                } label: {
                    Text("カウント")
                        .foregroundStyle(Color.blue)
                }
            } header: {
                Text("レア役からのCZ・BT当選率")
            }

            // ---- 小役
            Section {
                // メインリール
                unitLinkButtonViewBuilder(sheetTitle: "レア役停止系（メインリール）") {
                    basilisk4TableKoyakuPattern()
                }
                // 液晶リール
                unitLinkButtonViewBuilder(sheetTitle: "レア役停止系（液晶リール）") {
                    basilisk4TableKoyakuLcd()
                }
            } header: {
                Text("小役")
            }

            // ---- 状態・モード
            Section {
                // 状態
                unitLinkButtonViewBuilder(sheetTitle: "通常時の状態について") {
                    basilisk4TableState()
                }
                // 高確の示唆演出
                unitLinkButtonViewBuilder(sheetTitle: "高確の示唆演出") {
                    basilisk4TableKokakuSisa()
                }
                // 開眼モード
                unitLinkButtonViewBuilder(sheetTitle: "開眼モードについて") {
                    basilisk4TableKaiganMode()
                }
            } header: {
                Text("状態・モード")
            }

            unitClearScrollSectionBinding(spaceHeight: self.$spaceHeight)
        }
        // //// バッジのリセット
        .resetBadgeOnAppear($common.basilisk4MenuNormalBadge)
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: basilisk4.machineName,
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
                // //// マイナスチェック
                unitButtonMinusCheck(minusCheck: $basilisk4.minusCheck)
            }
            ToolbarItem(placement: .automatic) {
                // /// リセット
                unitButtonReset(isShowAlert: $isShowAlert, action: basilisk4.resetNormal)
            }
        }
    }

    // //// 選択中の役の状態（巻物は状態を分けない）
    private func selectedRareState() -> String {
        switch self.selectedRareRole {
        case self.rareRoleItems[1]: return self.selectedKyoCherryState
        case self.rareRoleItems[2]: return self.selectedKyoBellState
        default: return ""
        }
    }

    // //// 選択中の役・状態のカウント変数（kind 0:成立 1:CZ当選 2:BT直撃）。対象外は nil
    private func rareBinding(kind: Int) -> Binding<Int>? {
        switch (self.selectedRareRole, self.selectedRareState(), kind) {
        case ("強🍒", "通常", 0): return $basilisk4.kyoCherryCountNormal
        case ("強🍒", "通常", 2): return $basilisk4.kyoCherryBtCountNormal
        case ("強🍒", "高確A・B", 0): return $basilisk4.kyoCherryCountHigh
        case ("強🍒", "高確A・B", 2): return $basilisk4.kyoCherryBtCountHigh
        case ("巻物", "", 0): return $basilisk4.makimonoCount
        case ("巻物", "", 1): return $basilisk4.makimonoCzCount
        case ("強🔔", "通常", 0): return $basilisk4.kyoBellCountNormal
        case ("強🔔", "通常", 1): return $basilisk4.kyoBellCzCountNormal
        case ("強🔔", "通常", 2): return $basilisk4.kyoBellBtCountNormal
        case ("強🔔", "高確A", 0): return $basilisk4.kyoBellCountHighA
        case ("強🔔", "高確A", 1): return $basilisk4.kyoBellCzCountHighA
        case ("強🔔", "高確A", 2): return $basilisk4.kyoBellBtCountHighA
        case ("強🔔", "高確B", 0): return $basilisk4.kyoBellCountHighB
        case ("強🔔", "高確B", 1): return $basilisk4.kyoBellCzCountHighB
        case ("強🔔", "高確B", 2): return $basilisk4.kyoBellBtCountHighB
        default: return nil
        }
    }

    // //// ボタンの色（kind 0:成立 1:CZ当選 2:BT直撃）
    // 成立は役ごとに色の系統を変え、状態の切替で 淡色→ソリッド→別のソリッド と変える
    private func rareButtonColor(kind: Int) -> Color {
        let stateIndex: Int
        switch self.selectedRareState() {
        case "高確A・B", "高確A": stateIndex = 1
        case "高確B": stateIndex = 2
        default: stateIndex = 0
        }
        switch (kind, self.selectedRareRole) {
        case (0, "巻物"): return .personalSummerLightGreen
        case (0, "強🍒"): return [.personalSummerLightRed, .red, .red][stateIndex]
        case (0, _): return [.personalSpringLightYellow, .yellow, .orange][stateIndex]
        case (1, _): return [.personalSummerLightBlue, .blue, .cyan][stateIndex]
        default: return [.personalSummerLightPurple, .purple, .pink][stateIndex]
        }
    }

    // //// 選択中の役・状態の95Ciタグ（3:CZ当選率 4:BT直撃率 通常 5:BT直撃率 高確A・B）
    private func rare95CiTag() -> Int {
        switch (self.selectedRareRole, self.selectedRareState()) {
        case ("強🍒", "通常"): return 4
        case ("強🍒", "高確A・B"): return 5
        case ("強🔔", "高確B"): return 5
        default: return 3
        }
    }
}


// ///////////////////////
// 参考情報）レア役停止系（液晶リール）
// ///////////////////////
struct basilisk4TableKoyakuLcd: View {
    var body: some View {
        HStack(spacing: 0) {
            unitTableString(
                columTitle: "小役",
                stringList: ["弱🍒", "強🍒", "チャンス🔔", "強🔔", "巻物", "ﾁｬﾝｽ目", "同色リプレイ"],
                maxWidth: 120,
                lineList: [1,1,2,1,1,3,2],
            )
            unitTableString(
                columTitle: "液晶リール",
                stringList: [
                    "🍒が1・2個停止",
                    "🍒が3個停止",
                    "🔔揃い＋赤🔔\n（炎の🔔）1・2個",
                    "赤🔔3個揃い",
                    "巻物揃い",
                    "🔔・🍒非入賞\n＋メインリール\n中リール中段「滅」",
                    "「伊」か「甲」だけの\nリプレイ揃い",
                ],
                maxWidth: 220,
                lineList: [1,1,2,1,1,3,2],
            )
        }
    }
}


// ///////////////////////
// 参考情報）状態
// ///////////////////////
struct basilisk4TableState: View {
    var body: some View {
        VStack(spacing: 15) {
            VStack(alignment: .leading) {
                Text("・CZ・BTの抽選に関わる3種類の状態")
                Text("・高確Aは弱🍒、チャンス🔔、強🍒、強🔔で移行を抽選")
                Text("・高確Bはリプレイ、ハズレで移行を抽選。開眼モードが高いほど移行しやすい")
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            // 状態ごとの特徴
            HStack(spacing: 0) {
                unitTableString(
                    columTitle: "状態",
                    stringList: ["通常", "高確A", "高確B"],
                    maxWidth: 70,
                    lineList: [1,2,3],
                )
                unitTableString(
                    columTitle: "特徴",
                    stringList: [
                        "基本の状態",
                        "BT当選率アップ",
                        "BT・CZ当選率アップ\nレア役以外でも\nCZを抽選",
                    ],
                    maxWidth: 190,
                    lineList: [1,2,3],
                )
                unitTableString(
                    columTitle: "継続G数",
                    stringList: ["-", "15G以上", "5G以上"],
                    maxWidth: 90,
                    lineList: [1,2,3],
                )
            }

            // 示唆
            Text("[示唆]")
                .font(.headline)
            VStack(alignment: .leading) {
                HStack(spacing: 0) {
                    unitTableString(
                        columTitle: "ステージ・出目",
                        stringList: ["甲賀卍谷", "伊賀鍔隠れ", "土岐峠", "弾正屋敷", "駿府城", "液晶リールの\n同色リプレイ"],
                        maxWidth: 150,
                        lineList: [1,1,1,2,1,2],
                    )
                    unitTableString(
                        columTitle: "示唆",
                        stringList: [
                            "基本ステージ",
                            "基本ステージ",
                            "高確A示唆",
                            "BT前兆示唆\n赤月ならチャンス",
                            "本前兆の大チャンス",
                            "高確B当選示唆",
                        ],
                        maxWidth: 200,
                        lineList: [1,1,1,2,1,2],
                    )
                }
                Text("※土岐峠は前兆中に移行することもある")
                    .foregroundStyle(Color.secondary)
                    .font(.caption)
            }
        }
    }
}


// ///////////////////////
// 参考情報）高確の示唆演出
// ///////////////////////
struct basilisk4TableKokakuSisa: View {
    var body: some View {
        VStack(spacing: 15) {
            VStack(alignment: .leading) {
                Text("・下記の演出が発生すれば、対応する高確 or シナリオ中が濃厚")
                Text("・表中のリプレイは通常リプレイ、🔔は共通🔔")
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            // 高確A
            Text("[高確A示唆]")
                .font(.headline)
            HStack(spacing: 0) {
                unitTableString(
                    columTitle: "演出",
                    stringList: [
                        "ステージチェンジ",
                        "弦之介アクション\n（朧アクション）",
                        "刑部酒樽\n（朱絹打ち水）",
                        "甲賀キャラセリフ\n（伊賀キャラセリフ）",
                        "お胡夷と左衛門",
                        "地虫占い",
                        "小四郎木彫り",
                        "夜叉丸と蛍火",
                    ],
                    maxWidth: 150,
                    lineList: [1,2,3,2,3,3,2,3],
                )
                unitTableString(
                    columTitle: "示唆",
                    stringList: [
                        "土岐峠へ移行",
                        "リール回転開始時 or\n第3停止時に告知",
                        "第3停止時に酒樽沢山\n（水瓶から陣五郎）で\nハズレorリプレイor🔔",
                        "青文字で\nハズレorリプレイor🔔",
                        "導入時のチャンスパターン\n（釣りをする将監）で\nハズレ",
                        "第1停止時「平凡」でハズレ\n第3停止時「平凡」で\nリプレイor🔔",
                        "「フクロウ」で\nハズレorリプレイor🔔",
                        "「白」でリプレイor🔔\n第3停止時の夜叉丸セリフ\n「白文字」でハズレ",
                    ],
                    maxWidth: 220,
                    lineList: [1,2,3,2,3,3,2,3],
                )
            }

            // 高確B
            Text("[高確B示唆]")
                .font(.headline)
            HStack(spacing: 0) {
                unitTableString(
                    columTitle: "演出",
                    stringList: [
                        "甲賀（伊賀）\n背景変化",
                        "土岐峠背景変化",
                        "弦之介アクション\n（朧アクション）",
                        "刑部酒樽\n（朱絹打ち水）",
                        "お胡夷と左衛門",
                        "地虫占い",
                        "小四郎木彫り",
                        "夜叉丸と蛍火",
                        "予告音",
                    ],
                    maxWidth: 150,
                    lineList: [2,1,2,3,1,1,2,1,1],
                )
                unitTableString(
                    columTitle: "示唆",
                    stringList: [
                        "「雷」以外でハズレ",
                        "「鳥」でハズレ",
                        "演出導入後（バストアップ）\n→何もなし",
                        "第3停止時に酒樽沢山\n（水瓶から陣五郎）の\n「白」でリプレイor🔔",
                        "「クナイ」でハズレ",
                        "第3停止時「平凡」でハズレ",
                        "第3停止時「カエル」で\nハズレ",
                        "「土産なし」でハズレ",
                        "予告音発生で何もなし",
                    ],
                    maxWidth: 220,
                    lineList: [2,1,2,3,1,1,2,1,1],
                )
            }
        }
    }
}


// ///////////////////////
// 参考情報）開眼モード
// ///////////////////////
struct basilisk4TableKaiganMode: View {
    var body: some View {
        VStack(spacing: 15) {
            VStack(alignment: .leading) {
                Text("・高確Bの抽選に関わるモードで、A〜Eの5種類。高モードほど高確B当選が優遇")
                Text("・CZ,BT終了後に書庫モードをセットし、通常時のリプレイ,チャンス目で昇格抽選")
                Text("・CZ・BT当選まで転落しない")
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            // CZ・BT後のモード
            Text("[CZ・BT後のモード移行]")
                .font(.headline)
            HStack(spacing: 0) {
                unitTableString(
                    columTitle: "状況",
                    stringList: ["強🔔・巻物からの\nCZ終了", "その他のCZ・BT終了", "BT単発終了"],
                    maxWidth: 200,
                    lineList: [2,1,1],
                )
                unitTableString(
                    columTitle: "モード",
                    stringList: ["維持", "再セット", "50%でモードE"],
                    maxWidth: 150,
                    lineList: [2,1,1],
                )
            }

            // 示唆
            Text("[示唆]")
                .font(.headline)
            HStack(spacing: 0) {
                unitTableString(
                    columTitle: "液晶リールの出目",
                    stringList: ["リプレイハサミ目\n（例：伊・甲・伊）"],
                    maxWidth: 180,
                    lineList: [2],
                )
                unitTableString(
                    columTitle: "示唆",
                    stringList: ["モードアップ・\n高モード示唆"],
                    maxWidth: 170,
                    lineList: [2],
                )
            }
        }
    }
}

#Preview {
    basilisk4ViewNormal(
        basilisk4: Basilisk4(),
    )
    .environmentObject(commonVar())
    .environmentObject(Bayes())
    .environmentObject(InterstitialViewModel())
}
