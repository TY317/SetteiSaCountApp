//
//  sao2ViewNormal.swift
//  SetteiSaCountApp
//
//  Created by 横田徹 on 2026/05/30.
//

import SwiftUI

struct sao2ViewNormal: View {
    @ObservedObject var sao2: Sao2
    @ObservedObject var bayes: Bayes
    @ObservedObject var viewModel: InterstitialViewModel
    @EnvironmentObject var common: commonVar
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
    let items: [String] = ["低確 🍉", "低確 強🍒", "高確 強🍒"]
    @State var selectedItem: String = "低確 🍉"
    
    var body: some View {
        List {
            // 小役関連
            Section {
                // 確率横並び
                VStack {
                    HStack {
                        // 低確中🍉からのSC
                        unitResultRatioPercent2Line(
                            title: "低確🍉→SC",
                            count: $sao2.lowSuikaCountShootingHit,
                            bigNumber: $sao2.lowSuikaCount,
                            numberofDicimal: 0,
                            spacerBool: false,
                            titelFont: .subheadline,
                        )
                        // 強🍒からのCZ
                        unitResultRatioPercent2Line(
                            title: "低確強🍒→CZ",
                            count: $sao2.kyoCherryCountCzHit,
                            bigNumber: $sao2.kyoCherryCount,
                            numberofDicimal: 0,
                            spacerBool: false,
                            titelFont: .subheadline,
                        )
                        // 高確強🍒からのCZ
                        unitResultRatioPercent2Line(
                            title: "高確強🍒→CZ",
                            count: $sao2.highKyoCherryCountCzHit,
                            bigNumber: $sao2.highKyoCherryCount,
                            numberofDicimal: 0,
                            spacerBool: false,
                            titelFont: .subheadline,
                        )
                    }
                    Text("※ SC：シューティングチャージ")
                        .foregroundStyle(Color.secondary)
                        .font(.caption)
                }
                .frame(maxWidth: .infinity, alignment: .center)
                
                // 参考情報）小役からの当選率
                unitLinkButtonViewBuilder(sheetTitle: "小役からの当選率") {
                    HStack(spacing: 0) {
                        unitTableSettingIndex()
                        unitTablePercent(
                            columTitle: "低確 🍉→SC",
                            percentList: sao2.ratioLowSuikaShooting
                        )
                        unitTablePercent(
                            columTitle: "低確 強🍒→CZ",
                            percentList: sao2.ratioKyoCherryCz
                        )
                        unitTablePercent(
                            columTitle: "高確 強🍒→CZ",
                            percentList: sao2.ratioHighKyoCherryCz
                        )
                    }
                }
                // レア役停止形
                unitLinkButtonViewBuilder(sheetTitle: "レア役停止形") {
                    sao2TableKoyakuPattern()
                }
                
                // カウント
                DisclosureGroup {
                    // セグメントピッカー
                    Picker("", selection: self.$selectedItem) {
                        ForEach(self.items, id: \.self) { item in
                            Text(item)
                        }
                    }
                    .pickerStyle(.segmented)
                    
                    // カウントボタン横並び
                    HStack {
                        // 低確🍉
                        if self.selectedItem == self.items[0] {
                            // 低確スイカ
                            unitCountButtonVerticalWithoutRatio(
                                title: "低確🍉",
                                count: $sao2.lowSuikaCount,
                                color: .personalSummerLightGreen,
                                minusBool: $sao2.minusCheck
                            )
                            // SC当選
                            unitCountButtonVerticalWithoutRatio(
                                title: "SC当選",
                                count: $sao2.lowSuikaCountShootingHit,
                                color: .green,
                                minusBool: $sao2.minusCheck
                            )
                        }
                        // 低確強チェリー
                        else if self.selectedItem == self.items[1] {
                            // 低確 強🍒
                            unitCountButtonVerticalWithoutRatio(
                                title: "低確 強🍒",
                                count: $sao2.kyoCherryCount,
                                color: .personalSummerLightRed,
                                minusBool: $sao2.minusCheck
                            )
                            // CZ当選
                            unitCountButtonVerticalWithoutRatio(
                                title: "CZ当選",
                                count: $sao2.kyoCherryCountCzHit,
                                color: .red,
                                minusBool: $sao2.minusCheck
                            )
                        }
                        // 高確強チェリー
                        else {
                            // 高確 強🍒
                            unitCountButtonVerticalWithoutRatio(
                                title: "高確 強🍒",
                                count: $sao2.highKyoCherryCount,
                                color: .personalSummerLightPurple,
                                minusBool: $sao2.minusCheck
                            )
                            // CZ当選
                            unitCountButtonVerticalWithoutRatio(
                                title: "CZ当選",
                                count: $sao2.highKyoCherryCountCzHit,
                                color: .purple,
                                minusBool: $sao2.minusCheck
                            )
                        }
                    }
                    
                    // //// 95%信頼区間グラフへのリンク
                    unitNaviLink95Ci(
                        Ci95view: AnyView(
                            sao2View95Ci(
                                sao2: sao2,
                                selection: 1,
                            )
                        )
                    )
                    
                    // //// 設定期待値へのリンク
                    unitNaviLinkBayes {
                        sao2ViewBayes(
                            sao2: sao2,
                            bayes: bayes,
                            viewModel: viewModel,
                        )
                    }
                } label: {
                    Text("カウント")
                        .foregroundStyle(Color.blue)
                }
            } header: {
                Text("小役からの当選")
            }
            
            // ---- 強チャンス目B確率
            Section {
                // 強チャンス目B確率
                unitResultRatioDenomination2Line(
                    title: "強チャンス目B確率",
                    count: $sao2.kyoChanceBCount,
                    bigNumber: $sao2.gameNumberPlay,
                    numberofDicimal: 0
                )
                
                // 参考情報）強チャンス目B確率
                unitLinkButtonViewBuilder(sheetTitle: "強チャンス目B確率") {
                    HStack(spacing: 0) {
                        unitTableSettingIndex()
                        unitTableDenominate(
                            columTitle: "強チャンス目B",
                            denominateList: sao2.ratioKyoChanceB,
                            numberofDicimal: 0,
                        )
                    }
                }
                
                // カウント
                DisclosureGroup {
                    // カウントボタン
                    HStack {
                        // 強チャンス目B
                        unitCountButtonWithoutRatioWithFunc(
                            title: "強チャンス目B",
                            count: $sao2.kyoChanceBCount,
                            color: .personalSummerLightPurple,
                            minusBool: $sao2.minusCheck) {
                            }
                    }
                    
                    // ゲーム数入力（初当りページの normalGame とは別管理）
                    unitTextFieldNumberInputWithUnit(
                        title: "打ち始め",
                        inputValue: $sao2.gameNumberStart,
                        unitText: "Ｇ",
                    )
                    .focused(self.$isFocused)
                    .onChange(of: sao2.gameNumberStart) {
                        let playGame = sao2.gameNumberCurrent - sao2.gameNumberStart
                        sao2.gameNumberPlay = playGame > 0 ? playGame : 0
                    }
                    unitTextFieldNumberInputWithUnit(
                        title: "現在",
                        inputValue: $sao2.gameNumberCurrent,
                        unitText: "Ｇ",
                    )
                    .focused(self.$isFocused)
                    .onChange(of: sao2.gameNumberCurrent) {
                        let playGame = sao2.gameNumberCurrent - sao2.gameNumberStart
                        sao2.gameNumberPlay = playGame > 0 ? playGame : 0
                    }
                    unitTextGameNumberWithoutInput(gameNumber: sao2.gameNumberPlay)
                    
                    // //// 95%信頼区間グラフへのリンク
                    unitNaviLink95Ci(
                        Ci95view: AnyView(
                            sao2View95Ci(
                                sao2: sao2,
                                selection: 9,
                            )
                        )
                    )
                    
                    // //// 設定期待値へのリンク
                    unitNaviLinkBayes {
                        sao2ViewBayes(
                            sao2: sao2,
                            bayes: bayes,
                            viewModel: viewModel,
                        )
                    }
                } label: {
                    Text("カウント")
                        .foregroundStyle(Color.blue)
                }
            } header: {
                Text("強チャンス目B確率")
            }
            
            // ---- 規定ゲーム数の短縮抽選
            Section {
                // 350G当選率
                unitResultRatioPercent2Line(
                    title: "350G当選率",
                    count: $sao2.tanshukuCountHit,
                    bigNumber: $sao2.tanshukuCountSum,
                    numberofDicimal: 1
                )
                .popoverTip(tipVer4130Sao2Tanshuku())
                
                // 参考情報）規定ゲーム数の短縮抽選
                unitLinkButtonViewBuilder(sheetTitle: "規定ゲーム数の短縮抽選") {
                    VStack(alignment: .leading) {
                        Text("・AT終了時に液晶G数天井（規定ゲーム数）が350G以上なら、液晶350Gに短縮する抽選を行う")
                        Text("・短縮率は偶数設定が優遇")
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    HStack(spacing: 0) {
                        unitTableSettingIndex()
                        unitTablePercent(
                            columTitle: "短縮率",
                            percentList: sao2.ratioTanshuku,
                            numberofDicimal: 1,
                        )
                    }
                }
                
                // カウント
                DisclosureGroup {
                    // 注意書き
                    VStack(alignment: .leading) {
                        Text("・AT終了後、液晶350Gで当選したかをカウント（350G到達前の当選は数えない）")
                        Text("・通常モードの350Gゾーンでの当選も含むため、短縮率より高めの値になります")
                    }
                    .foregroundStyle(Color.secondary)
                    .font(.footnote)
                    
                    // カウントボタン横並び
                    HStack {
                        // スルー
                        unitCountButtonWithoutRatioWithFunc(
                            title: "スルー",
                            count: $sao2.tanshukuCountMiss,
                            color: .personalSummerLightBlue,
                            minusBool: $sao2.minusCheck) {
                                sao2.tanshukuSumFunc()
                            }
                        // 当選
                        unitCountButtonWithoutRatioWithFunc(
                            title: "当選",
                            count: $sao2.tanshukuCountHit,
                            color: .personalSummerLightRed,
                            minusBool: $sao2.minusCheck) {
                                sao2.tanshukuSumFunc()
                            }
                    }
                    
                    // //// 95%信頼区間グラフへのリンク
                    unitNaviLink95Ci(
                        Ci95view: AnyView(
                            sao2View95Ci(
                                sao2: sao2,
                                selection: 13,
                            )
                        )
                    )
                } label: {
                    Text("カウント")
                        .foregroundStyle(Color.blue)
                }
            } header: {
                Text("規定ゲーム数の短縮抽選")
            }
            
            // ---- 通常モード
            Section {
                // 規定G数モード
                unitLinkButtonViewBuilder(sheetTitle: "通常モード") {
                    sao2TableMode()
                }
            } header: {
                Text("通常モード")
            }
            
            // ---- GGOモード
            Section {
                // キリトモード移行率
                unitResultRatioPercent2Line(
                    title: "キリトモード移行率",
                    count: $sao2.ggoKiritoCountHit,
                    bigNumber: $sao2.ggoKiritoCountSum,
                    numberofDicimal: 0
                )
//                .popoverTip(tipVer490Sao2GgoKirito())

                // 参考情報）キリトモード移行率
                unitLinkButtonViewBuilder(sheetTitle: "キリトモード移行率") {
                    VStack(alignment: .leading) {
                        Text("・設定変更時、AT終了時の数値")
                        Text("・CZ失敗後は全設定共通（数値不明）")
                    }
                    HStack(spacing: 0) {
                        unitTableSettingIndex()
                        unitTablePercent(
                            columTitle: "キリト移行率",
                            percentList: sao2.ratioGgoKirito,
                            numberofDicimal: 1,
                        )
                    }
                }
                // GGOモード
                unitLinkButtonViewBuilder(sheetTitle: "GGOモード") {
                    sao2TableGGOMode()
                }
                // 移行りつ
                unitLinkButtonViewBuilder(sheetTitle: "GGOモード滞在率") {
                    HStack(spacing: 0) {
                        unitTableSettingIndex()
                        unitTablePercent(
                            columTitle: "滞在率",
                            percentList: sao2.ratioGgoMode
                        )
                    }
                }

                // カウント
                DisclosureGroup {
                    // カウントボタン横並び
                    HStack {
                        // キリト以外
                        unitCountButtonWithoutRatioWithFunc(
                            title: "キリト移行なし",
                            count: $sao2.ggoKiritoCountMiss,
                            color: .personalSummerLightBlue,
                            minusBool: $sao2.minusCheck) {
                                sao2.ggoKiritoSumFunc()
                            }
                        // キリトモード
                        unitCountButtonWithoutRatioWithFunc(
                            title: "キリト移行",
                            count: $sao2.ggoKiritoCountHit,
                            color: .personalSummerLightRed,
                            minusBool: $sao2.minusCheck) {
                                sao2.ggoKiritoSumFunc()
                            }
                    }

                    // //// 95%信頼区間グラフへのリンク
                    unitNaviLink95Ci(
                        Ci95view: AnyView(
                            sao2View95Ci(
                                sao2: sao2,
                                selection: 10,
                            )
                        )
                    )

                    // //// 設定期待値へのリンク
                    unitNaviLinkBayes {
                        sao2ViewBayes(
                            sao2: sao2,
                            bayes: bayes,
                            viewModel: viewModel,
                        )
                    }
                } label: {
                    Text("カウント")
                        .foregroundStyle(Color.blue)
                }
            } header: {
                Text("GGOモード")
            }
        }
        // //// バッジのリセット
        .resetBadgeOnAppear($common.sao2MenuNormalBadge)
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: sao2.machineName,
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
                unitButtonMinusCheck(minusCheck: $sao2.minusCheck)
            }
            ToolbarItem(placement: .automatic) {
                // /// リセット
                unitButtonReset(isShowAlert: $isShowAlert, action: sao2.resetNormal)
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
    sao2ViewNormal(
        sao2: Sao2(),
        bayes: Bayes(),
        viewModel: InterstitialViewModel(),
    )
    .environmentObject(commonVar())
}
