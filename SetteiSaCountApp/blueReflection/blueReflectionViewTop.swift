//
//  blueReflectionViewTop.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import SwiftUI

struct blueReflectionViewTop: View {
    @EnvironmentObject var common: commonVar
    @EnvironmentObject var bayes: Bayes
    @EnvironmentObject var viewModel: InterstitialViewModel
    @StateObject var blueReflection = BlueReflection()
    @State var isShowAlert: Bool = false
    @StateObject var blueReflectionMemory1 = BlueReflectionMemory1()
    @StateObject var blueReflectionMemory2 = BlueReflectionMemory2()
    @StateObject var blueReflectionMemory3 = BlueReflectionMemory3()
    var body: some View {
        NavigationStack {
            List {
                Section {
                    // 注意事項
                    Text("打-WINの利用を前提としています\n遊技前に打-WINを開始してください")
                        .foregroundStyle(Color.secondary)
                        .font(.footnote)
                } header: {
                    unitLabelMachineTopTitle(
                        machineName: blueReflection.machineName,
                    )
                }

                Section {
                    // 通常時
                    NavigationLink(destination: blueReflectionViewNormal(
                        blueReflection: blueReflection,
                    )) {
                        unitLabelMenu(
                            imageSystemName: "bell.fill",
                            textBody: "通常時",
                            badgeStatus: common.blueReflectionMenuNormalBadge,
                        )
                    }

                    // 初当り
                    NavigationLink(destination: blueReflectionViewFirstHit(
                        blueReflection: blueReflection,
                    )) {
                        unitLabelMenu(
                            imageSystemName: "party.popper.fill",
                            textBody: "初当り",
                            badgeStatus: common.blueReflectionMenuFirstHitBadge,
                        )
                    }

                    // AT終了画面
                    NavigationLink(destination: blueReflectionViewScreen(
                        blueReflection: blueReflection,
                    )) {
                        unitLabelMenu(
                            imageSystemName: "photo.on.rectangle.angled.fill",
                            textBody: "AT終了画面",
                            badgeStatus: common.blueReflectionMenuScreenBadge,
                        )
                    }

                    // 隠れ凪
                    NavigationLink(destination: commonViewKakureNagi()) {
                        unitLabelMenu(
                            imageSystemName: "trophy.fill",
                            textBody: "隠れ凪"
                        )
                    }
//                } header: {
//                    unitLabelMachineTopTitle(
//                        machineName: blueReflection.machineName,
//                        titleFont: .title,
//                    )
                }

                // 設定推測グラフ
                NavigationLink(destination: blueReflectionView95Ci(
                    blueReflection: blueReflection,
                    selection: 1,
                )) {
                    unitLabelMenu(
                        imageSystemName: "chart.bar.xaxis",
                        textBody: "設定推測グラフ"
                    )
                }

                // 設定期待値計算
                NavigationLink(destination: blueReflectionViewBayes(
                    blueReflection: blueReflection,
                )) {
                    unitLabelMenu(
                        imageSystemName: "gauge.open.with.lines.needle.33percent",
                        textBody: "設定期待値",
                        badgeStatus: common.blueReflectionMenuBayesBadge
                    )
                }

                // 解析サイトへのリンク
                unitLinkSectionDMM(urlString: "https://p-town.dmm.com/machines/5131")

                // コピーライト
                unitSectionCopyright {
                    Text("©2021 コーエーテクモゲームス All rights reserved.")
                    Text("©2021 EXNOA LLC / コーエーテクモゲームス All rights reserved.")
                    Text("©コーエーテクモゲームス/AASA")
                    Text("©OLYMPIA")
                }
            }
        }
        // //// バッジのリセット
        .resetMachineBadgeOnAppear(machines: $common.machines, targetId: "5131")
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: blueReflection.machineName,
                screenClass: screenClass
            )
        }
        .navigationTitle("メニュー")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .automatic) {
                // データ読み出し
                unitButtonLoadMemory(loadView: AnyView(blueReflectionSubViewLoadMemory(
                    blueReflection: blueReflection,
                    blueReflectionMemory1: blueReflectionMemory1,
                    blueReflectionMemory2: blueReflectionMemory2,
                    blueReflectionMemory3: blueReflectionMemory3
                )))
            }
            ToolbarItem(placement: .automatic) {
                // データ保存
                unitButtonSaveMemory(saveView: AnyView(blueReflectionSubViewSaveMemory(
                    blueReflection: blueReflection,
                    blueReflectionMemory1: blueReflectionMemory1,
                    blueReflectionMemory2: blueReflectionMemory2,
                    blueReflectionMemory3: blueReflectionMemory3
                )))
            }
            ToolbarItem(placement: .automatic) {
                // データリセット
                unitButtonReset(
                    isShowAlert: $isShowAlert,
                    action: blueReflection.resetAll,
                    message: "この機種のデータを全てリセットします"
                )
            }
        }
    }
}


