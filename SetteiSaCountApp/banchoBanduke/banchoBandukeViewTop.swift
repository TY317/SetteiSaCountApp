//
//  banchoBandukeViewTop.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import SwiftUI

struct banchoBandukeViewTop: View {
    @EnvironmentObject var common: commonVar
    @EnvironmentObject var bayes: Bayes
    @EnvironmentObject var viewModel: InterstitialViewModel
    @StateObject var banchoBanduke = BanchoBanduke()
    @State var isShowAlert: Bool = false
    @StateObject var banchoBandukeMemory1 = BanchoBandukeMemory1()
    @StateObject var banchoBandukeMemory2 = BanchoBandukeMemory2()
    @StateObject var banchoBandukeMemory3 = BanchoBandukeMemory3()
    var body: some View {
        NavigationStack {
            List {
                Section {
                    // 注意事項
                    Text("ダイトモの利用を前提としています\n遊技前にダイトモを開始してください")
                        .foregroundStyle(Color.secondary)
                        .font(.footnote)
                } header: {
                    unitLabelMachineTopTitle(
                        machineName: banchoBanduke.machineName,
                    )
                }

                Section {
                    // 通常時
                    NavigationLink(destination: banchoBandukeViewNormal(
                        banchoBanduke: banchoBanduke,
                    )) {
                        unitLabelMenu(
                            imageSystemName: "bell.fill",
                            textBody: "通常時",
                            badgeStatus: common.banchoBandukeMenuNormalBadge,
                        )
                    }

                    // 初当り
                    NavigationLink(destination: banchoBandukeViewFirstHit(
                        banchoBanduke: banchoBanduke,
                    )) {
                        unitLabelMenu(
                            imageSystemName: "party.popper.fill",
                            textBody: "初当り",
                            badgeStatus: common.banchoBandukeMenuFirstHitBadge,
                        )
                    }

                    // AT中
                    NavigationLink(destination: banchoBandukeViewDuringAt(
                        banchoBanduke: banchoBanduke,
                    )) {
                        unitLabelMenu(
                            imageSystemName: "figure.boxing",
                            textBody: "AT中",
                            badgeStatus: common.banchoBandukeMenuDuringAtBadge,
                        )
                    }

                    // 上位AT
                    NavigationLink(destination: banchoBandukeViewDuringHighAt(
                        banchoBanduke: banchoBanduke,
                    )) {
                        unitLabelMenu(
                            imageSystemName: "crown.fill",
                            textBody: "上位AT",
                            badgeStatus: common.banchoBandukeMenuDuringHighAtBadge,
                        )
                    }

                    // 終了画面
                    NavigationLink(destination: banchoBandukeViewScreen(
                        banchoBanduke: banchoBanduke,
                    )) {
                        unitLabelMenu(
                            imageSystemName: "photo.on.rectangle.angled.fill",
                            textBody: "終了画面",
                            badgeStatus: common.banchoBandukeMenuScreenBadge,
                        )
                    }

                    // トロフィー
                    NavigationLink(destination: commonViewKopandaTrophy()) {
                        unitLabelMenu(
                            imageSystemName: "trophy.fill",
                            textBody: "コパンダトロフィー"
                        )
                    }
//                } header: {
//                    unitLabelMachineTopTitle(
//                        machineName: banchoBanduke.machineName,
//                        titleFont: .title,
//                    )
                }

                // 設定推測グラフ
                NavigationLink(destination: banchoBandukeView95Ci(
                    banchoBanduke: banchoBanduke,
                    selection: 2,
                )) {
                    unitLabelMenu(
                        imageSystemName: "chart.bar.xaxis",
                        textBody: "設定推測グラフ"
                    )
                }

                // 設定期待値計算
                NavigationLink(destination: banchoBandukeViewBayes(
                    banchoBanduke: banchoBanduke,
                )) {
                    unitLabelMenu(
                        imageSystemName: "gauge.open.with.lines.needle.33percent",
                        textBody: "設定期待値",
                        badgeStatus: common.banchoBandukeMenuBayesBadge
                    )
                }

                // 解析サイトへのリンク
                unitLinkSectionDMM(urlString: "https://p-town.dmm.com/machines/5127")

                // コピーライト
                unitSectionCopyright {
                    Text("©DAITO GIKEN")
                }
            }
        }
        // //// バッジのリセット
        .resetMachineBadgeOnAppear(machines: $common.machines, targetId: "5127")
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: banchoBanduke.machineName,
                screenClass: screenClass
            )
        }
        .navigationTitle("メニュー")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .automatic) {
                // データ読み出し
                unitButtonLoadMemory(loadView: AnyView(banchoBandukeSubViewLoadMemory(
                    banchoBanduke: banchoBanduke,
                    banchoBandukeMemory1: banchoBandukeMemory1,
                    banchoBandukeMemory2: banchoBandukeMemory2,
                    banchoBandukeMemory3: banchoBandukeMemory3
                )))
            }
            ToolbarItem(placement: .automatic) {
                // データ保存
                unitButtonSaveMemory(saveView: AnyView(banchoBandukeSubViewSaveMemory(
                    banchoBanduke: banchoBanduke,
                    banchoBandukeMemory1: banchoBandukeMemory1,
                    banchoBandukeMemory2: banchoBandukeMemory2,
                    banchoBandukeMemory3: banchoBandukeMemory3
                )))
            }
            ToolbarItem(placement: .automatic) {
                // データリセット
                unitButtonReset(
                    isShowAlert: $isShowAlert,
                    action: banchoBanduke.resetAll,
                    message: "この機種のデータを全てリセットします"
                )
            }
        }
    }
}


