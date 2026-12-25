//
//  assaultLilyViewTop.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import SwiftUI

struct assaultLilyViewTop: View {
    @EnvironmentObject var common: commonVar
    @EnvironmentObject var bayes: Bayes
    @EnvironmentObject var viewModel: InterstitialViewModel
    @StateObject var assaultLily = AssaultLily()
    @State var isShowAlert: Bool = false
    @StateObject var assaultLilyMemory1 = AssaultLilyMemory1()
    @StateObject var assaultLilyMemory2 = AssaultLilyMemory2()
    @StateObject var assaultLilyMemory3 = AssaultLilyMemory3()
    var body: some View {
        NavigationStack {
            List {
                Section {
                    // 通常時
                    NavigationLink(destination: assaultLilyViewNormal(
                        assaultLily: assaultLily,
                    )) {
                        unitLabelMenu(
                            imageSystemName: "bell.fill",
                            textBody: "通常時",
                            badgeStatus: common.assaultLilyMenuNormalBadge,
                        )
                    }

                    // 初当り
                    NavigationLink(destination: assaultLilyViewFirstHit(
                        assaultLily: assaultLily,
                    )) {
                        unitLabelMenu(
                            imageSystemName: "party.popper.fill",
                            textBody: "初当り",
                            badgeStatus: common.assaultLilyMenuFirstHitBadge,
                        )
                    }

                    // ボーナス中
                    NavigationLink(destination: assaultLilyViewBonusDuring(
                        assaultLily: assaultLily,
                    )) {
                        unitLabelMenu(
                            imageSystemName: "star.fill",
                            textBody: "ボーナス中",
                            badgeStatus: common.assaultLilyMenuBonusDuringBadge,
                        )
                    }

                    // ボーナス終了画面
                    NavigationLink(destination: assaultLilyViewBonusScreen(
                        assaultLily: assaultLily,
                    )) {
                        unitLabelMenu(
                            imageSystemName: "photo.on.rectangle.angled",
                            textBody: "ボーナス終了画面",
                            badgeStatus: common.assaultLilyMenuBonusScreenBadge,
                        )
                    }

                    // AT終了画面
                    NavigationLink(destination: assaultLilyViewScreen(
                        assaultLily: assaultLily,
                    )) {
                        unitLabelMenu(
                            imageSystemName: "photo.on.rectangle.angled.fill",
                            textBody: "AT終了画面",
                            badgeStatus: common.assaultLilyMenuScreenBadge,
                        )
                    }

                    // エンディング
                    NavigationLink(destination: assaultLilyViewEnding(
                        assaultLily: assaultLily,
                    )) {
                        unitLabelMenu(
                            imageSystemName: "flag.pattern.checkered",
                            textBody: "エンディング",
                            badgeStatus: common.assaultLilyMenuEndingBadge,
                        )
                    }

                    // トロフィー
                    NavigationLink(destination: commonViewNamichanTrophy()) {
                        unitLabelMenu(
                            imageSystemName: "trophy.fill",
                            textBody: "ナミちゃんトロフィー"
                        )
                    }
                } header: {
                    unitLabelMachineTopTitle(
                        machineName: assaultLily.machineName,
                        titleFont: .title,
                    )
                }

                // 設定推測グラフ
                NavigationLink(destination: assaultLilyView95Ci(
                    assaultLily: assaultLily,
                    selection: 1,
                )) {
                    unitLabelMenu(
                        imageSystemName: "chart.bar.xaxis",
                        textBody: "設定推測グラフ"
                    )
                }

                // 設定期待値計算
                NavigationLink(destination: assaultLilyViewBayes(
                    assaultLily: assaultLily,
                )) {
                    unitLabelMenu(
                        imageSystemName: "gauge.open.with.lines.needle.33percent",
                        textBody: "設定期待値",
                        badgeStatus: common.assaultLilyMenuBayesBadge
                    )
                }

                // 解析サイトへのリンク
                unitLinkSectionDMM(urlString: "https://p-town.dmm.com/machines/5147")

                // コピーライト
                unitSectionCopyright {
                    Text("©AZONE INTERNATIONAL・acus/アサルトリリィプロジェクト")
                    Text("©WFS")
                    Text("©SHAFT")
                    Text("©NANASHOW")
                }
            }
        }
        // //// バッジのリセット
        .resetMachineBadgeOnAppear(machines: $common.machines, targetId: "5147")
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: assaultLily.machineName,
                screenClass: screenClass
            )
        }
        .navigationTitle("メニュー")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .automatic) {
                // データ読み出し
                unitButtonLoadMemory(loadView: AnyView(assaultLilySubViewLoadMemory(
                    assaultLily: assaultLily,
                    assaultLilyMemory1: assaultLilyMemory1,
                    assaultLilyMemory2: assaultLilyMemory2,
                    assaultLilyMemory3: assaultLilyMemory3
                )))
            }
            ToolbarItem(placement: .automatic) {
                // データ保存
                unitButtonSaveMemory(saveView: AnyView(assaultLilySubViewSaveMemory(
                    assaultLily: assaultLily,
                    assaultLilyMemory1: assaultLilyMemory1,
                    assaultLilyMemory2: assaultLilyMemory2,
                    assaultLilyMemory3: assaultLilyMemory3
                )))
            }
            ToolbarItem(placement: .automatic) {
                // データリセット
                unitButtonReset(
                    isShowAlert: $isShowAlert,
                    action: assaultLily.resetAll,
                    message: "この機種のデータを全てリセットします"
                )
            }
        }
    }
}


