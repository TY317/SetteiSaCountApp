//
//  zegapainViewTop.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import SwiftUI

struct zegapainViewTop: View {
    @EnvironmentObject var common: commonVar
    @EnvironmentObject var bayes: Bayes
    @EnvironmentObject var viewModel: InterstitialViewModel
    @StateObject var zegapain = Zegapain()
    @State var isShowAlert: Bool = false
    @StateObject var zegapainMemory1 = ZegapainMemory1()
    @StateObject var zegapainMemory2 = ZegapainMemory2()
    @StateObject var zegapainMemory3 = ZegapainMemory3()
    var body: some View {
        NavigationStack {
            List {
                Section {
                    // 注意事項
                    Text("スロプラNEXTの利用を前提としています\n遊技前にスロプラNEXTを開始してください")
                        .foregroundStyle(Color.secondary)
                        .font(.footnote)
                } header: {
                    unitLabelMachineTopTitle(
                        machineName: zegapain.machineName,
                    )
                }

                Section {
                    // 通常時
                    NavigationLink(destination: zegapainViewNormal(
                        zegapain: zegapain,
                    )) {
                        unitLabelMenu(
                            imageSystemName: "bell.fill",
                            textBody: "通常時",
                            badgeStatus: common.zegapainMenuNormalBadge,
                        )
                    }

                    // 初当り
                    NavigationLink(destination: zegapainViewFirstHit(
                        zegapain: zegapain,
                    )) {
                        unitLabelMenu(
                            imageSystemName: "party.popper.fill",
                            textBody: "初当り",
                            badgeStatus: common.zegapainMenuFirstHitBadge,
                        )
                    }

                    // 終了画面
                    NavigationLink(destination: zegapainViewScreen(
                        zegapain: zegapain,
                    )) {
                        unitLabelMenu(
                            imageSystemName: "photo.on.rectangle.angled.fill",
                            textBody: "終了画面",
                            badgeStatus: common.zegapainMenuScreenBadge,
                        )
                    }

                    // トロフィー
                    NavigationLink(destination: commonViewKerottoTrophy()) {
                        unitLabelMenu(
                            imageSystemName: "trophy.fill",
                            textBody: "ケロットトロフィー"
                        )
                    }
//                } header: {
//                    unitLabelMachineTopTitle(
//                        machineName: zegapain.machineName,
//                        titleFont: .title,
//                    )
                }

                // 設定推測グラフ
                NavigationLink(destination: zegapainView95Ci(
                    zegapain: zegapain,
                    selection: 2,
                )) {
                    unitLabelMenu(
                        imageSystemName: "chart.bar.xaxis",
                        textBody: "設定推測グラフ"
                    )
                }

                // 設定期待値計算
                NavigationLink(destination: zegapainViewBayes(
                    zegapain: zegapain,
                )) {
                    unitLabelMenu(
                        imageSystemName: "gauge.open.with.lines.needle.33percent",
                        textBody: "設定期待値",
                        badgeStatus: common.zegapainMenuBayesBadge
                    )
                }

                // 解析サイトへのリンク
                unitLinkSectionDMM(urlString: "https://p-town.dmm.com/machines/5109")

                // コピーライト
                unitSectionCopyright {
                    Text("©サンライズ・プロジェクトゼーガ")
                    Text("©サンライズ・プロジェクトゼーガADP")
                    Text("©サンライズ")
                    Text("©Bandai Namco Sevens Inc.")
                    Text("©YAMASA NEXT")
                }
            }
        }
        // //// バッジのリセット
        .resetMachineBadgeOnAppear(machines: $common.machines, targetId: "5109")
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: zegapain.machineName,
                screenClass: screenClass
            )
        }
        .navigationTitle("メニュー")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .automatic) {
                // データ読み出し
                unitButtonLoadMemory(loadView: AnyView(zegapainSubViewLoadMemory(
                    zegapain: zegapain,
                    zegapainMemory1: zegapainMemory1,
                    zegapainMemory2: zegapainMemory2,
                    zegapainMemory3: zegapainMemory3
                )))
            }
            ToolbarItem(placement: .automatic) {
                // データ保存
                unitButtonSaveMemory(saveView: AnyView(zegapainSubViewSaveMemory(
                    zegapain: zegapain,
                    zegapainMemory1: zegapainMemory1,
                    zegapainMemory2: zegapainMemory2,
                    zegapainMemory3: zegapainMemory3
                )))
            }
            ToolbarItem(placement: .automatic) {
                // データリセット
                unitButtonReset(
                    isShowAlert: $isShowAlert,
                    action: zegapain.resetAll,
                    message: "この機種のデータを全てリセットします"
                )
            }
        }
    }
}