// ///////////////////////
// メモリーセーブ画面
// ///////////////////////
struct banchoBandukeSubViewSaveMemory: View {
    @ObservedObject var banchoBanduke: BanchoBanduke
    @ObservedObject var banchoBandukeMemory1: BanchoBandukeMemory1
    @ObservedObject var banchoBandukeMemory2: BanchoBandukeMemory2
    @ObservedObject var banchoBandukeMemory3: BanchoBandukeMemory3
    @State var isShowSaveAlert: Bool = false

    var body: some View {
        unitViewSaveMemory(
            machineName: banchoBanduke.machineName,
            selectedMemory: $banchoBanduke.selectedMemory,
            memoMemory1: $banchoBandukeMemory1.memo,
            dateDoubleMemory1: $banchoBandukeMemory1.dateDouble,
            actionMemory1: saveMemory1,
            memoMemory2: $banchoBandukeMemory2.memo,
            dateDoubleMemory2: $banchoBandukeMemory2.dateDouble,
            actionMemory2: saveMemory2,
            memoMemory3: $banchoBandukeMemory3.memo,
            dateDoubleMemory3: $banchoBandukeMemory3.dateDouble,
            actionMemory3: saveMemory3,
            isShowSaveAlert: $isShowSaveAlert
        )
    }
    func saveMemory1() {
        banchoBandukeMemory1.voiceCount1 = banchoBanduke.voiceCount1
        banchoBandukeMemory1.voiceCount2 = banchoBanduke.voiceCount2
        banchoBandukeMemory1.voiceCount3 = banchoBanduke.voiceCount3
        banchoBandukeMemory1.voiceCount4 = banchoBanduke.voiceCount4
        banchoBandukeMemory1.voiceCount5 = banchoBanduke.voiceCount5
        banchoBandukeMemory1.voiceCount6 = banchoBanduke.voiceCount6
        banchoBandukeMemory1.voiceCount7 = banchoBanduke.voiceCount7
        banchoBandukeMemory1.voiceCount8 = banchoBanduke.voiceCount8
        banchoBandukeMemory1.voiceCount9 = banchoBanduke.voiceCount9
        banchoBandukeMemory1.voiceCount10 = banchoBanduke.voiceCount10
        banchoBandukeMemory1.voiceCount11 = banchoBanduke.voiceCount11
        banchoBandukeMemory1.voiceCount12 = banchoBanduke.voiceCount12
        banchoBandukeMemory1.voiceCountSum = banchoBanduke.voiceCountSum
        banchoBandukeMemory1.cardCount1 = banchoBanduke.cardCount1
        banchoBandukeMemory1.cardCount2 = banchoBanduke.cardCount2
        banchoBandukeMemory1.cardCount3 = banchoBanduke.cardCount3
        banchoBandukeMemory1.cardCount4 = banchoBanduke.cardCount4
        banchoBandukeMemory1.cardCount5 = banchoBanduke.cardCount5
        banchoBandukeMemory1.cardCount6 = banchoBanduke.cardCount6
        banchoBandukeMemory1.cardCount7 = banchoBanduke.cardCount7
        banchoBandukeMemory1.cardCountSum = banchoBanduke.cardCountSum
        banchoBandukeMemory1.kindArrayData = banchoBanduke.kindArrayData
        banchoBandukeMemory1.valueArrayData = banchoBanduke.valueArrayData
        banchoBandukeMemory1.czKindArrayData = banchoBanduke.czKindArrayData
        banchoBandukeMemory1.triggerArrayData = banchoBanduke.triggerArrayData
        banchoBandukeMemory1.playGameSum = banchoBanduke.playGameSum
        banchoBandukeMemory1.firstHitCountCz = banchoBanduke.firstHitCountCz
        banchoBandukeMemory1.firstHitCountAt = banchoBanduke.firstHitCountAt
        banchoBandukeMemory1.firstHitInputMode = banchoBanduke.firstHitInputMode
        banchoBandukeMemory1.manualNormalGame = banchoBanduke.manualNormalGame
        banchoBandukeMemory1.manualFirstHitCountCz = banchoBanduke.manualFirstHitCountCz
        banchoBandukeMemory1.manualFirstHitCountAt = banchoBanduke.manualFirstHitCountAt
        banchoBandukeMemory1.goouzouContinueCountMiss = banchoBanduke.goouzouContinueCountMiss
        banchoBandukeMemory1.goouzouContinueCountHit = banchoBanduke.goouzouContinueCountHit
        banchoBandukeMemory1.goouzouContinueCountSum = banchoBanduke.goouzouContinueCountSum
        banchoBandukeMemory1.cccEntryCountMiss = banchoBanduke.cccEntryCountMiss
        banchoBandukeMemory1.cccEntryCountHit = banchoBanduke.cccEntryCountHit
        banchoBandukeMemory1.cccEntryCountSum = banchoBanduke.cccEntryCountSum
        banchoBandukeMemory1.kagamiBattleCountMiss = banchoBanduke.kagamiBattleCountMiss
        banchoBandukeMemory1.kagamiBattleCountHit = banchoBanduke.kagamiBattleCountHit
        banchoBandukeMemory1.kagamiBattleCountSum = banchoBanduke.kagamiBattleCountSum
        banchoBandukeMemory1.screenCount1 = banchoBanduke.screenCount1
        banchoBandukeMemory1.screenCount2 = banchoBanduke.screenCount2
        banchoBandukeMemory1.screenCount3 = banchoBanduke.screenCount3
        banchoBandukeMemory1.screenCount4 = banchoBanduke.screenCount4
        banchoBandukeMemory1.screenCount5 = banchoBanduke.screenCount5
        banchoBandukeMemory1.screenCount6 = banchoBanduke.screenCount6
        banchoBandukeMemory1.screenCount7 = banchoBanduke.screenCount7
        banchoBandukeMemory1.screenCount8 = banchoBanduke.screenCount8
        banchoBandukeMemory1.screenCount9 = banchoBanduke.screenCount9
        banchoBandukeMemory1.screenCountSum = banchoBanduke.screenCountSum
    }
    func saveMemory2() {
        banchoBandukeMemory2.voiceCount1 = banchoBanduke.voiceCount1
        banchoBandukeMemory2.voiceCount2 = banchoBanduke.voiceCount2
        banchoBandukeMemory2.voiceCount3 = banchoBanduke.voiceCount3
        banchoBandukeMemory2.voiceCount4 = banchoBanduke.voiceCount4
        banchoBandukeMemory2.voiceCount5 = banchoBanduke.voiceCount5
        banchoBandukeMemory2.voiceCount6 = banchoBanduke.voiceCount6
        banchoBandukeMemory2.voiceCount7 = banchoBanduke.voiceCount7
        banchoBandukeMemory2.voiceCount8 = banchoBanduke.voiceCount8
        banchoBandukeMemory2.voiceCount9 = banchoBanduke.voiceCount9
        banchoBandukeMemory2.voiceCount10 = banchoBanduke.voiceCount10
        banchoBandukeMemory2.voiceCount11 = banchoBanduke.voiceCount11
        banchoBandukeMemory2.voiceCount12 = banchoBanduke.voiceCount12
        banchoBandukeMemory2.voiceCountSum = banchoBanduke.voiceCountSum
        banchoBandukeMemory2.cardCount1 = banchoBanduke.cardCount1
        banchoBandukeMemory2.cardCount2 = banchoBanduke.cardCount2
        banchoBandukeMemory2.cardCount3 = banchoBanduke.cardCount3
        banchoBandukeMemory2.cardCount4 = banchoBanduke.cardCount4
        banchoBandukeMemory2.cardCount5 = banchoBanduke.cardCount5
        banchoBandukeMemory2.cardCount6 = banchoBanduke.cardCount6
        banchoBandukeMemory2.cardCount7 = banchoBanduke.cardCount7
        banchoBandukeMemory2.cardCountSum = banchoBanduke.cardCountSum
        banchoBandukeMemory2.kindArrayData = banchoBanduke.kindArrayData
        banchoBandukeMemory2.valueArrayData = banchoBanduke.valueArrayData
        banchoBandukeMemory2.czKindArrayData = banchoBanduke.czKindArrayData
        banchoBandukeMemory2.triggerArrayData = banchoBanduke.triggerArrayData
        banchoBandukeMemory2.playGameSum = banchoBanduke.playGameSum
        banchoBandukeMemory2.firstHitCountCz = banchoBanduke.firstHitCountCz
        banchoBandukeMemory2.firstHitCountAt = banchoBanduke.firstHitCountAt
        banchoBandukeMemory2.firstHitInputMode = banchoBanduke.firstHitInputMode
        banchoBandukeMemory2.manualNormalGame = banchoBanduke.manualNormalGame
        banchoBandukeMemory2.manualFirstHitCountCz = banchoBanduke.manualFirstHitCountCz
        banchoBandukeMemory2.manualFirstHitCountAt = banchoBanduke.manualFirstHitCountAt
        banchoBandukeMemory2.goouzouContinueCountMiss = banchoBanduke.goouzouContinueCountMiss
        banchoBandukeMemory2.goouzouContinueCountHit = banchoBanduke.goouzouContinueCountHit
        banchoBandukeMemory2.goouzouContinueCountSum = banchoBanduke.goouzouContinueCountSum
        banchoBandukeMemory2.cccEntryCountMiss = banchoBanduke.cccEntryCountMiss
        banchoBandukeMemory2.cccEntryCountHit = banchoBanduke.cccEntryCountHit
        banchoBandukeMemory2.cccEntryCountSum = banchoBanduke.cccEntryCountSum
        banchoBandukeMemory2.kagamiBattleCountMiss = banchoBanduke.kagamiBattleCountMiss
        banchoBandukeMemory2.kagamiBattleCountHit = banchoBanduke.kagamiBattleCountHit
        banchoBandukeMemory2.kagamiBattleCountSum = banchoBanduke.kagamiBattleCountSum
        banchoBandukeMemory2.screenCount1 = banchoBanduke.screenCount1
        banchoBandukeMemory2.screenCount2 = banchoBanduke.screenCount2
        banchoBandukeMemory2.screenCount3 = banchoBanduke.screenCount3
        banchoBandukeMemory2.screenCount4 = banchoBanduke.screenCount4
        banchoBandukeMemory2.screenCount5 = banchoBanduke.screenCount5
        banchoBandukeMemory2.screenCount6 = banchoBanduke.screenCount6
        banchoBandukeMemory2.screenCount7 = banchoBanduke.screenCount7
        banchoBandukeMemory2.screenCount8 = banchoBanduke.screenCount8
        banchoBandukeMemory2.screenCount9 = banchoBanduke.screenCount9
        banchoBandukeMemory2.screenCountSum = banchoBanduke.screenCountSum
    }
    func saveMemory3() {
        banchoBandukeMemory3.voiceCount1 = banchoBanduke.voiceCount1
        banchoBandukeMemory3.voiceCount2 = banchoBanduke.voiceCount2
        banchoBandukeMemory3.voiceCount3 = banchoBanduke.voiceCount3
        banchoBandukeMemory3.voiceCount4 = banchoBanduke.voiceCount4
        banchoBandukeMemory3.voiceCount5 = banchoBanduke.voiceCount5
        banchoBandukeMemory3.voiceCount6 = banchoBanduke.voiceCount6
        banchoBandukeMemory3.voiceCount7 = banchoBanduke.voiceCount7
        banchoBandukeMemory3.voiceCount8 = banchoBanduke.voiceCount8
        banchoBandukeMemory3.voiceCount9 = banchoBanduke.voiceCount9
        banchoBandukeMemory3.voiceCount10 = banchoBanduke.voiceCount10
        banchoBandukeMemory3.voiceCount11 = banchoBanduke.voiceCount11
        banchoBandukeMemory3.voiceCount12 = banchoBanduke.voiceCount12
        banchoBandukeMemory3.voiceCountSum = banchoBanduke.voiceCountSum
        banchoBandukeMemory3.cardCount1 = banchoBanduke.cardCount1
        banchoBandukeMemory3.cardCount2 = banchoBanduke.cardCount2
        banchoBandukeMemory3.cardCount3 = banchoBanduke.cardCount3
        banchoBandukeMemory3.cardCount4 = banchoBanduke.cardCount4
        banchoBandukeMemory3.cardCount5 = banchoBanduke.cardCount5
        banchoBandukeMemory3.cardCount6 = banchoBanduke.cardCount6
        banchoBandukeMemory3.cardCount7 = banchoBanduke.cardCount7
        banchoBandukeMemory3.cardCountSum = banchoBanduke.cardCountSum
        banchoBandukeMemory3.kindArrayData = banchoBanduke.kindArrayData
        banchoBandukeMemory3.valueArrayData = banchoBanduke.valueArrayData
        banchoBandukeMemory3.czKindArrayData = banchoBanduke.czKindArrayData
        banchoBandukeMemory3.triggerArrayData = banchoBanduke.triggerArrayData
        banchoBandukeMemory3.playGameSum = banchoBanduke.playGameSum
        banchoBandukeMemory3.firstHitCountCz = banchoBanduke.firstHitCountCz
        banchoBandukeMemory3.firstHitCountAt = banchoBanduke.firstHitCountAt
        banchoBandukeMemory3.firstHitInputMode = banchoBanduke.firstHitInputMode
        banchoBandukeMemory3.manualNormalGame = banchoBanduke.manualNormalGame
        banchoBandukeMemory3.manualFirstHitCountCz = banchoBanduke.manualFirstHitCountCz
        banchoBandukeMemory3.manualFirstHitCountAt = banchoBanduke.manualFirstHitCountAt
        banchoBandukeMemory3.goouzouContinueCountMiss = banchoBanduke.goouzouContinueCountMiss
        banchoBandukeMemory3.goouzouContinueCountHit = banchoBanduke.goouzouContinueCountHit
        banchoBandukeMemory3.goouzouContinueCountSum = banchoBanduke.goouzouContinueCountSum
        banchoBandukeMemory3.cccEntryCountMiss = banchoBanduke.cccEntryCountMiss
        banchoBandukeMemory3.cccEntryCountHit = banchoBanduke.cccEntryCountHit
        banchoBandukeMemory3.cccEntryCountSum = banchoBanduke.cccEntryCountSum
        banchoBandukeMemory3.kagamiBattleCountMiss = banchoBanduke.kagamiBattleCountMiss
        banchoBandukeMemory3.kagamiBattleCountHit = banchoBanduke.kagamiBattleCountHit
        banchoBandukeMemory3.kagamiBattleCountSum = banchoBanduke.kagamiBattleCountSum
        banchoBandukeMemory3.screenCount1 = banchoBanduke.screenCount1
        banchoBandukeMemory3.screenCount2 = banchoBanduke.screenCount2
        banchoBandukeMemory3.screenCount3 = banchoBanduke.screenCount3
        banchoBandukeMemory3.screenCount4 = banchoBanduke.screenCount4
        banchoBandukeMemory3.screenCount5 = banchoBanduke.screenCount5
        banchoBandukeMemory3.screenCount6 = banchoBanduke.screenCount6
        banchoBandukeMemory3.screenCount7 = banchoBanduke.screenCount7
        banchoBandukeMemory3.screenCount8 = banchoBanduke.screenCount8
        banchoBandukeMemory3.screenCount9 = banchoBanduke.screenCount9
        banchoBandukeMemory3.screenCountSum = banchoBanduke.screenCountSum
    }
}