// ///////////////////////
// メモリーセーブ画面
// ///////////////////////
struct blueReflectionSubViewSaveMemory: View {
    @ObservedObject var blueReflection: BlueReflection
    @ObservedObject var blueReflectionMemory1: BlueReflectionMemory1
    @ObservedObject var blueReflectionMemory2: BlueReflectionMemory2
    @ObservedObject var blueReflectionMemory3: BlueReflectionMemory3
    @State var isShowSaveAlert: Bool = false

    var body: some View {
        unitViewSaveMemory(
            machineName: blueReflection.machineName,
            selectedMemory: $blueReflection.selectedMemory,
            memoMemory1: $blueReflectionMemory1.memo,
            dateDoubleMemory1: $blueReflectionMemory1.dateDouble,
            actionMemory1: saveMemory1,
            memoMemory2: $blueReflectionMemory2.memo,
            dateDoubleMemory2: $blueReflectionMemory2.dateDouble,
            actionMemory2: saveMemory2,
            memoMemory3: $blueReflectionMemory3.memo,
            dateDoubleMemory3: $blueReflectionMemory3.dateDouble,
            actionMemory3: saveMemory3,
            isShowSaveAlert: $isShowSaveAlert
        )
    }
    func saveMemory1() {
        blueReflectionMemory1.messageCount1 = blueReflection.messageCount1
        blueReflectionMemory1.messageCount2 = blueReflection.messageCount2
        blueReflectionMemory1.messageCount3 = blueReflection.messageCount3
        blueReflectionMemory1.messageCount4 = blueReflection.messageCount4
        blueReflectionMemory1.messageCount5 = blueReflection.messageCount5
        blueReflectionMemory1.messageCount6 = blueReflection.messageCount6
        blueReflectionMemory1.messageCount7 = blueReflection.messageCount7
        blueReflectionMemory1.messageCountSum = blueReflection.messageCountSum
        blueReflectionMemory1.suikaHenshinCountHit = blueReflection.suikaHenshinCountHit
        blueReflectionMemory1.suikaHenshinCountSum = blueReflection.suikaHenshinCountSum
        blueReflectionMemory1.kokoroReplayCountHit = blueReflection.kokoroReplayCountHit
        blueReflectionMemory1.kokoroReplayCountSum = blueReflection.kokoroReplayCountSum
        blueReflectionMemory1.kokoroSuikaCountHit = blueReflection.kokoroSuikaCountHit
        blueReflectionMemory1.kokoroSuikaCountSum = blueReflection.kokoroSuikaCountSum
        blueReflectionMemory1.hikimodoshiCountMiss = blueReflection.hikimodoshiCountMiss
        blueReflectionMemory1.hikimodoshiCountHit = blueReflection.hikimodoshiCountHit
        blueReflectionMemory1.hikimodoshiCountSum = blueReflection.hikimodoshiCountSum
        blueReflectionMemory1.kakenukeCountMiss = blueReflection.kakenukeCountMiss
        blueReflectionMemory1.kakenukeCountHit = blueReflection.kakenukeCountHit
        blueReflectionMemory1.kakenukeCountSum = blueReflection.kakenukeCountSum
        blueReflectionMemory1.gameArrayData = blueReflection.gameArrayData
        blueReflectionMemory1.categoryArrayData = blueReflection.categoryArrayData
        blueReflectionMemory1.triggerArrayData = blueReflection.triggerArrayData
        blueReflectionMemory1.playGameSum = blueReflection.playGameSum
        blueReflectionMemory1.firstHitCountAt = blueReflection.firstHitCountAt
        blueReflectionMemory1.firstHitInputMode = blueReflection.firstHitInputMode
        blueReflectionMemory1.manualNormalGame = blueReflection.manualNormalGame
        blueReflectionMemory1.manualFirstHitCountAt = blueReflection.manualFirstHitCountAt
        blueReflectionMemory1.screenCount1 = blueReflection.screenCount1
        blueReflectionMemory1.screenCount2 = blueReflection.screenCount2
        blueReflectionMemory1.screenCount3 = blueReflection.screenCount3
        blueReflectionMemory1.screenCount4 = blueReflection.screenCount4
        blueReflectionMemory1.screenCount5 = blueReflection.screenCount5
        blueReflectionMemory1.screenCount6 = blueReflection.screenCount6
        blueReflectionMemory1.screenCount7 = blueReflection.screenCount7
        blueReflectionMemory1.screenCount8 = blueReflection.screenCount8
        blueReflectionMemory1.screenCountSum = blueReflection.screenCountSum
    }
    func saveMemory2() {
        blueReflectionMemory2.messageCount1 = blueReflection.messageCount1
        blueReflectionMemory2.messageCount2 = blueReflection.messageCount2
        blueReflectionMemory2.messageCount3 = blueReflection.messageCount3
        blueReflectionMemory2.messageCount4 = blueReflection.messageCount4
        blueReflectionMemory2.messageCount5 = blueReflection.messageCount5
        blueReflectionMemory2.messageCount6 = blueReflection.messageCount6
        blueReflectionMemory2.messageCount7 = blueReflection.messageCount7
        blueReflectionMemory2.messageCountSum = blueReflection.messageCountSum
        blueReflectionMemory2.suikaHenshinCountHit = blueReflection.suikaHenshinCountHit
        blueReflectionMemory2.suikaHenshinCountSum = blueReflection.suikaHenshinCountSum
        blueReflectionMemory2.kokoroReplayCountHit = blueReflection.kokoroReplayCountHit
        blueReflectionMemory2.kokoroReplayCountSum = blueReflection.kokoroReplayCountSum
        blueReflectionMemory2.kokoroSuikaCountHit = blueReflection.kokoroSuikaCountHit
        blueReflectionMemory2.kokoroSuikaCountSum = blueReflection.kokoroSuikaCountSum
        blueReflectionMemory2.hikimodoshiCountMiss = blueReflection.hikimodoshiCountMiss
        blueReflectionMemory2.hikimodoshiCountHit = blueReflection.hikimodoshiCountHit
        blueReflectionMemory2.hikimodoshiCountSum = blueReflection.hikimodoshiCountSum
        blueReflectionMemory2.kakenukeCountMiss = blueReflection.kakenukeCountMiss
        blueReflectionMemory2.kakenukeCountHit = blueReflection.kakenukeCountHit
        blueReflectionMemory2.kakenukeCountSum = blueReflection.kakenukeCountSum
        blueReflectionMemory2.gameArrayData = blueReflection.gameArrayData
        blueReflectionMemory2.categoryArrayData = blueReflection.categoryArrayData
        blueReflectionMemory2.triggerArrayData = blueReflection.triggerArrayData
        blueReflectionMemory2.playGameSum = blueReflection.playGameSum
        blueReflectionMemory2.firstHitCountAt = blueReflection.firstHitCountAt
        blueReflectionMemory2.firstHitInputMode = blueReflection.firstHitInputMode
        blueReflectionMemory2.manualNormalGame = blueReflection.manualNormalGame
        blueReflectionMemory2.manualFirstHitCountAt = blueReflection.manualFirstHitCountAt
        blueReflectionMemory2.screenCount1 = blueReflection.screenCount1
        blueReflectionMemory2.screenCount2 = blueReflection.screenCount2
        blueReflectionMemory2.screenCount3 = blueReflection.screenCount3
        blueReflectionMemory2.screenCount4 = blueReflection.screenCount4
        blueReflectionMemory2.screenCount5 = blueReflection.screenCount5
        blueReflectionMemory2.screenCount6 = blueReflection.screenCount6
        blueReflectionMemory2.screenCount7 = blueReflection.screenCount7
        blueReflectionMemory2.screenCount8 = blueReflection.screenCount8
        blueReflectionMemory2.screenCountSum = blueReflection.screenCountSum
    }
    func saveMemory3() {
        blueReflectionMemory3.messageCount1 = blueReflection.messageCount1
        blueReflectionMemory3.messageCount2 = blueReflection.messageCount2
        blueReflectionMemory3.messageCount3 = blueReflection.messageCount3
        blueReflectionMemory3.messageCount4 = blueReflection.messageCount4
        blueReflectionMemory3.messageCount5 = blueReflection.messageCount5
        blueReflectionMemory3.messageCount6 = blueReflection.messageCount6
        blueReflectionMemory3.messageCount7 = blueReflection.messageCount7
        blueReflectionMemory3.messageCountSum = blueReflection.messageCountSum
        blueReflectionMemory3.suikaHenshinCountHit = blueReflection.suikaHenshinCountHit
        blueReflectionMemory3.suikaHenshinCountSum = blueReflection.suikaHenshinCountSum
        blueReflectionMemory3.kokoroReplayCountHit = blueReflection.kokoroReplayCountHit
        blueReflectionMemory3.kokoroReplayCountSum = blueReflection.kokoroReplayCountSum
        blueReflectionMemory3.kokoroSuikaCountHit = blueReflection.kokoroSuikaCountHit
        blueReflectionMemory3.kokoroSuikaCountSum = blueReflection.kokoroSuikaCountSum
        blueReflectionMemory3.hikimodoshiCountMiss = blueReflection.hikimodoshiCountMiss
        blueReflectionMemory3.hikimodoshiCountHit = blueReflection.hikimodoshiCountHit
        blueReflectionMemory3.hikimodoshiCountSum = blueReflection.hikimodoshiCountSum
        blueReflectionMemory3.kakenukeCountMiss = blueReflection.kakenukeCountMiss
        blueReflectionMemory3.kakenukeCountHit = blueReflection.kakenukeCountHit
        blueReflectionMemory3.kakenukeCountSum = blueReflection.kakenukeCountSum
        blueReflectionMemory3.gameArrayData = blueReflection.gameArrayData
        blueReflectionMemory3.categoryArrayData = blueReflection.categoryArrayData
        blueReflectionMemory3.triggerArrayData = blueReflection.triggerArrayData
        blueReflectionMemory3.playGameSum = blueReflection.playGameSum
        blueReflectionMemory3.firstHitCountAt = blueReflection.firstHitCountAt
        blueReflectionMemory3.firstHitInputMode = blueReflection.firstHitInputMode
        blueReflectionMemory3.manualNormalGame = blueReflection.manualNormalGame
        blueReflectionMemory3.manualFirstHitCountAt = blueReflection.manualFirstHitCountAt
        blueReflectionMemory3.screenCount1 = blueReflection.screenCount1
        blueReflectionMemory3.screenCount2 = blueReflection.screenCount2
        blueReflectionMemory3.screenCount3 = blueReflection.screenCount3
        blueReflectionMemory3.screenCount4 = blueReflection.screenCount4
        blueReflectionMemory3.screenCount5 = blueReflection.screenCount5
        blueReflectionMemory3.screenCount6 = blueReflection.screenCount6
        blueReflectionMemory3.screenCount7 = blueReflection.screenCount7
        blueReflectionMemory3.screenCount8 = blueReflection.screenCount8
        blueReflectionMemory3.screenCountSum = blueReflection.screenCountSum
    }
}


