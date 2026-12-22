//
//  blueReflectionViewNormal.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import SwiftUI

struct blueReflectionViewNormal: View {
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

    // フリスペ!メッセージ
    @State var selectedItem: String = "その他"
    let selectList: [String] = [
        "その他",
        "「奇」を含む",
        "「偶」を含む",
        "紫：据え膳食わぬはってね",
        "紫：信じて。想いの可能性を",
        "紫：託したよ。私たちの想い",
        "金：希望の方舟―\"雫世界\"",
    ]
    let sisaList: [String] = [
        "デフォルト",
        "奇数示唆",
        "偶数示唆",
        "設定2以上濃厚",
        "設定3以上濃厚",
        "設定4以上濃厚",
        "設定5以上濃厚",
    ]

    // 引き戻し区間のココロトープ移行率
    let kokoroRoleList: [String] = ["リプレイ", "スイカ"]
    @State var selectedKokoroRole: String = "リプレイ"

    var body: some View {
        List {
            // ---- フリスペ!メッセージ
            Section {
                // 参考情報）フリスペ!メッセージ
                unitLinkButtonViewBuilder(sheetTitle: "フリスペ!メッセージ") {
                    VStack(alignment: .leading) {
                        Text("・リプレイでメーターが貯まり、MAX（10pt）でメッセージを1件獲得")
                        Text("・リフレクションチャンス失敗時やリフレクションチャージ終了後に開封")
                        Text("・実機のメニューで見られるのは前回分のみ。打-WIN LITEなら全履歴を確認できる")
                        Text("・設定6を示唆する「極」はメッセージには出現しない")
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.bottom)
                    HStack(spacing: 0) {
                        unitTableString(
                            columTitle: "メッセージ",
                            stringList: [
                                "「奇」を含む",
                                "「偶」を含む",
                                "紫「据え膳食わぬはってね」",
                                "紫「信じて。想いの可能性を」",
                                "紫「託したよ。私たちの想い」",
                                "金「希望の方舟―\"雫世界\"」",
                            ],
                            maxWidth: 250,
                            contentFont: .footnote,
                        )
                        unitTableString(
                            columTitle: "示唆",
                            stringList: [
                                "奇数示唆",
                                "偶数示唆",
                                "設定2以上濃厚",
                                "設定3以上濃厚",
                                "設定4以上濃厚",
                                "設定5以上濃厚",
                            ],
                            contentFont: .footnote,
                        )
                    }
                    .padding(.bottom)
                    Text("[奇・偶メッセージの文字色]")
                        .font(.headline)
                    HStack(spacing: 0) {
                        unitTableString(
                            columTitle: "文字色",
                            stringList: ["黒", "青", "赤"],
                        )
                        unitTableString(
                            columTitle: "示唆",
                            stringList: [
                                "デフォルト",
                                "チャンス（弱）",
                                "チャンス＋次回CZに期待",
                            ],
                            maxWidth: 250,
                            contentFont: .footnote,
                        )
                    }
                }

                // カウント
                DisclosureGroup {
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
                        count: bindingMessage(item: self.selectedItem),
                        bigNumber: $blueReflection.messageCountSum,
                        flushColor: flushColor(item: self.selectedItem),
                        minusCheck: $blueReflection.minusCheck) {
                            blueReflection.messageSumFunc()
                        }

                    // 空白スペース
                    Text("")
                        .listRowBackground(Color(UIColor.systemGroupedBackground))
                        .listRowSeparator(.hidden)

                    // //// カウント結果
                    ForEach(self.selectList, id: \.self) { item in
                        unitResultCountListPercent(
                            title: sisaText(item: item),
                            count: bindingMessage(item: item),
                            flashColor: flushColor(item: item),
                            bigNumber: $blueReflection.messageCountSum,
                            titleFont: .subheadline,
                        )
                    }

                    // //// 設定期待値へのリンク
                    unitNaviLinkBayes {
                        blueReflectionViewBayes(
                            blueReflection: blueReflection,
                        )
                    }
                } label: {
                    Text("カウント")
                        .foregroundStyle(Color.blue)
                }
            } header: {
                Text("フリスペ!メッセージ")
            }

            // ---- スイカからの変身チャレンジ当選率
            Section {
                unitResultRatioPercent2Line(
                    title: "変身チャレンジ当選率",
                    count: $blueReflection.suikaHenshinCountHit,
                    bigNumber: $blueReflection.suikaHenshinCountSum,
                    numberofDicimal: 1
                )

                // 参考情報）スイカからの変身チャレンジ当選率
                unitLinkButtonViewBuilder(sheetTitle: "スイカからの変身チャレンジ当選率") {
                    VStack(alignment: .leading) {
                        Text("・通常滞在時のスイカで変身チャレンジの当選率に設定差あり")
                        Text("・高確中（ナイトプールなど）は全設定共通で19.9%のため、カウントから除外してください")
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.bottom)
                    HStack(spacing: 0) {
                        unitTableSettingIndex()
                        unitTablePercent(
                            columTitle: "当選率",
                            percentList: blueReflection.ratioSuikaHenshin,
                            numberofDicimal: 1,
                        )
                    }
                }

                // カウント
                DisclosureGroup {
                    Text("※高確中（ナイトプールなど）のスイカはカウントから除外してください")
                        .foregroundStyle(Color.secondary)
                        .font(.footnote)
                    // カウントボタン横並び
                    HStack {
                        unitCountButtonWithoutRatioWithFunc(
                            title: "スイカ",
                            count: $blueReflection.suikaHenshinCountSum,
                            color: .personalSummerLightGreen,
                            minusBool: $blueReflection.minusCheck) {
                            }
                        unitCountButtonWithoutRatioWithFunc(
                            title: "変身チャレンジ",
                            count: $blueReflection.suikaHenshinCountHit,
                            color: .personalSummerLightRed,
                            minusBool: $blueReflection.minusCheck) {
                            }
                    }

                    // //// 95%信頼区間グラフへのリンク
                    unitNaviLink95Ci(
                        Ci95view: AnyView(
                            blueReflectionView95Ci(
                                blueReflection: blueReflection,
                                selection: 1,
                            )
                        )
                    )

                    // //// 設定期待値へのリンク
                    unitNaviLinkBayes {
                        blueReflectionViewBayes(
                            blueReflection: blueReflection,
                        )
                    }
                } label: {
                    Text("カウント")
                        .foregroundStyle(Color.blue)
                }
            } header: {
                Text("スイカからの変身チャレンジ当選率")
            }

            // ---- 引き戻し区間のココロトープ移行率
            Section {
                HStack {
                    unitResultRatioPercent2Line(
                        title: "リプレイ",
                        count: $blueReflection.kokoroReplayCountHit,
                        bigNumber: $blueReflection.kokoroReplayCountSum,
                        numberofDicimal: 1,
                        spacerBool: false,
                    )
                    unitResultRatioPercent2Line(
                        title: "スイカ",
                        count: $blueReflection.kokoroSuikaCountHit,
                        bigNumber: $blueReflection.kokoroSuikaCountSum,
                        numberofDicimal: 1,
                        spacerBool: false,
                    )
                }
                .frame(maxWidth: .infinity, alignment: .center)

                // 参考情報）引き戻し区間のココロトープ移行率
                unitLinkButtonViewBuilder(sheetTitle: "引き戻し区間のココロトープ移行率") {
                    VStack(alignment: .leading) {
                        Text("・AT終了後60G間の引き戻し区間で、リプレイ・スイカ成立時のココロトープ（前兆）移行率に設定差あり")
                        Text("・チャンス目は移行濃厚")
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.bottom)
                    HStack(spacing: 0) {
                        unitTableSettingIndex()
                        unitTablePercent(
                            columTitle: "リプレイ",
                            percentList: blueReflection.ratioKokoroReplay,
                            numberofDicimal: 1,
                        )
                        unitTablePercent(
                            columTitle: "スイカ",
                            percentList: blueReflection.ratioKokoroSuika,
                            numberofDicimal: 1,
                        )
                    }
                }

                // カウント
                DisclosureGroup {
                    Text("引き戻し区間：AT終了後60G間")
                        .foregroundStyle(Color.secondary)
                        .font(.footnote)
                    // 役の選択
                    Picker("", selection: self.$selectedKokoroRole) {
                        ForEach(self.kokoroRoleList, id: \.self) { item in
                            Text(item)
                        }
                    }
                    .pickerStyle(.segmented)
                    // カウントボタン横並び
                    if self.selectedKokoroRole == self.kokoroRoleList[0] {
                        HStack {
                            unitCountButtonWithoutRatioWithFunc(
                                title: "リプレイ",
                                count: $blueReflection.kokoroReplayCountSum,
                                color: .personalSummerLightBlue,
                                minusBool: $blueReflection.minusCheck) {
                                }
                            unitCountButtonWithoutRatioWithFunc(
                                title: "ココロトープ移行",
                                count: $blueReflection.kokoroReplayCountHit,
                                color: .personalSummerLightRed,
                                minusBool: $blueReflection.minusCheck) {
                                }
                        }
                    } else {
                        HStack {
                            unitCountButtonWithoutRatioWithFunc(
                                title: "スイカ",
                                count: $blueReflection.kokoroSuikaCountSum,
                                color: .personalSummerLightGreen,
                                minusBool: $blueReflection.minusCheck) {
                                }
                            unitCountButtonWithoutRatioWithFunc(
                                title: "ココロトープ移行",
                                count: $blueReflection.kokoroSuikaCountHit,
                                color: .personalSummerLightRed,
                                minusBool: $blueReflection.minusCheck) {
                                }
                        }
                    }

                    // //// 95%信頼区間グラフへのリンク
                    unitNaviLink95Ci(
                        Ci95view: AnyView(
                            blueReflectionView95Ci(
                                blueReflection: blueReflection,
                                selection: self.selectedKokoroRole == self.kokoroRoleList[0] ? 2 : 3,
                            )
                        )
                    )

                    // //// 設定期待値へのリンク
                    unitNaviLinkBayes {
                        blueReflectionViewBayes(
                            blueReflection: blueReflection,
                        )
                    }
                } label: {
                    Text("カウント")
                        .foregroundStyle(Color.blue)
                }
            } header: {
                Text("引き戻し区間のココロトープ移行率")
            }

            // ---- AT引き戻し
            Section {
                unitResultRatioPercent2Line(
                    title: "引き戻し率",
                    count: $blueReflection.hikimodoshiCountHit,
                    bigNumber: $blueReflection.hikimodoshiCountSum,
                    numberofDicimal: 0
                )

                // 参考情報）AT引き戻し
                unitLinkButtonViewBuilder(sheetTitle: "AT引き戻し") {
                    VStack(alignment: .leading) {
                        Text("・AT終了後60G間の引き戻し区間で、リプレイ・レア役を契機にATの引き戻しを抽選")
                        Text("・引き戻し区間中は下パネルが明滅")
                        Text("・期待度は平均値")
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.bottom)
                    HStack(spacing: 0) {
                        unitTableSettingIndex()
                        unitTablePercent(
                            columTitle: "引き戻し期待度",
                            percentList: blueReflection.ratioHikimodoshi,
                            numberofDicimal: 0,
                        )
                    }
                }

                // カウント
                DisclosureGroup {
                    Text("引き戻し区間：AT終了後60G間")
                        .foregroundStyle(Color.secondary)
                        .font(.footnote)
                    HStack {
                        unitCountButtonWithoutRatioWithFunc(
                            title: "引き戻しなし",
                            count: $blueReflection.hikimodoshiCountMiss,
                            color: .personalSummerLightBlue,
                            minusBool: $blueReflection.minusCheck) {
                                blueReflection.hikimodoshiSumFunc()
                            }
                        unitCountButtonWithoutRatioWithFunc(
                            title: "引き戻し",
                            count: $blueReflection.hikimodoshiCountHit,
                            color: .personalSummerLightRed,
                            minusBool: $blueReflection.minusCheck) {
                                blueReflection.hikimodoshiSumFunc()
                            }
                    }

                    // //// 95%信頼区間グラフへのリンク
                    unitNaviLink95Ci(
                        Ci95view: AnyView(
                            blueReflectionView95Ci(
                                blueReflection: blueReflection,
                                selection: 4,
                            )
                        )
                    )

                    // //// 設定期待値へのリンク
                    unitNaviLinkBayes {
                        blueReflectionViewBayes(
                            blueReflection: blueReflection,
                        )
                    }
                } label: {
                    Text("カウント")
                        .foregroundStyle(Color.blue)
                }
            } header: {
                Text("AT引き戻し")
            }

            // ---- AT駆け抜け時の天国当選率
            Section {
                unitResultRatioPercent2Line(
                    title: "天国当選率",
                    count: $blueReflection.kakenukeCountHit,
                    bigNumber: $blueReflection.kakenukeCountSum,
                    numberofDicimal: 0
                )

                // 参考情報）AT駆け抜け時の天国当選率
                unitLinkButtonViewBuilder(sheetTitle: "AT駆け抜け時の天国当選率") {
                    VStack(alignment: .leading) {
                        Text("・帝を1回も獲得せずにATが終了した場合（駆け抜け）、天国Aへの書き換えを抽選")
                        Text("・表の数値は書き換えの当選率。元々の天国移行と見分けられないため、実際の天国当選率は表より高めになる")
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.bottom)
                    HStack(spacing: 0) {
                        unitTableSettingIndex()
                        unitTablePercent(
                            columTitle: "書き換え当選率",
                            percentList: blueReflection.ratioKakenukeTengoku,
                            numberofDicimal: 0,
                        )
                    }
                }

                // カウント
                DisclosureGroup {
                    VStack(alignment: .leading) {
                        Text("天国：AT終了後100G＋α以内に当選")
                        Text("引き戻し区間：AT終了後60G間")
                        Text("駆け抜け：帝を1回も獲得せずにAT終了")
                    }
                    .foregroundStyle(Color.secondary)
                    .font(.footnote)
                    HStack {
                        unitCountButtonWithoutRatioWithFunc(
                            title: "天国なし",
                            count: $blueReflection.kakenukeCountMiss,
                            color: .personalSummerLightBlue,
                            minusBool: $blueReflection.minusCheck) {
                                blueReflection.kakenukeSumFunc()
                            }
                        unitCountButtonWithoutRatioWithFunc(
                            title: "天国",
                            count: $blueReflection.kakenukeCountHit,
                            color: .personalSummerLightRed,
                            minusBool: $blueReflection.minusCheck) {
                                blueReflection.kakenukeSumFunc()
                            }
                    }

                    // //// 95%信頼区間グラフへのリンク
                    unitNaviLink95Ci(
                        Ci95view: AnyView(
                            blueReflectionView95Ci(
                                blueReflection: blueReflection,
                                selection: 5,
                            )
                        )
                    )
                } label: {
                    Text("カウント")
                        .foregroundStyle(Color.blue)
                }
            } header: {
                Text("AT駆け抜け時の天国当選率")
            }

            // ---- 小役
            Section {
                // レア役停止系
                unitLinkButtonViewBuilder(sheetTitle: "レア役停止系") {
                    blueReflectionTableKoyakuPattern()
                }
            } header: {
                Text("小役")
            }

            // ---- モード
            Section {
                unitLinkButtonViewBuilder(sheetTitle: "通常時のモード") {
                    blueReflectionTableMode()
                }
            } header: {
                Text("モード")
            }

            unitClearScrollSectionBinding(spaceHeight: self.$spaceHeight)
        }
        // //// バッジのリセット
        .resetBadgeOnAppear($common.blueReflectionMenuNormalBadge)
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: blueReflection.machineName,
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
                unitButtonMinusCheck(minusCheck: $blueReflection.minusCheck)
            }
            ToolbarItem(placement: .automatic) {
                // /// リセット
                unitButtonReset(isShowAlert: $isShowAlert, action: blueReflection.resetNormal)
            }
        }
    }

    private func sisaText(item: String) -> String {
        switch item {
        case self.selectList[0]: return self.sisaList[0]
        case self.selectList[1]: return self.sisaList[1]
        case self.selectList[2]: return self.sisaList[2]
        case self.selectList[3]: return self.sisaList[3]
        case self.selectList[4]: return self.sisaList[4]
        case self.selectList[5]: return self.sisaList[5]
        case self.selectList[6]: return self.sisaList[6]
        default: return "???"
        }
    }

    private func bindingMessage(item: String) -> Binding<Int> {
        switch item {
        case self.selectList[0]: return $blueReflection.messageCount1
        case self.selectList[1]: return $blueReflection.messageCount2
        case self.selectList[2]: return $blueReflection.messageCount3
        case self.selectList[3]: return $blueReflection.messageCount4
        case self.selectList[4]: return $blueReflection.messageCount5
        case self.selectList[5]: return $blueReflection.messageCount6
        case self.selectList[6]: return $blueReflection.messageCount7
        default: return .constant(0)
        }
    }

    private func flushColor(item: String) -> Color {
        switch item {
        case self.selectList[0]: return .blue
        case self.selectList[1]: return .yellow
        case self.selectList[2]: return .yellow
        case self.selectList[3]: return .purple
        case self.selectList[4]: return .purple
        case self.selectList[5]: return .purple
        case self.selectList[6]: return .purple
        default: return .gray
        }
    }
}