// ///////////////////////
// メモリーセーブ画面
// ///////////////////////
struct zegapainSubViewSaveMemory: View {
    @ObservedObject var zegapain: Zegapain
    @ObservedObject var zegapainMemory1: ZegapainMemory1
    @ObservedObject var zegapainMemory2: ZegapainMemory2
    @ObservedObject var zegapainMemory3: ZegapainMemory3
    @State var isShowSaveAlert: Bool = false

    var body: some View {
        unitViewSaveMemory(
            machineName: zegapain.machineName,
            selectedMemory: $zegapain.selectedMemory,
            memoMemory1: $zegapainMemory1.memo,
            dateDoubleMemory1: $zegapainMemory1.dateDouble,
            actionMemory1: saveMemory1,
            memoMemory2: $zegapainMemory2.memo,
            dateDoubleMemory2: $zegapainMemory2.dateDouble,
            actionMemory2: saveMemory2,
            memoMemory3: $zegapainMemory3.memo,
            dateDoubleMemory3: $zegapainMemory3.dateDouble,
            actionMemory3: saveMemory3,
            isShowSaveAlert: $isShowSaveAlert
        )
    }
    func saveMemory1() {
        zegapainMemory1.czFailSystemCountMiss = zegapain.czFailSystemCountMiss
        zegapainMemory1.czFailSystemCountHit = zegapain.czFailSystemCountHit
        zegapainMemory1.czFailSystemCountSum = zegapain.czFailSystemCountSum
        zegapainMemory1.gameArrayData = zegapain.gameArrayData
        zegapainMemory1.kindArrayData = zegapain.kindArrayData
        zegapainMemory1.bonusHitArrayData = zegapain.bonusHitArrayData
        zegapainMemory1.playGameSum = zegapain.playGameSum
        zegapainMemory1.firstHitCountCz = zegapain.firstHitCountCz
        zegapainMemory1.firstHitCountBonus = zegapain.firstHitCountBonus
        zegapainMemory1.firstHitInputMode = zegapain.firstHitInputMode
        zegapainMemory1.manualNormalGame = zegapain.manualNormalGame
        zegapainMemory1.manualFirstHitCountCz = zegapain.manualFirstHitCountCz
        zegapainMemory1.manualFirstHitCountBonus = zegapain.manualFirstHitCountBonus
        zegapainMemory1.episodeCount1 = zegapain.episodeCount1
        zegapainMemory1.episodeCount2 = zegapain.episodeCount2
        zegapainMemory1.episodeCount3 = zegapain.episodeCount3
        zegapainMemory1.episodeCount4 = zegapain.episodeCount4
        zegapainMemory1.episodeCount5 = zegapain.episodeCount5
        zegapainMemory1.episodeCount6 = zegapain.episodeCount6
        zegapainMemory1.episodeCountSum = zegapain.episodeCountSum
        zegapainMemory1.screenCount1 = zegapain.screenCount1
        zegapainMemory1.screenCount2 = zegapain.screenCount2
        zegapainMemory1.screenCount3 = zegapain.screenCount3
        zegapainMemory1.screenCount4 = zegapain.screenCount4
        zegapainMemory1.screenCount5 = zegapain.screenCount5
        zegapainMemory1.screenCount6 = zegapain.screenCount6
        zegapainMemory1.screenCount7 = zegapain.screenCount7
        zegapainMemory1.screenCount8 = zegapain.screenCount8
        zegapainMemory1.screenCount9 = zegapain.screenCount9
        zegapainMemory1.screenCount10 = zegapain.screenCount10
        zegapainMemory1.screenCountSum = zegapain.screenCountSum
    }
    func saveMemory2() {
        zegapainMemory2.czFailSystemCountMiss = zegapain.czFailSystemCountMiss
        zegapainMemory2.czFailSystemCountHit = zegapain.czFailSystemCountHit
        zegapainMemory2.czFailSystemCountSum = zegapain.czFailSystemCountSum
        zegapainMemory2.gameArrayData = zegapain.gameArrayData
        zegapainMemory2.kindArrayData = zegapain.kindArrayData
        zegapainMemory2.bonusHitArrayData = zegapain.bonusHitArrayData
        zegapainMemory2.playGameSum = zegapain.playGameSum
        zegapainMemory2.firstHitCountCz = zegapain.firstHitCountCz
        zegapainMemory2.firstHitCountBonus = zegapain.firstHitCountBonus
        zegapainMemory2.firstHitInputMode = zegapain.firstHitInputMode
        zegapainMemory2.manualNormalGame = zegapain.manualNormalGame
        zegapainMemory2.manualFirstHitCountCz = zegapain.manualFirstHitCountCz
        zegapainMemory2.manualFirstHitCountBonus = zegapain.manualFirstHitCountBonus
        zegapainMemory2.episodeCount1 = zegapain.episodeCount1
        zegapainMemory2.episodeCount2 = zegapain.episodeCount2
        zegapainMemory2.episodeCount3 = zegapain.episodeCount3
        zegapainMemory2.episodeCount4 = zegapain.episodeCount4
        zegapainMemory2.episodeCount5 = zegapain.episodeCount5
        zegapainMemory2.episodeCount6 = zegapain.episodeCount6
        zegapainMemory2.episodeCountSum = zegapain.episodeCountSum
        zegapainMemory2.screenCount1 = zegapain.screenCount1
        zegapainMemory2.screenCount2 = zegapain.screenCount2
        zegapainMemory2.screenCount3 = zegapain.screenCount3
        zegapainMemory2.screenCount4 = zegapain.screenCount4
        zegapainMemory2.screenCount5 = zegapain.screenCount5
        zegapainMemory2.screenCount6 = zegapain.screenCount6
        zegapainMemory2.screenCount7 = zegapain.screenCount7
        zegapainMemory2.screenCount8 = zegapain.screenCount8
        zegapainMemory2.screenCount9 = zegapain.screenCount9
        zegapainMemory2.screenCount10 = zegapain.screenCount10
        zegapainMemory2.screenCountSum = zegapain.screenCountSum
    }
    func saveMemory3() {
        zegapainMemory3.czFailSystemCountMiss = zegapain.czFailSystemCountMiss
        zegapainMemory3.czFailSystemCountHit = zegapain.czFailSystemCountHit
        zegapainMemory3.czFailSystemCountSum = zegapain.czFailSystemCountSum
        zegapainMemory3.gameArrayData = zegapain.gameArrayData
        zegapainMemory3.kindArrayData = zegapain.kindArrayData
        zegapainMemory3.bonusHitArrayData = zegapain.bonusHitArrayData
        zegapainMemory3.playGameSum = zegapain.playGameSum
        zegapainMemory3.firstHitCountCz = zegapain.firstHitCountCz
        zegapainMemory3.firstHitCountBonus = zegapain.firstHitCountBonus
        zegapainMemory3.firstHitInputMode = zegapain.firstHitInputMode
        zegapainMemory3.manualNormalGame = zegapain.manualNormalGame
        zegapainMemory3.manualFirstHitCountCz = zegapain.manualFirstHitCountCz
        zegapainMemory3.manualFirstHitCountBonus = zegapain.manualFirstHitCountBonus
        zegapainMemory3.episodeCount1 = zegapain.episodeCount1
        zegapainMemory3.episodeCount2 = zegapain.episodeCount2
        zegapainMemory3.episodeCount3 = zegapain.episodeCount3
        zegapainMemory3.episodeCount4 = zegapain.episodeCount4
        zegapainMemory3.episodeCount5 = zegapain.episodeCount5
        zegapainMemory3.episodeCount6 = zegapain.episodeCount6
        zegapainMemory3.episodeCountSum = zegapain.episodeCountSum
        zegapainMemory3.screenCount1 = zegapain.screenCount1
        zegapainMemory3.screenCount2 = zegapain.screenCount2
        zegapainMemory3.screenCount3 = zegapain.screenCount3
        zegapainMemory3.screenCount4 = zegapain.screenCount4
        zegapainMemory3.screenCount5 = zegapain.screenCount5
        zegapainMemory3.screenCount6 = zegapain.screenCount6
        zegapainMemory3.screenCount7 = zegapain.screenCount7
        zegapainMemory3.screenCount8 = zegapain.screenCount8
        zegapainMemory3.screenCount9 = zegapain.screenCount9
        zegapainMemory3.screenCount10 = zegapain.screenCount10
        zegapainMemory3.screenCountSum = zegapain.screenCountSum
    }
}