// ///////////////////////
// メモリーロード画面
// ///////////////////////
struct blueReflectionSubViewLoadMemory: View {
    @ObservedObject var blueReflection: BlueReflection
    @ObservedObject var blueReflectionMemory1: BlueReflectionMemory1
    @ObservedObject var blueReflectionMemory2: BlueReflectionMemory2
    @ObservedObject var blueReflectionMemory3: BlueReflectionMemory3
    @State var isShowSaveAlert: Bool = false

    var body: some View {
        unitViewLoadMemory(
            machineName: blueReflection.machineName,
            selectedMemory: $blueReflection.selectedMemory,
            memoMemory1: blueReflectionMemory1.memo,
            dateDoubleMemory1: blueReflectionMemory1.dateDouble,
            actionMemory1: loadMemory1,
            memoMemory2: blueReflectionMemory2.memo,
            dateDoubleMemory2: blueReflectionMemory2.dateDouble,
            actionMemory2: loadMemory2,
            memoMemory3: blueReflectionMemory3.memo,
            dateDoubleMemory3: blueReflectionMemory3.dateDouble,
            actionMemory3: loadMemory3,
            isShowLoadAlert: $isShowSaveAlert
        )
    }
    func loadMemory1() {
        blueReflection.messageCount1 = blueReflectionMemory1.messageCount1
        blueReflection.messageCount2 = blueReflectionMemory1.messageCount2
        blueReflection.messageCount3 = blueReflectionMemory1.messageCount3
        blueReflection.messageCount4 = blueReflectionMemory1.messageCount4
        blueReflection.messageCount5 = blueReflectionMemory1.messageCount5
        blueReflection.messageCount6 = blueReflectionMemory1.messageCount6
        blueReflection.messageCount7 = blueReflectionMemory1.messageCount7
        blueReflection.messageCountSum = blueReflectionMemory1.messageCountSum
        blueReflection.suikaHenshinCountHit = blueReflectionMemory1.suikaHenshinCountHit
        blueReflection.suikaHenshinCountSum = blueReflectionMemory1.suikaHenshinCountSum
        blueReflection.kokoroReplayCountHit = blueReflectionMemory1.kokoroReplayCountHit
        blueReflection.kokoroReplayCountSum = blueReflectionMemory1.kokoroReplayCountSum
        blueReflection.kokoroSuikaCountHit = blueReflectionMemory1.kokoroSuikaCountHit
        blueReflection.kokoroSuikaCountSum = blueReflectionMemory1.kokoroSuikaCountSum
        blueReflection.hikimodoshiCountMiss = blueReflectionMemory1.hikimodoshiCountMiss
        blueReflection.hikimodoshiCountHit = blueReflectionMemory1.hikimodoshiCountHit
        blueReflection.hikimodoshiCountSum = blueReflectionMemory1.hikimodoshiCountSum
        blueReflection.kakenukeCountMiss = blueReflectionMemory1.kakenukeCountMiss
        blueReflection.kakenukeCountHit = blueReflectionMemory1.kakenukeCountHit
        blueReflection.kakenukeCountSum = blueReflectionMemory1.kakenukeCountSum
        let gameArrayDecoded = decodeIntArray(from: blueReflectionMemory1.gameArrayData)
        saveArray(gameArrayDecoded, forKey: blueReflection.gameArrayKey)
        let categoryArrayDecoded = decodeStringArray(from: blueReflectionMemory1.categoryArrayData)
        saveArray(categoryArrayDecoded, forKey: blueReflection.categoryArrayKey)
        let triggerArrayDecoded = decodeStringArray(from: blueReflectionMemory1.triggerArrayData)
        saveArray(triggerArrayDecoded, forKey: blueReflection.triggerArrayKey)
        blueReflection.playGameSum = blueReflectionMemory1.playGameSum
        blueReflection.firstHitCountAt = blueReflectionMemory1.firstHitCountAt
        blueReflection.firstHitInputMode = blueReflectionMemory1.firstHitInputMode
        blueReflection.manualNormalGame = blueReflectionMemory1.manualNormalGame
        blueReflection.manualFirstHitCountAt = blueReflectionMemory1.manualFirstHitCountAt
        blueReflection.screenCount1 = blueReflectionMemory1.screenCount1
        blueReflection.screenCount2 = blueReflectionMemory1.screenCount2
        blueReflection.screenCount3 = blueReflectionMemory1.screenCount3
        blueReflection.screenCount4 = blueReflectionMemory1.screenCount4
        blueReflection.screenCount5 = blueReflectionMemory1.screenCount5
        blueReflection.screenCount6 = blueReflectionMemory1.screenCount6
        blueReflection.screenCount7 = blueReflectionMemory1.screenCount7
        blueReflection.screenCount8 = blueReflectionMemory1.screenCount8
        blueReflection.screenCountSum = blueReflectionMemory1.screenCountSum
    }
    func loadMemory2() {
        blueReflection.messageCount1 = blueReflectionMemory2.messageCount1
        blueReflection.messageCount2 = blueReflectionMemory2.messageCount2
        blueReflection.messageCount3 = blueReflectionMemory2.messageCount3
        blueReflection.messageCount4 = blueReflectionMemory2.messageCount4
        blueReflection.messageCount5 = blueReflectionMemory2.messageCount5
        blueReflection.messageCount6 = blueReflectionMemory2.messageCount6
        blueReflection.messageCount7 = blueReflectionMemory2.messageCount7
        blueReflection.messageCountSum = blueReflectionMemory2.messageCountSum
        blueReflection.suikaHenshinCountHit = blueReflectionMemory2.suikaHenshinCountHit
        blueReflection.suikaHenshinCountSum = blueReflectionMemory2.suikaHenshinCountSum
        blueReflection.kokoroReplayCountHit = blueReflectionMemory2.kokoroReplayCountHit
        blueReflection.kokoroReplayCountSum = blueReflectionMemory2.kokoroReplayCountSum
        blueReflection.kokoroSuikaCountHit = blueReflectionMemory2.kokoroSuikaCountHit
        blueReflection.kokoroSuikaCountSum = blueReflectionMemory2.kokoroSuikaCountSum
        blueReflection.hikimodoshiCountMiss = blueReflectionMemory2.hikimodoshiCountMiss
        blueReflection.hikimodoshiCountHit = blueReflectionMemory2.hikimodoshiCountHit
        blueReflection.hikimodoshiCountSum = blueReflectionMemory2.hikimodoshiCountSum
        blueReflection.kakenukeCountMiss = blueReflectionMemory2.kakenukeCountMiss
        blueReflection.kakenukeCountHit = blueReflectionMemory2.kakenukeCountHit
        blueReflection.kakenukeCountSum = blueReflectionMemory2.kakenukeCountSum
        let gameArrayDecoded = decodeIntArray(from: blueReflectionMemory2.gameArrayData)
        saveArray(gameArrayDecoded, forKey: blueReflection.gameArrayKey)
        let categoryArrayDecoded = decodeStringArray(from: blueReflectionMemory2.categoryArrayData)
        saveArray(categoryArrayDecoded, forKey: blueReflection.categoryArrayKey)
        let triggerArrayDecoded = decodeStringArray(from: blueReflectionMemory2.triggerArrayData)
        saveArray(triggerArrayDecoded, forKey: blueReflection.triggerArrayKey)
        blueReflection.playGameSum = blueReflectionMemory2.playGameSum
        blueReflection.firstHitCountAt = blueReflectionMemory2.firstHitCountAt
        blueReflection.firstHitInputMode = blueReflectionMemory2.firstHitInputMode
        blueReflection.manualNormalGame = blueReflectionMemory2.manualNormalGame
        blueReflection.manualFirstHitCountAt = blueReflectionMemory2.manualFirstHitCountAt
        blueReflection.screenCount1 = blueReflectionMemory2.screenCount1
        blueReflection.screenCount2 = blueReflectionMemory2.screenCount2
        blueReflection.screenCount3 = blueReflectionMemory2.screenCount3
        blueReflection.screenCount4 = blueReflectionMemory2.screenCount4
        blueReflection.screenCount5 = blueReflectionMemory2.screenCount5
        blueReflection.screenCount6 = blueReflectionMemory2.screenCount6
        blueReflection.screenCount7 = blueReflectionMemory2.screenCount7
        blueReflection.screenCount8 = blueReflectionMemory2.screenCount8
        blueReflection.screenCountSum = blueReflectionMemory2.screenCountSum
    }
    func loadMemory3() {
        blueReflection.messageCount1 = blueReflectionMemory3.messageCount1
        blueReflection.messageCount2 = blueReflectionMemory3.messageCount2
        blueReflection.messageCount3 = blueReflectionMemory3.messageCount3
        blueReflection.messageCount4 = blueReflectionMemory3.messageCount4
        blueReflection.messageCount5 = blueReflectionMemory3.messageCount5
        blueReflection.messageCount6 = blueReflectionMemory3.messageCount6
        blueReflection.messageCount7 = blueReflectionMemory3.messageCount7
        blueReflection.messageCountSum = blueReflectionMemory3.messageCountSum
        blueReflection.suikaHenshinCountHit = blueReflectionMemory3.suikaHenshinCountHit
        blueReflection.suikaHenshinCountSum = blueReflectionMemory3.suikaHenshinCountSum
        blueReflection.kokoroReplayCountHit = blueReflectionMemory3.kokoroReplayCountHit
        blueReflection.kokoroReplayCountSum = blueReflectionMemory3.kokoroReplayCountSum
        blueReflection.kokoroSuikaCountHit = blueReflectionMemory3.kokoroSuikaCountHit
        blueReflection.kokoroSuikaCountSum = blueReflectionMemory3.kokoroSuikaCountSum
        blueReflection.hikimodoshiCountMiss = blueReflectionMemory3.hikimodoshiCountMiss
        blueReflection.hikimodoshiCountHit = blueReflectionMemory3.hikimodoshiCountHit
        blueReflection.hikimodoshiCountSum = blueReflectionMemory3.hikimodoshiCountSum
        blueReflection.kakenukeCountMiss = blueReflectionMemory3.kakenukeCountMiss
        blueReflection.kakenukeCountHit = blueReflectionMemory3.kakenukeCountHit
        blueReflection.kakenukeCountSum = blueReflectionMemory3.kakenukeCountSum
        let gameArrayDecoded = decodeIntArray(from: blueReflectionMemory3.gameArrayData)
        saveArray(gameArrayDecoded, forKey: blueReflection.gameArrayKey)
        let categoryArrayDecoded = decodeStringArray(from: blueReflectionMemory3.categoryArrayData)
        saveArray(categoryArrayDecoded, forKey: blueReflection.categoryArrayKey)
        let triggerArrayDecoded = decodeStringArray(from: blueReflectionMemory3.triggerArrayData)
        saveArray(triggerArrayDecoded, forKey: blueReflection.triggerArrayKey)
        blueReflection.playGameSum = blueReflectionMemory3.playGameSum
        blueReflection.firstHitCountAt = blueReflectionMemory3.firstHitCountAt
        blueReflection.firstHitInputMode = blueReflectionMemory3.firstHitInputMode
        blueReflection.manualNormalGame = blueReflectionMemory3.manualNormalGame
        blueReflection.manualFirstHitCountAt = blueReflectionMemory3.manualFirstHitCountAt
        blueReflection.screenCount1 = blueReflectionMemory3.screenCount1
        blueReflection.screenCount2 = blueReflectionMemory3.screenCount2
        blueReflection.screenCount3 = blueReflectionMemory3.screenCount3
        blueReflection.screenCount4 = blueReflectionMemory3.screenCount4
        blueReflection.screenCount5 = blueReflectionMemory3.screenCount5
        blueReflection.screenCount6 = blueReflectionMemory3.screenCount6
        blueReflection.screenCount7 = blueReflectionMemory3.screenCount7
        blueReflection.screenCount8 = blueReflectionMemory3.screenCount8
        blueReflection.screenCountSum = blueReflectionMemory3.screenCountSum
    }
}

#Preview {
    blueReflectionViewTop()
        .environmentObject(commonVar())
        .environmentObject(Bayes())
        .environmentObject(InterstitialViewModel())
}