// ///////////////////////
// メモリーロード画面
// ///////////////////////
struct banchoBandukeSubViewLoadMemory: View {
    @ObservedObject var banchoBanduke: BanchoBanduke
    @ObservedObject var banchoBandukeMemory1: BanchoBandukeMemory1
    @ObservedObject var banchoBandukeMemory2: BanchoBandukeMemory2
    @ObservedObject var banchoBandukeMemory3: BanchoBandukeMemory3
    @State var isShowSaveAlert: Bool = false

    var body: some View {
        unitViewLoadMemory(
            machineName: banchoBanduke.machineName,
            selectedMemory: $banchoBanduke.selectedMemory,
            memoMemory1: banchoBandukeMemory1.memo,
            dateDoubleMemory1: banchoBandukeMemory1.dateDouble,
            actionMemory1: loadMemory1,
            memoMemory2: banchoBandukeMemory2.memo,
            dateDoubleMemory2: banchoBandukeMemory2.dateDouble,
            actionMemory2: loadMemory2,
            memoMemory3: banchoBandukeMemory3.memo,
            dateDoubleMemory3: banchoBandukeMemory3.dateDouble,
            actionMemory3: loadMemory3,
            isShowLoadAlert: $isShowSaveAlert
        )
    }
    func loadMemory1() {
        banchoBanduke.voiceCount1 = banchoBandukeMemory1.voiceCount1
        banchoBanduke.voiceCount2 = banchoBandukeMemory1.voiceCount2
        banchoBanduke.voiceCount3 = banchoBandukeMemory1.voiceCount3
        banchoBanduke.voiceCount4 = banchoBandukeMemory1.voiceCount4
        banchoBanduke.voiceCount5 = banchoBandukeMemory1.voiceCount5
        banchoBanduke.voiceCount6 = banchoBandukeMemory1.voiceCount6
        banchoBanduke.voiceCount7 = banchoBandukeMemory1.voiceCount7
        banchoBanduke.voiceCount8 = banchoBandukeMemory1.voiceCount8
        banchoBanduke.voiceCount9 = banchoBandukeMemory1.voiceCount9
        banchoBanduke.voiceCount10 = banchoBandukeMemory1.voiceCount10
        banchoBanduke.voiceCount11 = banchoBandukeMemory1.voiceCount11
        banchoBanduke.voiceCount12 = banchoBandukeMemory1.voiceCount12
        banchoBanduke.voiceCountSum = banchoBandukeMemory1.voiceCountSum
        banchoBanduke.cardCount1 = banchoBandukeMemory1.cardCount1
        banchoBanduke.cardCount2 = banchoBandukeMemory1.cardCount2
        banchoBanduke.cardCount3 = banchoBandukeMemory1.cardCount3
        banchoBanduke.cardCount4 = banchoBandukeMemory1.cardCount4
        banchoBanduke.cardCount5 = banchoBandukeMemory1.cardCount5
        banchoBanduke.cardCount6 = banchoBandukeMemory1.cardCount6
        banchoBanduke.cardCount7 = banchoBandukeMemory1.cardCount7
        banchoBanduke.cardCountSum = banchoBandukeMemory1.cardCountSum
        let kindArrayDecoded = decodeStringArray(from: banchoBandukeMemory1.kindArrayData)
        saveArray(kindArrayDecoded, forKey: banchoBanduke.kindArrayKey)
        let valueArrayDecoded = decodeIntArray(from: banchoBandukeMemory1.valueArrayData)
        saveArray(valueArrayDecoded, forKey: banchoBanduke.valueArrayKey)
        let czKindArrayDecoded = decodeStringArray(from: banchoBandukeMemory1.czKindArrayData)
        saveArray(czKindArrayDecoded, forKey: banchoBanduke.czKindArrayKey)
        let triggerArrayDecoded = decodeStringArray(from: banchoBandukeMemory1.triggerArrayData)
        saveArray(triggerArrayDecoded, forKey: banchoBanduke.triggerArrayKey)
        banchoBanduke.playGameSum = banchoBandukeMemory1.playGameSum
        banchoBanduke.firstHitCountCz = banchoBandukeMemory1.firstHitCountCz
        banchoBanduke.firstHitCountAt = banchoBandukeMemory1.firstHitCountAt
        banchoBanduke.firstHitInputMode = banchoBandukeMemory1.firstHitInputMode
        banchoBanduke.manualNormalGame = banchoBandukeMemory1.manualNormalGame
        banchoBanduke.manualFirstHitCountCz = banchoBandukeMemory1.manualFirstHitCountCz
        banchoBanduke.manualFirstHitCountAt = banchoBandukeMemory1.manualFirstHitCountAt
        banchoBanduke.goouzouContinueCountMiss = banchoBandukeMemory1.goouzouContinueCountMiss
        banchoBanduke.goouzouContinueCountHit = banchoBandukeMemory1.goouzouContinueCountHit
        banchoBanduke.goouzouContinueCountSum = banchoBandukeMemory1.goouzouContinueCountSum
        banchoBanduke.cccEntryCountMiss = banchoBandukeMemory1.cccEntryCountMiss
        banchoBanduke.cccEntryCountHit = banchoBandukeMemory1.cccEntryCountHit
        banchoBanduke.cccEntryCountSum = banchoBandukeMemory1.cccEntryCountSum
        banchoBanduke.kagamiBattleCountMiss = banchoBandukeMemory1.kagamiBattleCountMiss
        banchoBanduke.kagamiBattleCountHit = banchoBandukeMemory1.kagamiBattleCountHit
        banchoBanduke.kagamiBattleCountSum = banchoBandukeMemory1.kagamiBattleCountSum
        banchoBanduke.screenCount1 = banchoBandukeMemory1.screenCount1
        banchoBanduke.screenCount2 = banchoBandukeMemory1.screenCount2
        banchoBanduke.screenCount3 = banchoBandukeMemory1.screenCount3
        banchoBanduke.screenCount4 = banchoBandukeMemory1.screenCount4
        banchoBanduke.screenCount5 = banchoBandukeMemory1.screenCount5
        banchoBanduke.screenCount6 = banchoBandukeMemory1.screenCount6
        banchoBanduke.screenCount7 = banchoBandukeMemory1.screenCount7
        banchoBanduke.screenCount8 = banchoBandukeMemory1.screenCount8
        banchoBanduke.screenCount9 = banchoBandukeMemory1.screenCount9
        banchoBanduke.screenCountSum = banchoBandukeMemory1.screenCountSum
    }
    func loadMemory2() {
        banchoBanduke.voiceCount1 = banchoBandukeMemory2.voiceCount1
        banchoBanduke.voiceCount2 = banchoBandukeMemory2.voiceCount2
        banchoBanduke.voiceCount3 = banchoBandukeMemory2.voiceCount3
        banchoBanduke.voiceCount4 = banchoBandukeMemory2.voiceCount4
        banchoBanduke.voiceCount5 = banchoBandukeMemory2.voiceCount5
        banchoBanduke.voiceCount6 = banchoBandukeMemory2.voiceCount6
        banchoBanduke.voiceCount7 = banchoBandukeMemory2.voiceCount7
        banchoBanduke.voiceCount8 = banchoBandukeMemory2.voiceCount8
        banchoBanduke.voiceCount9 = banchoBandukeMemory2.voiceCount9
        banchoBanduke.voiceCount10 = banchoBandukeMemory2.voiceCount10
        banchoBanduke.voiceCount11 = banchoBandukeMemory2.voiceCount11
        banchoBanduke.voiceCount12 = banchoBandukeMemory2.voiceCount12
        banchoBanduke.voiceCountSum = banchoBandukeMemory2.voiceCountSum
        banchoBanduke.cardCount1 = banchoBandukeMemory2.cardCount1
        banchoBanduke.cardCount2 = banchoBandukeMemory2.cardCount2
        banchoBanduke.cardCount3 = banchoBandukeMemory2.cardCount3
        banchoBanduke.cardCount4 = banchoBandukeMemory2.cardCount4
        banchoBanduke.cardCount5 = banchoBandukeMemory2.cardCount5
        banchoBanduke.cardCount6 = banchoBandukeMemory2.cardCount6
        banchoBanduke.cardCount7 = banchoBandukeMemory2.cardCount7
        banchoBanduke.cardCountSum = banchoBandukeMemory2.cardCountSum
        let kindArrayDecoded = decodeStringArray(from: banchoBandukeMemory2.kindArrayData)
        saveArray(kindArrayDecoded, forKey: banchoBanduke.kindArrayKey)
        let valueArrayDecoded = decodeIntArray(from: banchoBandukeMemory2.valueArrayData)
        saveArray(valueArrayDecoded, forKey: banchoBanduke.valueArrayKey)
        let czKindArrayDecoded = decodeStringArray(from: banchoBandukeMemory2.czKindArrayData)
        saveArray(czKindArrayDecoded, forKey: banchoBanduke.czKindArrayKey)
        let triggerArrayDecoded = decodeStringArray(from: banchoBandukeMemory2.triggerArrayData)
        saveArray(triggerArrayDecoded, forKey: banchoBanduke.triggerArrayKey)
        banchoBanduke.playGameSum = banchoBandukeMemory2.playGameSum
        banchoBanduke.firstHitCountCz = banchoBandukeMemory2.firstHitCountCz
        banchoBanduke.firstHitCountAt = banchoBandukeMemory2.firstHitCountAt
        banchoBanduke.firstHitInputMode = banchoBandukeMemory2.firstHitInputMode
        banchoBanduke.manualNormalGame = banchoBandukeMemory2.manualNormalGame
        banchoBanduke.manualFirstHitCountCz = banchoBandukeMemory2.manualFirstHitCountCz
        banchoBanduke.manualFirstHitCountAt = banchoBandukeMemory2.manualFirstHitCountAt
        banchoBanduke.goouzouContinueCountMiss = banchoBandukeMemory2.goouzouContinueCountMiss
        banchoBanduke.goouzouContinueCountHit = banchoBandukeMemory2.goouzouContinueCountHit
        banchoBanduke.goouzouContinueCountSum = banchoBandukeMemory2.goouzouContinueCountSum
        banchoBanduke.cccEntryCountMiss = banchoBandukeMemory2.cccEntryCountMiss
        banchoBanduke.cccEntryCountHit = banchoBandukeMemory2.cccEntryCountHit
        banchoBanduke.cccEntryCountSum = banchoBandukeMemory2.cccEntryCountSum
        banchoBanduke.kagamiBattleCountMiss = banchoBandukeMemory2.kagamiBattleCountMiss
        banchoBanduke.kagamiBattleCountHit = banchoBandukeMemory2.kagamiBattleCountHit
        banchoBanduke.kagamiBattleCountSum = banchoBandukeMemory2.kagamiBattleCountSum
        banchoBanduke.screenCount1 = banchoBandukeMemory2.screenCount1
        banchoBanduke.screenCount2 = banchoBandukeMemory2.screenCount2
        banchoBanduke.screenCount3 = banchoBandukeMemory2.screenCount3
        banchoBanduke.screenCount4 = banchoBandukeMemory2.screenCount4
        banchoBanduke.screenCount5 = banchoBandukeMemory2.screenCount5
        banchoBanduke.screenCount6 = banchoBandukeMemory2.screenCount6
        banchoBanduke.screenCount7 = banchoBandukeMemory2.screenCount7
        banchoBanduke.screenCount8 = banchoBandukeMemory2.screenCount8
        banchoBanduke.screenCount9 = banchoBandukeMemory2.screenCount9
        banchoBanduke.screenCountSum = banchoBandukeMemory2.screenCountSum
    }
    func loadMemory3() {
        banchoBanduke.voiceCount1 = banchoBandukeMemory3.voiceCount1
        banchoBanduke.voiceCount2 = banchoBandukeMemory3.voiceCount2
        banchoBanduke.voiceCount3 = banchoBandukeMemory3.voiceCount3
        banchoBanduke.voiceCount4 = banchoBandukeMemory3.voiceCount4
        banchoBanduke.voiceCount5 = banchoBandukeMemory3.voiceCount5
        banchoBanduke.voiceCount6 = banchoBandukeMemory3.voiceCount6
        banchoBanduke.voiceCount7 = banchoBandukeMemory3.voiceCount7
        banchoBanduke.voiceCount8 = banchoBandukeMemory3.voiceCount8
        banchoBanduke.voiceCount9 = banchoBandukeMemory3.voiceCount9
        banchoBanduke.voiceCount10 = banchoBandukeMemory3.voiceCount10
        banchoBanduke.voiceCount11 = banchoBandukeMemory3.voiceCount11
        banchoBanduke.voiceCount12 = banchoBandukeMemory3.voiceCount12
        banchoBanduke.voiceCountSum = banchoBandukeMemory3.voiceCountSum
        banchoBanduke.cardCount1 = banchoBandukeMemory3.cardCount1
        banchoBanduke.cardCount2 = banchoBandukeMemory3.cardCount2
        banchoBanduke.cardCount3 = banchoBandukeMemory3.cardCount3
        banchoBanduke.cardCount4 = banchoBandukeMemory3.cardCount4
        banchoBanduke.cardCount5 = banchoBandukeMemory3.cardCount5
        banchoBanduke.cardCount6 = banchoBandukeMemory3.cardCount6
        banchoBanduke.cardCount7 = banchoBandukeMemory3.cardCount7
        banchoBanduke.cardCountSum = banchoBandukeMemory3.cardCountSum
        let kindArrayDecoded = decodeStringArray(from: banchoBandukeMemory3.kindArrayData)
        saveArray(kindArrayDecoded, forKey: banchoBanduke.kindArrayKey)
        let valueArrayDecoded = decodeIntArray(from: banchoBandukeMemory3.valueArrayData)
        saveArray(valueArrayDecoded, forKey: banchoBanduke.valueArrayKey)
        let czKindArrayDecoded = decodeStringArray(from: banchoBandukeMemory3.czKindArrayData)
        saveArray(czKindArrayDecoded, forKey: banchoBanduke.czKindArrayKey)
        let triggerArrayDecoded = decodeStringArray(from: banchoBandukeMemory3.triggerArrayData)
        saveArray(triggerArrayDecoded, forKey: banchoBanduke.triggerArrayKey)
        banchoBanduke.playGameSum = banchoBandukeMemory3.playGameSum
        banchoBanduke.firstHitCountCz = banchoBandukeMemory3.firstHitCountCz
        banchoBanduke.firstHitCountAt = banchoBandukeMemory3.firstHitCountAt
        banchoBanduke.firstHitInputMode = banchoBandukeMemory3.firstHitInputMode
        banchoBanduke.manualNormalGame = banchoBandukeMemory3.manualNormalGame
        banchoBanduke.manualFirstHitCountCz = banchoBandukeMemory3.manualFirstHitCountCz
        banchoBanduke.manualFirstHitCountAt = banchoBandukeMemory3.manualFirstHitCountAt
        banchoBanduke.goouzouContinueCountMiss = banchoBandukeMemory3.goouzouContinueCountMiss
        banchoBanduke.goouzouContinueCountHit = banchoBandukeMemory3.goouzouContinueCountHit
        banchoBanduke.goouzouContinueCountSum = banchoBandukeMemory3.goouzouContinueCountSum
        banchoBanduke.cccEntryCountMiss = banchoBandukeMemory3.cccEntryCountMiss
        banchoBanduke.cccEntryCountHit = banchoBandukeMemory3.cccEntryCountHit
        banchoBanduke.cccEntryCountSum = banchoBandukeMemory3.cccEntryCountSum
        banchoBanduke.kagamiBattleCountMiss = banchoBandukeMemory3.kagamiBattleCountMiss
        banchoBanduke.kagamiBattleCountHit = banchoBandukeMemory3.kagamiBattleCountHit
        banchoBanduke.kagamiBattleCountSum = banchoBandukeMemory3.kagamiBattleCountSum
        banchoBanduke.screenCount1 = banchoBandukeMemory3.screenCount1
        banchoBanduke.screenCount2 = banchoBandukeMemory3.screenCount2
        banchoBanduke.screenCount3 = banchoBandukeMemory3.screenCount3
        banchoBanduke.screenCount4 = banchoBandukeMemory3.screenCount4
        banchoBanduke.screenCount5 = banchoBandukeMemory3.screenCount5
        banchoBanduke.screenCount6 = banchoBandukeMemory3.screenCount6
        banchoBanduke.screenCount7 = banchoBandukeMemory3.screenCount7
        banchoBanduke.screenCount8 = banchoBandukeMemory3.screenCount8
        banchoBanduke.screenCount9 = banchoBandukeMemory3.screenCount9
        banchoBanduke.screenCountSum = banchoBandukeMemory3.screenCountSum
    }
}

#Preview {
    banchoBandukeViewTop()
        .environmentObject(commonVar())
        .environmentObject(Bayes())
        .environmentObject(InterstitialViewModel())
}