// ///////////////////////
// メモリーセーブ画面
// ///////////////////////
struct assaultLilySubViewSaveMemory: View {
    @ObservedObject var assaultLily: AssaultLily
    @ObservedObject var assaultLilyMemory1: AssaultLilyMemory1
    @ObservedObject var assaultLilyMemory2: AssaultLilyMemory2
    @ObservedObject var assaultLilyMemory3: AssaultLilyMemory3
    @State var isShowSaveAlert: Bool = false

    var body: some View {
        unitViewSaveMemory(
            machineName: assaultLily.machineName,
            selectedMemory: $assaultLily.selectedMemory,
            memoMemory1: $assaultLilyMemory1.memo,
            dateDoubleMemory1: $assaultLilyMemory1.dateDouble,
            actionMemory1: saveMemory1,
            memoMemory2: $assaultLilyMemory2.memo,
            dateDoubleMemory2: $assaultLilyMemory2.dateDouble,
            actionMemory2: saveMemory2,
            memoMemory3: $assaultLilyMemory3.memo,
            dateDoubleMemory3: $assaultLilyMemory3.dateDouble,
            actionMemory3: saveMemory3,
            isShowSaveAlert: $isShowSaveAlert
        )
    }
    func saveMemory1() {
        assaultLilyMemory1.eyecatchCount1 = assaultLily.eyecatchCount1
        assaultLilyMemory1.eyecatchCount2 = assaultLily.eyecatchCount2
        assaultLilyMemory1.eyecatchCount3 = assaultLily.eyecatchCount3
        assaultLilyMemory1.eyecatchCount4 = assaultLily.eyecatchCount4
        assaultLilyMemory1.eyecatchCount5 = assaultLily.eyecatchCount5
        assaultLilyMemory1.eyecatchCount6 = assaultLily.eyecatchCount6
        assaultLilyMemory1.eyecatchCount7 = assaultLily.eyecatchCount7
        assaultLilyMemory1.eyecatchCount8 = assaultLily.eyecatchCount8
        assaultLilyMemory1.eyecatchCount9 = assaultLily.eyecatchCount9
        assaultLilyMemory1.eyecatchCount10 = assaultLily.eyecatchCount10
        assaultLilyMemory1.eyecatchCountSum = assaultLily.eyecatchCountSum
        assaultLilyMemory1.playGameSum = assaultLily.playGameSum
        assaultLilyMemory1.firstHitCountCz = assaultLily.firstHitCountCz
        assaultLilyMemory1.firstHitCountBonus = assaultLily.firstHitCountBonus
        assaultLilyMemory1.firstHitCountAt = assaultLily.firstHitCountAt
        assaultLilyMemory1.firstHitCountSum = assaultLily.firstHitCountSum
        assaultLilyMemory1.firstHitInputMode = assaultLily.firstHitInputMode
        assaultLilyMemory1.manualNormalGame = assaultLily.manualNormalGame
        assaultLilyMemory1.manualFirstHitCountCz = assaultLily.manualFirstHitCountCz
        assaultLilyMemory1.manualFirstHitCountBonus = assaultLily.manualFirstHitCountBonus
        assaultLilyMemory1.manualFirstHitCountAt = assaultLily.manualFirstHitCountAt
        assaultLilyMemory1.pt500CountRiri = assaultLily.pt500CountRiri
        assaultLilyMemory1.pt500CzCountRiri = assaultLily.pt500CzCountRiri
        assaultLilyMemory1.pt500CountYuyu = assaultLily.pt500CountYuyu
        assaultLilyMemory1.pt500CzCountYuyu = assaultLily.pt500CzCountYuyu
        assaultLilyMemory1.pt500CountBoth = assaultLily.pt500CountBoth
        assaultLilyMemory1.pt500CzCountBoth = assaultLily.pt500CzCountBoth
        assaultLilyMemory1.refrainWhite7Count = assaultLily.refrainWhite7Count
        assaultLilyMemory1.refrainHitCount = assaultLily.refrainHitCount
        assaultLilyMemory1.chanceCount1 = assaultLily.chanceCount1
        assaultLilyMemory1.chanceCount2 = assaultLily.chanceCount2
        assaultLilyMemory1.chanceCountSum = assaultLily.chanceCountSum
        assaultLilyMemory1.bonusScreenCount1 = assaultLily.bonusScreenCount1
        assaultLilyMemory1.bonusScreenCount2 = assaultLily.bonusScreenCount2
        assaultLilyMemory1.bonusScreenCount3 = assaultLily.bonusScreenCount3
        assaultLilyMemory1.bonusScreenCount4 = assaultLily.bonusScreenCount4
        assaultLilyMemory1.bonusScreenCountSum = assaultLily.bonusScreenCountSum
        assaultLilyMemory1.screenCount1 = assaultLily.screenCount1
        assaultLilyMemory1.screenCount2 = assaultLily.screenCount2
        assaultLilyMemory1.screenCount3 = assaultLily.screenCount3
        assaultLilyMemory1.screenCount4 = assaultLily.screenCount4
        assaultLilyMemory1.screenCount5 = assaultLily.screenCount5
        assaultLilyMemory1.screenCount6 = assaultLily.screenCount6
        assaultLilyMemory1.screenCount7 = assaultLily.screenCount7
        assaultLilyMemory1.screenCount8 = assaultLily.screenCount8
        assaultLilyMemory1.screenCount9 = assaultLily.screenCount9
        assaultLilyMemory1.screenCount10 = assaultLily.screenCount10
        assaultLilyMemory1.screenCountSum = assaultLily.screenCountSum
        assaultLilyMemory1.endingCount1 = assaultLily.endingCount1
        assaultLilyMemory1.endingCount2 = assaultLily.endingCount2
        assaultLilyMemory1.endingCount3 = assaultLily.endingCount3
        assaultLilyMemory1.endingCount4 = assaultLily.endingCount4
        assaultLilyMemory1.endingCount5 = assaultLily.endingCount5
        assaultLilyMemory1.endingCount6 = assaultLily.endingCount6
        assaultLilyMemory1.endingCount7 = assaultLily.endingCount7
        assaultLilyMemory1.endingCount8 = assaultLily.endingCount8
        assaultLilyMemory1.endingCount9 = assaultLily.endingCount9
        assaultLilyMemory1.endingCount10 = assaultLily.endingCount10
        assaultLilyMemory1.endingCount11 = assaultLily.endingCount11
        assaultLilyMemory1.endingCountSum = assaultLily.endingCountSum
        assaultLilyMemory1.gameArrayData = assaultLily.gameArrayData
        assaultLilyMemory1.categoryArrayData = assaultLily.categoryArrayData
        assaultLilyMemory1.kindArrayData = assaultLily.kindArrayData
        assaultLilyMemory1.atHitArrayData = assaultLily.atHitArrayData
    }
    func saveMemory2() {
        assaultLilyMemory2.eyecatchCount1 = assaultLily.eyecatchCount1
        assaultLilyMemory2.eyecatchCount2 = assaultLily.eyecatchCount2
        assaultLilyMemory2.eyecatchCount3 = assaultLily.eyecatchCount3
        assaultLilyMemory2.eyecatchCount4 = assaultLily.eyecatchCount4
        assaultLilyMemory2.eyecatchCount5 = assaultLily.eyecatchCount5
        assaultLilyMemory2.eyecatchCount6 = assaultLily.eyecatchCount6
        assaultLilyMemory2.eyecatchCount7 = assaultLily.eyecatchCount7
        assaultLilyMemory2.eyecatchCount8 = assaultLily.eyecatchCount8
        assaultLilyMemory2.eyecatchCount9 = assaultLily.eyecatchCount9
        assaultLilyMemory2.eyecatchCount10 = assaultLily.eyecatchCount10
        assaultLilyMemory2.eyecatchCountSum = assaultLily.eyecatchCountSum
        assaultLilyMemory2.playGameSum = assaultLily.playGameSum
        assaultLilyMemory2.firstHitCountCz = assaultLily.firstHitCountCz
        assaultLilyMemory2.firstHitCountBonus = assaultLily.firstHitCountBonus
        assaultLilyMemory2.firstHitCountAt = assaultLily.firstHitCountAt
        assaultLilyMemory2.firstHitCountSum = assaultLily.firstHitCountSum
        assaultLilyMemory2.firstHitInputMode = assaultLily.firstHitInputMode
        assaultLilyMemory2.manualNormalGame = assaultLily.manualNormalGame
        assaultLilyMemory2.manualFirstHitCountCz = assaultLily.manualFirstHitCountCz
        assaultLilyMemory2.manualFirstHitCountBonus = assaultLily.manualFirstHitCountBonus
        assaultLilyMemory2.manualFirstHitCountAt = assaultLily.manualFirstHitCountAt
        assaultLilyMemory2.pt500CountRiri = assaultLily.pt500CountRiri
        assaultLilyMemory2.pt500CzCountRiri = assaultLily.pt500CzCountRiri
        assaultLilyMemory2.pt500CountYuyu = assaultLily.pt500CountYuyu
        assaultLilyMemory2.pt500CzCountYuyu = assaultLily.pt500CzCountYuyu
        assaultLilyMemory2.pt500CountBoth = assaultLily.pt500CountBoth
        assaultLilyMemory2.pt500CzCountBoth = assaultLily.pt500CzCountBoth
        assaultLilyMemory2.refrainWhite7Count = assaultLily.refrainWhite7Count
        assaultLilyMemory2.refrainHitCount = assaultLily.refrainHitCount
        assaultLilyMemory2.chanceCount1 = assaultLily.chanceCount1
        assaultLilyMemory2.chanceCount2 = assaultLily.chanceCount2
        assaultLilyMemory2.chanceCountSum = assaultLily.chanceCountSum
        assaultLilyMemory2.bonusScreenCount1 = assaultLily.bonusScreenCount1
        assaultLilyMemory2.bonusScreenCount2 = assaultLily.bonusScreenCount2
        assaultLilyMemory2.bonusScreenCount3 = assaultLily.bonusScreenCount3
        assaultLilyMemory2.bonusScreenCount4 = assaultLily.bonusScreenCount4
        assaultLilyMemory2.bonusScreenCountSum = assaultLily.bonusScreenCountSum
        assaultLilyMemory2.screenCount1 = assaultLily.screenCount1
        assaultLilyMemory2.screenCount2 = assaultLily.screenCount2
        assaultLilyMemory2.screenCount3 = assaultLily.screenCount3
        assaultLilyMemory2.screenCount4 = assaultLily.screenCount4
        assaultLilyMemory2.screenCount5 = assaultLily.screenCount5
        assaultLilyMemory2.screenCount6 = assaultLily.screenCount6
        assaultLilyMemory2.screenCount7 = assaultLily.screenCount7
        assaultLilyMemory2.screenCount8 = assaultLily.screenCount8
        assaultLilyMemory2.screenCount9 = assaultLily.screenCount9
        assaultLilyMemory2.screenCount10 = assaultLily.screenCount10
        assaultLilyMemory2.screenCountSum = assaultLily.screenCountSum
        assaultLilyMemory2.endingCount1 = assaultLily.endingCount1
        assaultLilyMemory2.endingCount2 = assaultLily.endingCount2
        assaultLilyMemory2.endingCount3 = assaultLily.endingCount3
        assaultLilyMemory2.endingCount4 = assaultLily.endingCount4
        assaultLilyMemory2.endingCount5 = assaultLily.endingCount5
        assaultLilyMemory2.endingCount6 = assaultLily.endingCount6
        assaultLilyMemory2.endingCount7 = assaultLily.endingCount7
        assaultLilyMemory2.endingCount8 = assaultLily.endingCount8
        assaultLilyMemory2.endingCount9 = assaultLily.endingCount9
        assaultLilyMemory2.endingCount10 = assaultLily.endingCount10
        assaultLilyMemory2.endingCount11 = assaultLily.endingCount11
        assaultLilyMemory2.endingCountSum = assaultLily.endingCountSum
        assaultLilyMemory2.gameArrayData = assaultLily.gameArrayData
        assaultLilyMemory2.categoryArrayData = assaultLily.categoryArrayData
        assaultLilyMemory2.kindArrayData = assaultLily.kindArrayData
        assaultLilyMemory2.atHitArrayData = assaultLily.atHitArrayData
    }
    func saveMemory3() {
        assaultLilyMemory3.eyecatchCount1 = assaultLily.eyecatchCount1
        assaultLilyMemory3.eyecatchCount2 = assaultLily.eyecatchCount2
        assaultLilyMemory3.eyecatchCount3 = assaultLily.eyecatchCount3
        assaultLilyMemory3.eyecatchCount4 = assaultLily.eyecatchCount4
        assaultLilyMemory3.eyecatchCount5 = assaultLily.eyecatchCount5
        assaultLilyMemory3.eyecatchCount6 = assaultLily.eyecatchCount6
        assaultLilyMemory3.eyecatchCount7 = assaultLily.eyecatchCount7
        assaultLilyMemory3.eyecatchCount8 = assaultLily.eyecatchCount8
        assaultLilyMemory3.eyecatchCount9 = assaultLily.eyecatchCount9
        assaultLilyMemory3.eyecatchCount10 = assaultLily.eyecatchCount10
        assaultLilyMemory3.eyecatchCountSum = assaultLily.eyecatchCountSum
        assaultLilyMemory3.playGameSum = assaultLily.playGameSum
        assaultLilyMemory3.firstHitCountCz = assaultLily.firstHitCountCz
        assaultLilyMemory3.firstHitCountBonus = assaultLily.firstHitCountBonus
        assaultLilyMemory3.firstHitCountAt = assaultLily.firstHitCountAt
        assaultLilyMemory3.firstHitCountSum = assaultLily.firstHitCountSum
        assaultLilyMemory3.firstHitInputMode = assaultLily.firstHitInputMode
        assaultLilyMemory3.manualNormalGame = assaultLily.manualNormalGame
        assaultLilyMemory3.manualFirstHitCountCz = assaultLily.manualFirstHitCountCz
        assaultLilyMemory3.manualFirstHitCountBonus = assaultLily.manualFirstHitCountBonus
        assaultLilyMemory3.manualFirstHitCountAt = assaultLily.manualFirstHitCountAt
        assaultLilyMemory3.pt500CountRiri = assaultLily.pt500CountRiri
        assaultLilyMemory3.pt500CzCountRiri = assaultLily.pt500CzCountRiri
        assaultLilyMemory3.pt500CountYuyu = assaultLily.pt500CountYuyu
        assaultLilyMemory3.pt500CzCountYuyu = assaultLily.pt500CzCountYuyu
        assaultLilyMemory3.pt500CountBoth = assaultLily.pt500CountBoth
        assaultLilyMemory3.pt500CzCountBoth = assaultLily.pt500CzCountBoth
        assaultLilyMemory3.refrainWhite7Count = assaultLily.refrainWhite7Count
        assaultLilyMemory3.refrainHitCount = assaultLily.refrainHitCount
        assaultLilyMemory3.chanceCount1 = assaultLily.chanceCount1
        assaultLilyMemory3.chanceCount2 = assaultLily.chanceCount2
        assaultLilyMemory3.chanceCountSum = assaultLily.chanceCountSum
        assaultLilyMemory3.bonusScreenCount1 = assaultLily.bonusScreenCount1
        assaultLilyMemory3.bonusScreenCount2 = assaultLily.bonusScreenCount2
        assaultLilyMemory3.bonusScreenCount3 = assaultLily.bonusScreenCount3
        assaultLilyMemory3.bonusScreenCount4 = assaultLily.bonusScreenCount4
        assaultLilyMemory3.bonusScreenCountSum = assaultLily.bonusScreenCountSum
        assaultLilyMemory3.screenCount1 = assaultLily.screenCount1
        assaultLilyMemory3.screenCount2 = assaultLily.screenCount2
        assaultLilyMemory3.screenCount3 = assaultLily.screenCount3
        assaultLilyMemory3.screenCount4 = assaultLily.screenCount4
        assaultLilyMemory3.screenCount5 = assaultLily.screenCount5
        assaultLilyMemory3.screenCount6 = assaultLily.screenCount6
        assaultLilyMemory3.screenCount7 = assaultLily.screenCount7
        assaultLilyMemory3.screenCount8 = assaultLily.screenCount8
        assaultLilyMemory3.screenCount9 = assaultLily.screenCount9
        assaultLilyMemory3.screenCount10 = assaultLily.screenCount10
        assaultLilyMemory3.screenCountSum = assaultLily.screenCountSum
        assaultLilyMemory3.endingCount1 = assaultLily.endingCount1
        assaultLilyMemory3.endingCount2 = assaultLily.endingCount2
        assaultLilyMemory3.endingCount3 = assaultLily.endingCount3
        assaultLilyMemory3.endingCount4 = assaultLily.endingCount4
        assaultLilyMemory3.endingCount5 = assaultLily.endingCount5
        assaultLilyMemory3.endingCount6 = assaultLily.endingCount6
        assaultLilyMemory3.endingCount7 = assaultLily.endingCount7
        assaultLilyMemory3.endingCount8 = assaultLily.endingCount8
        assaultLilyMemory3.endingCount9 = assaultLily.endingCount9
        assaultLilyMemory3.endingCount10 = assaultLily.endingCount10
        assaultLilyMemory3.endingCount11 = assaultLily.endingCount11
        assaultLilyMemory3.endingCountSum = assaultLily.endingCountSum
        assaultLilyMemory3.gameArrayData = assaultLily.gameArrayData
        assaultLilyMemory3.categoryArrayData = assaultLily.categoryArrayData
        assaultLilyMemory3.kindArrayData = assaultLily.kindArrayData
        assaultLilyMemory3.atHitArrayData = assaultLily.atHitArrayData
    }
}