// ///////////////////////
// 通常時のモード（通常時・初当りページで共用）
// ///////////////////////
struct blueReflectionTableMode: View {
    let modeList: [String] = ["通常A", "通常B", "通常C", "天国A", "天国B"]
    var body: some View {
        VStack(alignment: .leading) {
            Text("・CZ失敗・AT終了・上位CZ失敗時にモード移行を抽選")
            Text("・天国モードへ移行するまでモードの転落はない")
            Text("・最大規定G数は液晶ゲーム数（CZ間）")
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.bottom)

        // モードの特徴
        Text("[モードの特徴]")
            .font(.headline)
        HStack(spacing: 0) {
            unitTableString(
                columTitle: "モード",
                stringList: self.modeList,
                maxWidth: 80,
            )
            unitTableString(
                columTitle: "最大規定G数",
                stringList: [
                    "300G＋α",
                    "200G＋α",
                    "300G＋α",
                    "100G＋α",
                    "100G＋α",
                ],
                maxWidth: 110,
            )
            unitTableString(
                columTitle: "特徴",
                stringList: [
                    "全モード移行のチャンス",
                    "次回モードが通常B以上",
                    "次回モードが天国",
                    "約56%で天国Aループ",
                    "約80%で天国Bループ",
                ],
                maxWidth: 250,
                contentFont: .footnote,
            )
        }
        .padding(.bottom)

        // モード移行率
        Text("[モード移行率]")
            .font(.headline)
        Text("縦：移行先／横：前回のモード")
            .font(.footnote)
            .foregroundStyle(Color.secondary)
        HStack(spacing: 0) {
            unitTableString(
                columTitle: "",
                stringList: self.modeList,
                maxWidth: 70,
                contentFont: .footnote,
            )
            unitTableString(
                columTitle: "通常A",
                stringList: ["46.9%", "4.7%", "19.1%", "28.9%", "0.4%"],
                titleFont: .footnote,
                contentFont: .footnote,
            )
            unitTableString(
                columTitle: "通常B",
                stringList: ["-", "38.3%", "23.8%", "37.5%", "0.4%"],
                titleFont: .footnote,
                contentFont: .footnote,
            )
            unitTableString(
                columTitle: "通常C",
                stringList: ["-", "-", "-", "98.8%", "1.2%"],
                titleFont: .footnote,
                contentFont: .footnote,
            )
            unitTableString(
                columTitle: "天国A",
                stringList: ["32.4%", "3.9%", "7.4%", "56.3%", "-"],
                titleFont: .footnote,
                contentFont: .footnote,
            )
            unitTableString(
                columTitle: "天国B",
                stringList: ["-", "12.5%", "4.3%", "3.1%", "80.1%"],
                titleFont: .footnote,
                contentFont: .footnote,
            )
        }
    }
}

#Preview {
    blueReflectionViewNormal(
        blueReflection: BlueReflection(),
    )
    .environmentObject(commonVar())
    .environmentObject(Bayes())
    .environmentObject(InterstitialViewModel())
}