// ///////////////////////
// メモリーロード画面
// ///////////////////////
struct zegapainSubViewLoadMemory: View {
    @ObservedObject var zegapain: Zegapain
    @ObservedObject var zegapainMemory1: ZegapainMemory1
    @ObservedObject var zegapainMemory2: ZegapainMemory2
    @ObservedObject var zegapainMemory3: ZegapainMemory3
    @State var isShowSaveAlert: Bool = false

    var body: some View {
        unitViewLoadMemory(
            machineName: zegapain.machineName,
            selectedMemory: $zegapain.selectedMemory,
            memoMemory1: zegapainMemory1.memo,
            dateDoubleMemory1: zegapainMemory1.dateDouble,
            actionMemory1: loadMemory1,
            memoMemory2: zegapainMemory2.memo,
            dateDoubleMemory2: zegapainMemory2.dateDouble,
            actionMemory2: loadMemory2,
            memoMemory3: zegapainMemory3.memo,
            dateDoubleMemory3: zegapainMemory3.dateDouble,
            actionMemory3: loadMemory3,
            isShowLoadAlert: $isShowSaveAlert
        )
    }
    func loadMemory1() {
        zegapain.czFailSystemCountMiss = zegapainMemory1.czFailSystemCountMiss
        zegapain.czFailSystemCountHit = zegapainMemory1.czFailSystemCountHit
        zegapain.czFailSystemCountSum = zegapainMemory1.czFailSystemCountSum
        let gameArrayDecoded = decodeIntArray(from: zegapainMemory1.gameArrayData)
        saveArray(gameArrayDecoded, forKey: zegapain.gameArrayKey)
        let kindArrayDecoded = decodeStringArray(from: zegapainMemory1.kindArrayData)
        saveArray(kindArrayDecoded, forKey: zegapain.kindArrayKey)
        let bonusHitArrayDecoded = decodeStringArray(from: zegapainMemory1.bonusHitArrayData)
        saveArray(bonusHitArrayDecoded, forKey: zegapain.bonusHitArrayKey)
        zegapain.playGameSum = zegapainMemory1.playGameSum
        zegapain.firstHitCountCz = zegapainMemory1.firstHitCountCz
        zegapain.firstHitCountBonus = zegapainMemory1.firstHitCountBonus
        zegapain.firstHitInputMode = zegapainMemory1.firstHitInputMode
        zegapain.manualNormalGame = zegapainMemory1.manualNormalGame
        zegapain.manualFirstHitCountCz = zegapainMemory1.manualFirstHitCountCz
        zegapain.manualFirstHitCountBonus = zegapainMemory1.manualFirstHitCountBonus
        zegapain.episodeCount1 = zegapainMemory1.episodeCount1
        zegapain.episodeCount2 = zegapainMemory1.episodeCount2
        zegapain.episodeCount3 = zegapainMemory1.episodeCount3
        zegapain.episodeCount4 = zegapainMemory1.episodeCount4
        zegapain.episodeCount5 = zegapainMemory1.episodeCount5
        zegapain.episodeCount6 = zegapainMemory1.episodeCount6
        zegapain.episodeCountSum = zegapainMemory1.episodeCountSum
        zegapain.screenCount1 = zegapainMemory1.screenCount1
        zegapain.screenCount2 = zegapainMemory1.screenCount2
        zegapain.screenCount3 = zegapainMemory1.screenCount3
        zegapain.screenCount4 = zegapainMemory1.screenCount4
        zegapain.screenCount5 = zegapainMemory1.screenCount5
        zegapain.screenCount6 = zegapainMemory1.screenCount6
        zegapain.screenCount7 = zegapainMemory1.screenCount7
        zegapain.screenCount8 = zegapainMemory1.screenCount8
        zegapain.screenCount9 = zegapainMemory1.screenCount9
        zegapain.screenCount10 = zegapainMemory1.screenCount10
        zegapain.screenCountSum = zegapainMemory1.screenCountSum
    }
    func loadMemory2() {
        zegapain.czFailSystemCountMiss = zegapainMemory2.czFailSystemCountMiss
        zegapain.czFailSystemCountHit = zegapainMemory2.czFailSystemCountHit
        zegapain.czFailSystemCountSum = zegapainMemory2.czFailSystemCountSum
        let gameArrayDecoded = decodeIntArray(from: zegapainMemory2.gameArrayData)
        saveArray(gameArrayDecoded, forKey: zegapain.gameArrayKey)
        let kindArrayDecoded = decodeStringArray(from: zegapainMemory2.kindArrayData)
        saveArray(kindArrayDecoded, forKey: zegapain.kindArrayKey)
        let bonusHitArrayDecoded = decodeStringArray(from: zegapainMemory2.bonusHitArrayData)
        saveArray(bonusHitArrayDecoded, forKey: zegapain.bonusHitArrayKey)
        zegapain.playGameSum = zegapainMemory2.playGameSum
        zegapain.firstHitCountCz = zegapainMemory2.firstHitCountCz
        zegapain.firstHitCountBonus = zegapainMemory2.firstHitCountBonus
        zegapain.firstHitInputMode = zegapainMemory2.firstHitInputMode
        zegapain.manualNormalGame = zegapainMemory2.manualNormalGame
        zegapain.manualFirstHitCountCz = zegapainMemory2.manualFirstHitCountCz
        zegapain.manualFirstHitCountBonus = zegapainMemory2.manualFirstHitCountBonus
        zegapain.episodeCount1 = zegapainMemory2.episodeCount1
        zegapain.episodeCount2 = zegapainMemory2.episodeCount2
        zegapain.episodeCount3 = zegapainMemory2.episodeCount3
        zegapain.episodeCount4 = zegapainMemory2.episodeCount4
        zegapain.episodeCount5 = zegapainMemory2.episodeCount5
        zegapain.episodeCount6 = zegapainMemory2.episodeCount6
        zegapain.episodeCountSum = zegapainMemory2.episodeCountSum
        zegapain.screenCount1 = zegapainMemory2.screenCount1
        zegapain.screenCount2 = zegapainMemory2.screenCount2
        zegapain.screenCount3 = zegapainMemory2.screenCount3
        zegapain.screenCount4 = zegapainMemory2.screenCount4
        zegapain.screenCount5 = zegapainMemory2.screenCount5
        zegapain.screenCount6 = zegapainMemory2.screenCount6
        zegapain.screenCount7 = zegapainMemory2.screenCount7
        zegapain.screenCount8 = zegapainMemory2.screenCount8
        zegapain.screenCount9 = zegapainMemory2.screenCount9
        zegapain.screenCount10 = zegapainMemory2.screenCount10
        zegapain.screenCountSum = zegapainMemory2.screenCountSum
    }
    func loadMemory3() {
        zegapain.czFailSystemCountMiss = zegapainMemory3.czFailSystemCountMiss
        zegapain.czFailSystemCountHit = zegapainMemory3.czFailSystemCountHit
        zegapain.czFailSystemCountSum = zegapainMemory3.czFailSystemCountSum
        let gameArrayDecoded = decodeIntArray(from: zegapainMemory3.gameArrayData)
        saveArray(gameArrayDecoded, forKey: zegapain.gameArrayKey)
        let kindArrayDecoded = decodeStringArray(from: zegapainMemory3.kindArrayData)
        saveArray(kindArrayDecoded, forKey: zegapain.kindArrayKey)
        let bonusHitArrayDecoded = decodeStringArray(from: zegapainMemory3.bonusHitArrayData)
        saveArray(bonusHitArrayDecoded, forKey: zegapain.bonusHitArrayKey)
        zegapain.playGameSum = zegapainMemory3.playGameSum
        zegapain.firstHitCountCz = zegapainMemory3.firstHitCountCz
        zegapain.firstHitCountBonus = zegapainMemory3.firstHitCountBonus
        zegapain.firstHitInputMode = zegapainMemory3.firstHitInputMode
        zegapain.manualNormalGame = zegapainMemory3.manualNormalGame
        zegapain.manualFirstHitCountCz = zegapainMemory3.manualFirstHitCountCz
        zegapain.manualFirstHitCountBonus = zegapainMemory3.manualFirstHitCountBonus
        zegapain.episodeCount1 = zegapainMemory3.episodeCount1
        zegapain.episodeCount2 = zegapainMemory3.episodeCount2
        zegapain.episodeCount3 = zegapainMemory3.episodeCount3
        zegapain.episodeCount4 = zegapainMemory3.episodeCount4
        zegapain.episodeCount5 = zegapainMemory3.episodeCount5
        zegapain.episodeCount6 = zegapainMemory3.episodeCount6
        zegapain.episodeCountSum = zegapainMemory3.episodeCountSum
        zegapain.screenCount1 = zegapainMemory3.screenCount1
        zegapain.screenCount2 = zegapainMemory3.screenCount2
        zegapain.screenCount3 = zegapainMemory3.screenCount3
        zegapain.screenCount4 = zegapainMemory3.screenCount4
        zegapain.screenCount5 = zegapainMemory3.screenCount5
        zegapain.screenCount6 = zegapainMemory3.screenCount6
        zegapain.screenCount7 = zegapainMemory3.screenCount7
        zegapain.screenCount8 = zegapainMemory3.screenCount8
        zegapain.screenCount9 = zegapainMemory3.screenCount9
        zegapain.screenCount10 = zegapainMemory3.screenCount10
        zegapain.screenCountSum = zegapainMemory3.screenCountSum
    }
}

#Preview {
    zegapainViewTop()
        .environmentObject(commonVar())
        .environmentObject(Bayes())
        .environmentObject(InterstitialViewModel())
}