// ///////////////////////
// メモリーロード画面
// ///////////////////////
struct assaultLilySubViewLoadMemory: View {
    @ObservedObject var assaultLily: AssaultLily
    @ObservedObject var assaultLilyMemory1: AssaultLilyMemory1
    @ObservedObject var assaultLilyMemory2: AssaultLilyMemory2
    @ObservedObject var assaultLilyMemory3: AssaultLilyMemory3
    @State var isShowSaveAlert: Bool = false

    var body: some View {
        unitViewLoadMemory(
            machineName: assaultLily.machineName,
            selectedMemory: $assaultLily.selectedMemory,
            memoMemory1: assaultLilyMemory1.memo,
            dateDoubleMemory1: assaultLilyMemory1.dateDouble,
            actionMemory1: loadMemory1,
            memoMemory2: assaultLilyMemory2.memo,
            dateDoubleMemory2: assaultLilyMemory2.dateDouble,
            actionMemory2: loadMemory2,
            memoMemory3: assaultLilyMemory3.memo,
            dateDoubleMemory3: assaultLilyMemory3.dateDouble,
            actionMemory3: loadMemory3,
            isShowLoadAlert: $isShowSaveAlert
        )
    }
    func loadMemory1() {
        assaultLily.eyecatchCount1 = assaultLilyMemory1.eyecatchCount1
        assaultLily.eyecatchCount2 = assaultLilyMemory1.eyecatchCount2
        assaultLily.eyecatchCount3 = assaultLilyMemory1.eyecatchCount3
        assaultLily.eyecatchCount4 = assaultLilyMemory1.eyecatchCount4
        assaultLily.eyecatchCount5 = assaultLilyMemory1.eyecatchCount5
        assaultLily.eyecatchCount6 = assaultLilyMemory1.eyecatchCount6
        assaultLily.eyecatchCount7 = assaultLilyMemory1.eyecatchCount7
        assaultLily.eyecatchCount8 = assaultLilyMemory1.eyecatchCount8
        assaultLily.eyecatchCount9 = assaultLilyMemory1.eyecatchCount9
        assaultLily.eyecatchCount10 = assaultLilyMemory1.eyecatchCount10
        assaultLily.eyecatchCountSum = assaultLilyMemory1.eyecatchCountSum
        assaultLily.playGameSum = assaultLilyMemory1.playGameSum
        assaultLily.firstHitCountCz = assaultLilyMemory1.firstHitCountCz
        assaultLily.firstHitCountBonus = assaultLilyMemory1.firstHitCountBonus
        assaultLily.firstHitCountAt = assaultLilyMemory1.firstHitCountAt
        assaultLily.firstHitCountSum = assaultLilyMemory1.firstHitCountSum
        assaultLily.firstHitInputMode = assaultLilyMemory1.firstHitInputMode
        assaultLily.manualNormalGame = assaultLilyMemory1.manualNormalGame
        assaultLily.manualFirstHitCountCz = assaultLilyMemory1.manualFirstHitCountCz
        assaultLily.manualFirstHitCountBonus = assaultLilyMemory1.manualFirstHitCountBonus
        assaultLily.manualFirstHitCountAt = assaultLilyMemory1.manualFirstHitCountAt
        assaultLily.pt500CountRiri = assaultLilyMemory1.pt500CountRiri
        assaultLily.pt500CzCountRiri = assaultLilyMemory1.pt500CzCountRiri
        assaultLily.pt500CountYuyu = assaultLilyMemory1.pt500CountYuyu
        assaultLily.pt500CzCountYuyu = assaultLilyMemory1.pt500CzCountYuyu
        assaultLily.pt500CountBoth = assaultLilyMemory1.pt500CountBoth
        assaultLily.pt500CzCountBoth = assaultLilyMemory1.pt500CzCountBoth
        assaultLily.refrainWhite7Count = assaultLilyMemory1.refrainWhite7Count
        assaultLily.refrainHitCount = assaultLilyMemory1.refrainHitCount
        assaultLily.chanceCount1 = assaultLilyMemory1.chanceCount1
        assaultLily.chanceCount2 = assaultLilyMemory1.chanceCount2
        assaultLily.chanceCountSum = assaultLilyMemory1.chanceCountSum
        assaultLily.bonusScreenCount1 = assaultLilyMemory1.bonusScreenCount1
        assaultLily.bonusScreenCount2 = assaultLilyMemory1.bonusScreenCount2
        assaultLily.bonusScreenCount3 = assaultLilyMemory1.bonusScreenCount3
        assaultLily.bonusScreenCount4 = assaultLilyMemory1.bonusScreenCount4
        assaultLily.bonusScreenCountSum = assaultLilyMemory1.bonusScreenCountSum
        assaultLily.screenCount1 = assaultLilyMemory1.screenCount1
        assaultLily.screenCount2 = assaultLilyMemory1.screenCount2
        assaultLily.screenCount3 = assaultLilyMemory1.screenCount3
        assaultLily.screenCount4 = assaultLilyMemory1.screenCount4
        assaultLily.screenCount5 = assaultLilyMemory1.screenCount5
        assaultLily.screenCount6 = assaultLilyMemory1.screenCount6
        assaultLily.screenCount7 = assaultLilyMemory1.screenCount7
        assaultLily.screenCount8 = assaultLilyMemory1.screenCount8
        assaultLily.screenCount9 = assaultLilyMemory1.screenCount9
        assaultLily.screenCount10 = assaultLilyMemory1.screenCount10
        assaultLily.screenCountSum = assaultLilyMemory1.screenCountSum
        assaultLily.endingCount1 = assaultLilyMemory1.endingCount1
        assaultLily.endingCount2 = assaultLilyMemory1.endingCount2
        assaultLily.endingCount3 = assaultLilyMemory1.endingCount3
        assaultLily.endingCount4 = assaultLilyMemory1.endingCount4
        assaultLily.endingCount5 = assaultLilyMemory1.endingCount5
        assaultLily.endingCount6 = assaultLilyMemory1.endingCount6
        assaultLily.endingCount7 = assaultLilyMemory1.endingCount7
        assaultLily.endingCount8 = assaultLilyMemory1.endingCount8
        assaultLily.endingCount9 = assaultLilyMemory1.endingCount9
        assaultLily.endingCount10 = assaultLilyMemory1.endingCount10
        assaultLily.endingCount11 = assaultLilyMemory1.endingCount11
        assaultLily.endingCountSum = assaultLilyMemory1.endingCountSum
        let gameArrayDecoded = decodeIntArray(from: assaultLilyMemory1.gameArrayData)
        saveArray(gameArrayDecoded, forKey: assaultLily.gameArrayKey)
        let categoryArrayDecoded = decodeStringArray(from: assaultLilyMemory1.categoryArrayData)
        saveArray(categoryArrayDecoded, forKey: assaultLily.categoryArrayKey)
        let kindArrayDecoded = decodeStringArray(from: assaultLilyMemory1.kindArrayData)
        saveArray(kindArrayDecoded, forKey: assaultLily.kindArrayKey)
        let atHitArrayDecoded = decodeStringArray(from: assaultLilyMemory1.atHitArrayData)
        saveArray(atHitArrayDecoded, forKey: assaultLily.atHitArrayKey)
    }
    func loadMemory2() {
        assaultLily.eyecatchCount1 = assaultLilyMemory2.eyecatchCount1
        assaultLily.eyecatchCount2 = assaultLilyMemory2.eyecatchCount2
        assaultLily.eyecatchCount3 = assaultLilyMemory2.eyecatchCount3
        assaultLily.eyecatchCount4 = assaultLilyMemory2.eyecatchCount4
        assaultLily.eyecatchCount5 = assaultLilyMemory2.eyecatchCount5
        assaultLily.eyecatchCount6 = assaultLilyMemory2.eyecatchCount6
        assaultLily.eyecatchCount7 = assaultLilyMemory2.eyecatchCount7
        assaultLily.eyecatchCount8 = assaultLilyMemory2.eyecatchCount8
        assaultLily.eyecatchCount9 = assaultLilyMemory2.eyecatchCount9
        assaultLily.eyecatchCount10 = assaultLilyMemory2.eyecatchCount10
        assaultLily.eyecatchCountSum = assaultLilyMemory2.eyecatchCountSum
        assaultLily.playGameSum = assaultLilyMemory2.playGameSum
        assaultLily.firstHitCountCz = assaultLilyMemory2.firstHitCountCz
        assaultLily.firstHitCountBonus = assaultLilyMemory2.firstHitCountBonus
        assaultLily.firstHitCountAt = assaultLilyMemory2.firstHitCountAt
        assaultLily.firstHitCountSum = assaultLilyMemory2.firstHitCountSum
        assaultLily.firstHitInputMode = assaultLilyMemory2.firstHitInputMode
        assaultLily.manualNormalGame = assaultLilyMemory2.manualNormalGame
        assaultLily.manualFirstHitCountCz = assaultLilyMemory2.manualFirstHitCountCz
        assaultLily.manualFirstHitCountBonus = assaultLilyMemory2.manualFirstHitCountBonus
        assaultLily.manualFirstHitCountAt = assaultLilyMemory2.manualFirstHitCountAt
        assaultLily.pt500CountRiri = assaultLilyMemory2.pt500CountRiri
        assaultLily.pt500CzCountRiri = assaultLilyMemory2.pt500CzCountRiri
        assaultLily.pt500CountYuyu = assaultLilyMemory2.pt500CountYuyu
        assaultLily.pt500CzCountYuyu = assaultLilyMemory2.pt500CzCountYuyu
        assaultLily.pt500CountBoth = assaultLilyMemory2.pt500CountBoth
        assaultLily.pt500CzCountBoth = assaultLilyMemory2.pt500CzCountBoth
        assaultLily.refrainWhite7Count = assaultLilyMemory2.refrainWhite7Count
        assaultLily.refrainHitCount = assaultLilyMemory2.refrainHitCount
        assaultLily.chanceCount1 = assaultLilyMemory2.chanceCount1
        assaultLily.chanceCount2 = assaultLilyMemory2.chanceCount2
        assaultLily.chanceCountSum = assaultLilyMemory2.chanceCountSum
        assaultLily.bonusScreenCount1 = assaultLilyMemory2.bonusScreenCount1
        assaultLily.bonusScreenCount2 = assaultLilyMemory2.bonusScreenCount2
        assaultLily.bonusScreenCount3 = assaultLilyMemory2.bonusScreenCount3
        assaultLily.bonusScreenCount4 = assaultLilyMemory2.bonusScreenCount4
        assaultLily.bonusScreenCountSum = assaultLilyMemory2.bonusScreenCountSum
        assaultLily.screenCount1 = assaultLilyMemory2.screenCount1
        assaultLily.screenCount2 = assaultLilyMemory2.screenCount2
        assaultLily.screenCount3 = assaultLilyMemory2.screenCount3
        assaultLily.screenCount4 = assaultLilyMemory2.screenCount4
        assaultLily.screenCount5 = assaultLilyMemory2.screenCount5
        assaultLily.screenCount6 = assaultLilyMemory2.screenCount6
        assaultLily.screenCount7 = assaultLilyMemory2.screenCount7
        assaultLily.screenCount8 = assaultLilyMemory2.screenCount8
        assaultLily.screenCount9 = assaultLilyMemory2.screenCount9
        assaultLily.screenCount10 = assaultLilyMemory2.screenCount10
        assaultLily.screenCountSum = assaultLilyMemory2.screenCountSum
        assaultLily.endingCount1 = assaultLilyMemory2.endingCount1
        assaultLily.endingCount2 = assaultLilyMemory2.endingCount2
        assaultLily.endingCount3 = assaultLilyMemory2.endingCount3
        assaultLily.endingCount4 = assaultLilyMemory2.endingCount4
        assaultLily.endingCount5 = assaultLilyMemory2.endingCount5
        assaultLily.endingCount6 = assaultLilyMemory2.endingCount6
        assaultLily.endingCount7 = assaultLilyMemory2.endingCount7
        assaultLily.endingCount8 = assaultLilyMemory2.endingCount8
        assaultLily.endingCount9 = assaultLilyMemory2.endingCount9
        assaultLily.endingCount10 = assaultLilyMemory2.endingCount10
        assaultLily.endingCount11 = assaultLilyMemory2.endingCount11
        assaultLily.endingCountSum = assaultLilyMemory2.endingCountSum
        let gameArrayDecoded = decodeIntArray(from: assaultLilyMemory2.gameArrayData)
        saveArray(gameArrayDecoded, forKey: assaultLily.gameArrayKey)
        let categoryArrayDecoded = decodeStringArray(from: assaultLilyMemory2.categoryArrayData)
        saveArray(categoryArrayDecoded, forKey: assaultLily.categoryArrayKey)
        let kindArrayDecoded = decodeStringArray(from: assaultLilyMemory2.kindArrayData)
        saveArray(kindArrayDecoded, forKey: assaultLily.kindArrayKey)
        let atHitArrayDecoded = decodeStringArray(from: assaultLilyMemory2.atHitArrayData)
        saveArray(atHitArrayDecoded, forKey: assaultLily.atHitArrayKey)
    }
    func loadMemory3() {
        assaultLily.eyecatchCount1 = assaultLilyMemory3.eyecatchCount1
        assaultLily.eyecatchCount2 = assaultLilyMemory3.eyecatchCount2
        assaultLily.eyecatchCount3 = assaultLilyMemory3.eyecatchCount3
        assaultLily.eyecatchCount4 = assaultLilyMemory3.eyecatchCount4
        assaultLily.eyecatchCount5 = assaultLilyMemory3.eyecatchCount5
        assaultLily.eyecatchCount6 = assaultLilyMemory3.eyecatchCount6
        assaultLily.eyecatchCount7 = assaultLilyMemory3.eyecatchCount7
        assaultLily.eyecatchCount8 = assaultLilyMemory3.eyecatchCount8
        assaultLily.eyecatchCount9 = assaultLilyMemory3.eyecatchCount9
        assaultLily.eyecatchCount10 = assaultLilyMemory3.eyecatchCount10
        assaultLily.eyecatchCountSum = assaultLilyMemory3.eyecatchCountSum
        assaultLily.playGameSum = assaultLilyMemory3.playGameSum
        assaultLily.firstHitCountCz = assaultLilyMemory3.firstHitCountCz
        assaultLily.firstHitCountBonus = assaultLilyMemory3.firstHitCountBonus
        assaultLily.firstHitCountAt = assaultLilyMemory3.firstHitCountAt
        assaultLily.firstHitCountSum = assaultLilyMemory3.firstHitCountSum
        assaultLily.firstHitInputMode = assaultLilyMemory3.firstHitInputMode
        assaultLily.manualNormalGame = assaultLilyMemory3.manualNormalGame
        assaultLily.manualFirstHitCountCz = assaultLilyMemory3.manualFirstHitCountCz
        assaultLily.manualFirstHitCountBonus = assaultLilyMemory3.manualFirstHitCountBonus
        assaultLily.manualFirstHitCountAt = assaultLilyMemory3.manualFirstHitCountAt
        assaultLily.pt500CountRiri = assaultLilyMemory3.pt500CountRiri
        assaultLily.pt500CzCountRiri = assaultLilyMemory3.pt500CzCountRiri
        assaultLily.pt500CountYuyu = assaultLilyMemory3.pt500CountYuyu
        assaultLily.pt500CzCountYuyu = assaultLilyMemory3.pt500CzCountYuyu
        assaultLily.pt500CountBoth = assaultLilyMemory3.pt500CountBoth
        assaultLily.pt500CzCountBoth = assaultLilyMemory3.pt500CzCountBoth
        assaultLily.refrainWhite7Count = assaultLilyMemory3.refrainWhite7Count
        assaultLily.refrainHitCount = assaultLilyMemory3.refrainHitCount
        assaultLily.chanceCount1 = assaultLilyMemory3.chanceCount1
        assaultLily.chanceCount2 = assaultLilyMemory3.chanceCount2
        assaultLily.chanceCountSum = assaultLilyMemory3.chanceCountSum
        assaultLily.bonusScreenCount1 = assaultLilyMemory3.bonusScreenCount1
        assaultLily.bonusScreenCount2 = assaultLilyMemory3.bonusScreenCount2
        assaultLily.bonusScreenCount3 = assaultLilyMemory3.bonusScreenCount3
        assaultLily.bonusScreenCount4 = assaultLilyMemory3.bonusScreenCount4
        assaultLily.bonusScreenCountSum = assaultLilyMemory3.bonusScreenCountSum
        assaultLily.screenCount1 = assaultLilyMemory3.screenCount1
        assaultLily.screenCount2 = assaultLilyMemory3.screenCount2
        assaultLily.screenCount3 = assaultLilyMemory3.screenCount3
        assaultLily.screenCount4 = assaultLilyMemory3.screenCount4
        assaultLily.screenCount5 = assaultLilyMemory3.screenCount5
        assaultLily.screenCount6 = assaultLilyMemory3.screenCount6
        assaultLily.screenCount7 = assaultLilyMemory3.screenCount7
        assaultLily.screenCount8 = assaultLilyMemory3.screenCount8
        assaultLily.screenCount9 = assaultLilyMemory3.screenCount9
        assaultLily.screenCount10 = assaultLilyMemory3.screenCount10
        assaultLily.screenCountSum = assaultLilyMemory3.screenCountSum
        assaultLily.endingCount1 = assaultLilyMemory3.endingCount1
        assaultLily.endingCount2 = assaultLilyMemory3.endingCount2
        assaultLily.endingCount3 = assaultLilyMemory3.endingCount3
        assaultLily.endingCount4 = assaultLilyMemory3.endingCount4
        assaultLily.endingCount5 = assaultLilyMemory3.endingCount5
        assaultLily.endingCount6 = assaultLilyMemory3.endingCount6
        assaultLily.endingCount7 = assaultLilyMemory3.endingCount7
        assaultLily.endingCount8 = assaultLilyMemory3.endingCount8
        assaultLily.endingCount9 = assaultLilyMemory3.endingCount9
        assaultLily.endingCount10 = assaultLilyMemory3.endingCount10
        assaultLily.endingCount11 = assaultLilyMemory3.endingCount11
        assaultLily.endingCountSum = assaultLilyMemory3.endingCountSum
        let gameArrayDecoded = decodeIntArray(from: assaultLilyMemory3.gameArrayData)
        saveArray(gameArrayDecoded, forKey: assaultLily.gameArrayKey)
        let categoryArrayDecoded = decodeStringArray(from: assaultLilyMemory3.categoryArrayData)
        saveArray(categoryArrayDecoded, forKey: assaultLily.categoryArrayKey)
        let kindArrayDecoded = decodeStringArray(from: assaultLilyMemory3.kindArrayData)
        saveArray(kindArrayDecoded, forKey: assaultLily.kindArrayKey)
        let atHitArrayDecoded = decodeStringArray(from: assaultLilyMemory3.atHitArrayData)
        saveArray(atHitArrayDecoded, forKey: assaultLily.atHitArrayKey)
    }
}

#Preview {
    assaultLilyViewTop()
        .environmentObject(commonVar())
        .environmentObject(Bayes())
        .environmentObject(InterstitialViewModel())
}
