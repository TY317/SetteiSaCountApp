//
//  basilisk4ViewTop.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import SwiftUI

struct basilisk4ViewTop: View {
    @EnvironmentObject var common: commonVar
    @EnvironmentObject var bayes: Bayes
    @EnvironmentObject var viewModel: InterstitialViewModel
    @StateObject var basilisk4 = Basilisk4()
    @State var isShowAlert: Bool = false
    @StateObject var basilisk4Memory1 = Basilisk4Memory1()
    @StateObject var basilisk4Memory2 = Basilisk4Memory2()
    @StateObject var basilisk4Memory3 = Basilisk4Memory3()
    var body: some View {
        NavigationStack {
            List {
                Section {
                    // 注意事項
                    Text("ユニメモの利用を前提としています\n遊技前にユニメモを開始してください")
                        .foregroundStyle(Color.secondary)
                        .font(.footnote)
                } header: {
                    unitLabelMachineTopTitle(
                        machineName: basilisk4.machineName,
                    )
                }

                Section {
                    // 通常時
                    NavigationLink(destination: basilisk4ViewNormal(
                        basilisk4: basilisk4,
                    )) {
                        unitLabelMenu(
                            imageSystemName: "bell.fill",
                            textBody: "通常時",
                            badgeStatus: common.basilisk4MenuNormalBadge,
                        )
                    }

                    // 初当り
                    NavigationLink(destination: basilisk4ViewFirstHit(
                        basilisk4: basilisk4,
                    )) {
                        unitLabelMenu(
                            imageSystemName: "party.popper.fill",
                            textBody: "初当り",
                            badgeStatus: common.basilisk4MenuFirstHitBadge,
                        )
                    }

                    // BT終了画面
                    NavigationLink(destination: basilisk4ViewScreen(
                        basilisk4: basilisk4,
                    )) {
                        unitLabelMenu(
                            imageSystemName: "photo.on.rectangle.angled.fill",
                            textBody: "BT終了画面",
                            badgeStatus: common.basilisk4MenuScreenBadge,
                        )
                    }

                    // トロフィー
                    NavigationLink(destination: commonViewUniversalPlate()) {
                        unitLabelMenu(
                            imageSystemName: "trophy.fill",
                            textBody: "ユニバプレート"
                        )
                    }
//                } header: {
//                    unitLabelMachineTopTitle(
//                        machineName: basilisk4.machineName,
//                        titleFont: .title,
//                    )
                }

                // 設定推測グラフ
                NavigationLink(destination: basilisk4View95Ci(
                    basilisk4: basilisk4,
                    selection: 1,
                )) {
                    unitLabelMenu(
                        imageSystemName: "chart.bar.xaxis",
                        textBody: "設定推測グラフ"
                    )
                }

                // 設定期待値計算
                NavigationLink(destination: basilisk4ViewBayes(
                    basilisk4: basilisk4,
                )) {
                    unitLabelMenu(
                        imageSystemName: "gauge.open.with.lines.needle.33percent",
                        textBody: "設定期待値",
                        badgeStatus: common.basilisk4MenuBayesBadge
                    )
                }

                // 解析サイトへのリンク
                unitLinkSectionDMM(urlString: "https://p-town.dmm.com/machines/5100")

                // コピーライト
                unitSectionCopyright {
                    Text("©山田風太郎・せがわまさき・講談社／GONZO")
                    Text("℗KING RECORD CO.,LTD.")
                    Text("©UNIVERSAL ENTERTAINMENT")
                }
            }
        }
        // //// バッジのリセット
        .resetMachineBadgeOnAppear(machines: $common.machines, targetId: "5100")
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: basilisk4.machineName,
                screenClass: screenClass
            )
        }
        .navigationTitle("メニュー")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .automatic) {
                // データ読み出し
                unitButtonLoadMemory(loadView: AnyView(basilisk4SubViewLoadMemory(
                    basilisk4: basilisk4,
                    basilisk4Memory1: basilisk4Memory1,
                    basilisk4Memory2: basilisk4Memory2,
                    basilisk4Memory3: basilisk4Memory3
                )))
            }
            ToolbarItem(placement: .automatic) {
                // データ保存
                unitButtonSaveMemory(saveView: AnyView(basilisk4SubViewSaveMemory(
                    basilisk4: basilisk4,
                    basilisk4Memory1: basilisk4Memory1,
                    basilisk4Memory2: basilisk4Memory2,
                    basilisk4Memory3: basilisk4Memory3
                )))
            }
            ToolbarItem(placement: .automatic) {
                // データリセット
                unitButtonReset(
                    isShowAlert: $isShowAlert,
                    action: basilisk4.resetAll,
                    message: "この機種のデータを全てリセットします"
                )
            }
        }
    }
}


// ///////////////////////
// メモリーセーブ画面
// ///////////////////////
struct basilisk4SubViewSaveMemory: View {
    @ObservedObject var basilisk4: Basilisk4
    @ObservedObject var basilisk4Memory1: Basilisk4Memory1
    @ObservedObject var basilisk4Memory2: Basilisk4Memory2
    @ObservedObject var basilisk4Memory3: Basilisk4Memory3
    @State var isShowSaveAlert: Bool = false

    var body: some View {
        unitViewSaveMemory(
            machineName: basilisk4.machineName,
            selectedMemory: $basilisk4.selectedMemory,
            memoMemory1: $basilisk4Memory1.memo,
            dateDoubleMemory1: $basilisk4Memory1.dateDouble,
            actionMemory1: saveMemory1,
            memoMemory2: $basilisk4Memory2.memo,
            dateDoubleMemory2: $basilisk4Memory2.dateDouble,
            actionMemory2: saveMemory2,
            memoMemory3: $basilisk4Memory3.memo,
            dateDoubleMemory3: $basilisk4Memory3.dateDouble,
            actionMemory3: saveMemory3,
            isShowSaveAlert: $isShowSaveAlert
        )
    }
    func saveMemory1() {
        basilisk4Memory1.kyoCherryCountNormal = basilisk4.kyoCherryCountNormal
        basilisk4Memory1.kyoCherryBtCountNormal = basilisk4.kyoCherryBtCountNormal
        basilisk4Memory1.kyoCherryCountHigh = basilisk4.kyoCherryCountHigh
        basilisk4Memory1.kyoCherryBtCountHigh = basilisk4.kyoCherryBtCountHigh
        basilisk4Memory1.makimonoCount = basilisk4.makimonoCount
        basilisk4Memory1.makimonoCzCount = basilisk4.makimonoCzCount
        basilisk4Memory1.kyoBellCountNormal = basilisk4.kyoBellCountNormal
        basilisk4Memory1.kyoBellCzCountNormal = basilisk4.kyoBellCzCountNormal
        basilisk4Memory1.kyoBellBtCountNormal = basilisk4.kyoBellBtCountNormal
        basilisk4Memory1.kyoBellCountHighA = basilisk4.kyoBellCountHighA
        basilisk4Memory1.kyoBellCzCountHighA = basilisk4.kyoBellCzCountHighA
        basilisk4Memory1.kyoBellBtCountHighA = basilisk4.kyoBellBtCountHighA
        basilisk4Memory1.kyoBellCountHighB = basilisk4.kyoBellCountHighB
        basilisk4Memory1.kyoBellCzCountHighB = basilisk4.kyoBellCzCountHighB
        basilisk4Memory1.kyoBellBtCountHighB = basilisk4.kyoBellBtCountHighB
        basilisk4Memory1.playGameSum = basilisk4.playGameSum
        basilisk4Memory1.firstHitCountCz = basilisk4.firstHitCountCz
        basilisk4Memory1.firstHitCountBt = basilisk4.firstHitCountBt
        basilisk4Memory1.manualNormalGame = basilisk4.manualNormalGame
        basilisk4Memory1.manualFirstHitCountCz = basilisk4.manualFirstHitCountCz
        basilisk4Memory1.manualFirstHitCountBt = basilisk4.manualFirstHitCountBt
        basilisk4Memory1.firstHitInputMode = basilisk4.firstHitInputMode
        basilisk4Memory1.gameArrayData = basilisk4.gameArrayData
        basilisk4Memory1.categoryArrayData = basilisk4.categoryArrayData
        basilisk4Memory1.kindArrayData = basilisk4.kindArrayData
        basilisk4Memory1.screenCount1 = basilisk4.screenCount1
        basilisk4Memory1.screenCount2 = basilisk4.screenCount2
        basilisk4Memory1.screenCount3 = basilisk4.screenCount3
        basilisk4Memory1.screenCount4 = basilisk4.screenCount4
        basilisk4Memory1.screenCount5 = basilisk4.screenCount5
        basilisk4Memory1.screenCountSum = basilisk4.screenCountSum
    }
    func saveMemory2() {
        basilisk4Memory2.kyoCherryCountNormal = basilisk4.kyoCherryCountNormal
        basilisk4Memory2.kyoCherryBtCountNormal = basilisk4.kyoCherryBtCountNormal
        basilisk4Memory2.kyoCherryCountHigh = basilisk4.kyoCherryCountHigh
        basilisk4Memory2.kyoCherryBtCountHigh = basilisk4.kyoCherryBtCountHigh
        basilisk4Memory2.makimonoCount = basilisk4.makimonoCount
        basilisk4Memory2.makimonoCzCount = basilisk4.makimonoCzCount
        basilisk4Memory2.kyoBellCountNormal = basilisk4.kyoBellCountNormal
        basilisk4Memory2.kyoBellCzCountNormal = basilisk4.kyoBellCzCountNormal
        basilisk4Memory2.kyoBellBtCountNormal = basilisk4.kyoBellBtCountNormal
        basilisk4Memory2.kyoBellCountHighA = basilisk4.kyoBellCountHighA
        basilisk4Memory2.kyoBellCzCountHighA = basilisk4.kyoBellCzCountHighA
        basilisk4Memory2.kyoBellBtCountHighA = basilisk4.kyoBellBtCountHighA
        basilisk4Memory2.kyoBellCountHighB = basilisk4.kyoBellCountHighB
        basilisk4Memory2.kyoBellCzCountHighB = basilisk4.kyoBellCzCountHighB
        basilisk4Memory2.kyoBellBtCountHighB = basilisk4.kyoBellBtCountHighB
        basilisk4Memory2.playGameSum = basilisk4.playGameSum
        basilisk4Memory2.firstHitCountCz = basilisk4.firstHitCountCz
        basilisk4Memory2.firstHitCountBt = basilisk4.firstHitCountBt
        basilisk4Memory2.manualNormalGame = basilisk4.manualNormalGame
        basilisk4Memory2.manualFirstHitCountCz = basilisk4.manualFirstHitCountCz
        basilisk4Memory2.manualFirstHitCountBt = basilisk4.manualFirstHitCountBt
        basilisk4Memory2.firstHitInputMode = basilisk4.firstHitInputMode
        basilisk4Memory2.gameArrayData = basilisk4.gameArrayData
        basilisk4Memory2.categoryArrayData = basilisk4.categoryArrayData
        basilisk4Memory2.kindArrayData = basilisk4.kindArrayData
        basilisk4Memory2.screenCount1 = basilisk4.screenCount1
        basilisk4Memory2.screenCount2 = basilisk4.screenCount2
        basilisk4Memory2.screenCount3 = basilisk4.screenCount3
        basilisk4Memory2.screenCount4 = basilisk4.screenCount4
        basilisk4Memory2.screenCount5 = basilisk4.screenCount5
        basilisk4Memory2.screenCountSum = basilisk4.screenCountSum
    }
    func saveMemory3() {
        basilisk4Memory3.kyoCherryCountNormal = basilisk4.kyoCherryCountNormal
        basilisk4Memory3.kyoCherryBtCountNormal = basilisk4.kyoCherryBtCountNormal
        basilisk4Memory3.kyoCherryCountHigh = basilisk4.kyoCherryCountHigh
        basilisk4Memory3.kyoCherryBtCountHigh = basilisk4.kyoCherryBtCountHigh
        basilisk4Memory3.makimonoCount = basilisk4.makimonoCount
        basilisk4Memory3.makimonoCzCount = basilisk4.makimonoCzCount
        basilisk4Memory3.kyoBellCountNormal = basilisk4.kyoBellCountNormal
        basilisk4Memory3.kyoBellCzCountNormal = basilisk4.kyoBellCzCountNormal
        basilisk4Memory3.kyoBellBtCountNormal = basilisk4.kyoBellBtCountNormal
        basilisk4Memory3.kyoBellCountHighA = basilisk4.kyoBellCountHighA
        basilisk4Memory3.kyoBellCzCountHighA = basilisk4.kyoBellCzCountHighA
        basilisk4Memory3.kyoBellBtCountHighA = basilisk4.kyoBellBtCountHighA
        basilisk4Memory3.kyoBellCountHighB = basilisk4.kyoBellCountHighB
        basilisk4Memory3.kyoBellCzCountHighB = basilisk4.kyoBellCzCountHighB
        basilisk4Memory3.kyoBellBtCountHighB = basilisk4.kyoBellBtCountHighB
        basilisk4Memory3.playGameSum = basilisk4.playGameSum
        basilisk4Memory3.firstHitCountCz = basilisk4.firstHitCountCz
        basilisk4Memory3.firstHitCountBt = basilisk4.firstHitCountBt
        basilisk4Memory3.manualNormalGame = basilisk4.manualNormalGame
        basilisk4Memory3.manualFirstHitCountCz = basilisk4.manualFirstHitCountCz
        basilisk4Memory3.manualFirstHitCountBt = basilisk4.manualFirstHitCountBt
        basilisk4Memory3.firstHitInputMode = basilisk4.firstHitInputMode
        basilisk4Memory3.gameArrayData = basilisk4.gameArrayData
        basilisk4Memory3.categoryArrayData = basilisk4.categoryArrayData
        basilisk4Memory3.kindArrayData = basilisk4.kindArrayData
        basilisk4Memory3.screenCount1 = basilisk4.screenCount1
        basilisk4Memory3.screenCount2 = basilisk4.screenCount2
        basilisk4Memory3.screenCount3 = basilisk4.screenCount3
        basilisk4Memory3.screenCount4 = basilisk4.screenCount4
        basilisk4Memory3.screenCount5 = basilisk4.screenCount5
        basilisk4Memory3.screenCountSum = basilisk4.screenCountSum
    }
}


// ///////////////////////
// メモリーロード画面
// ///////////////////////
struct basilisk4SubViewLoadMemory: View {
    @ObservedObject var basilisk4: Basilisk4
    @ObservedObject var basilisk4Memory1: Basilisk4Memory1
    @ObservedObject var basilisk4Memory2: Basilisk4Memory2
    @ObservedObject var basilisk4Memory3: Basilisk4Memory3
    @State var isShowSaveAlert: Bool = false

    var body: some View {
        unitViewLoadMemory(
            machineName: basilisk4.machineName,
            selectedMemory: $basilisk4.selectedMemory,
            memoMemory1: basilisk4Memory1.memo,
            dateDoubleMemory1: basilisk4Memory1.dateDouble,
            actionMemory1: loadMemory1,
            memoMemory2: basilisk4Memory2.memo,
            dateDoubleMemory2: basilisk4Memory2.dateDouble,
            actionMemory2: loadMemory2,
            memoMemory3: basilisk4Memory3.memo,
            dateDoubleMemory3: basilisk4Memory3.dateDouble,
            actionMemory3: loadMemory3,
            isShowLoadAlert: $isShowSaveAlert
        )
    }
    func loadMemory1() {
        basilisk4.kyoCherryCountNormal = basilisk4Memory1.kyoCherryCountNormal
        basilisk4.kyoCherryBtCountNormal = basilisk4Memory1.kyoCherryBtCountNormal
        basilisk4.kyoCherryCountHigh = basilisk4Memory1.kyoCherryCountHigh
        basilisk4.kyoCherryBtCountHigh = basilisk4Memory1.kyoCherryBtCountHigh
        basilisk4.makimonoCount = basilisk4Memory1.makimonoCount
        basilisk4.makimonoCzCount = basilisk4Memory1.makimonoCzCount
        basilisk4.kyoBellCountNormal = basilisk4Memory1.kyoBellCountNormal
        basilisk4.kyoBellCzCountNormal = basilisk4Memory1.kyoBellCzCountNormal
        basilisk4.kyoBellBtCountNormal = basilisk4Memory1.kyoBellBtCountNormal
        basilisk4.kyoBellCountHighA = basilisk4Memory1.kyoBellCountHighA
        basilisk4.kyoBellCzCountHighA = basilisk4Memory1.kyoBellCzCountHighA
        basilisk4.kyoBellBtCountHighA = basilisk4Memory1.kyoBellBtCountHighA
        basilisk4.kyoBellCountHighB = basilisk4Memory1.kyoBellCountHighB
        basilisk4.kyoBellCzCountHighB = basilisk4Memory1.kyoBellCzCountHighB
        basilisk4.kyoBellBtCountHighB = basilisk4Memory1.kyoBellBtCountHighB
        basilisk4.playGameSum = basilisk4Memory1.playGameSum
        basilisk4.firstHitCountCz = basilisk4Memory1.firstHitCountCz
        basilisk4.firstHitCountBt = basilisk4Memory1.firstHitCountBt
        basilisk4.manualNormalGame = basilisk4Memory1.manualNormalGame
        basilisk4.manualFirstHitCountCz = basilisk4Memory1.manualFirstHitCountCz
        basilisk4.manualFirstHitCountBt = basilisk4Memory1.manualFirstHitCountBt
        basilisk4.firstHitInputMode = basilisk4Memory1.firstHitInputMode
        basilisk4.screenCount1 = basilisk4Memory1.screenCount1
        basilisk4.screenCount2 = basilisk4Memory1.screenCount2
        basilisk4.screenCount3 = basilisk4Memory1.screenCount3
        basilisk4.screenCount4 = basilisk4Memory1.screenCount4
        basilisk4.screenCount5 = basilisk4Memory1.screenCount5
        basilisk4.screenCountSum = basilisk4Memory1.screenCountSum
        let gameArrayDecoded = decodeIntArray(from: basilisk4Memory1.gameArrayData)
        saveArray(gameArrayDecoded, forKey: basilisk4.gameArrayKey)
        let categoryArrayDecoded = decodeStringArray(from: basilisk4Memory1.categoryArrayData)
        saveArray(categoryArrayDecoded, forKey: basilisk4.categoryArrayKey)
        let kindArrayDecoded = decodeStringArray(from: basilisk4Memory1.kindArrayData)
        saveArray(kindArrayDecoded, forKey: basilisk4.kindArrayKey)
    }
    func loadMemory2() {
        basilisk4.kyoCherryCountNormal = basilisk4Memory2.kyoCherryCountNormal
        basilisk4.kyoCherryBtCountNormal = basilisk4Memory2.kyoCherryBtCountNormal
        basilisk4.kyoCherryCountHigh = basilisk4Memory2.kyoCherryCountHigh
        basilisk4.kyoCherryBtCountHigh = basilisk4Memory2.kyoCherryBtCountHigh
        basilisk4.makimonoCount = basilisk4Memory2.makimonoCount
        basilisk4.makimonoCzCount = basilisk4Memory2.makimonoCzCount
        basilisk4.kyoBellCountNormal = basilisk4Memory2.kyoBellCountNormal
        basilisk4.kyoBellCzCountNormal = basilisk4Memory2.kyoBellCzCountNormal
        basilisk4.kyoBellBtCountNormal = basilisk4Memory2.kyoBellBtCountNormal
        basilisk4.kyoBellCountHighA = basilisk4Memory2.kyoBellCountHighA
        basilisk4.kyoBellCzCountHighA = basilisk4Memory2.kyoBellCzCountHighA
        basilisk4.kyoBellBtCountHighA = basilisk4Memory2.kyoBellBtCountHighA
        basilisk4.kyoBellCountHighB = basilisk4Memory2.kyoBellCountHighB
        basilisk4.kyoBellCzCountHighB = basilisk4Memory2.kyoBellCzCountHighB
        basilisk4.kyoBellBtCountHighB = basilisk4Memory2.kyoBellBtCountHighB
        basilisk4.playGameSum = basilisk4Memory2.playGameSum
        basilisk4.firstHitCountCz = basilisk4Memory2.firstHitCountCz
        basilisk4.firstHitCountBt = basilisk4Memory2.firstHitCountBt
        basilisk4.manualNormalGame = basilisk4Memory2.manualNormalGame
        basilisk4.manualFirstHitCountCz = basilisk4Memory2.manualFirstHitCountCz
        basilisk4.manualFirstHitCountBt = basilisk4Memory2.manualFirstHitCountBt
        basilisk4.firstHitInputMode = basilisk4Memory2.firstHitInputMode
        basilisk4.screenCount1 = basilisk4Memory2.screenCount1
        basilisk4.screenCount2 = basilisk4Memory2.screenCount2
        basilisk4.screenCount3 = basilisk4Memory2.screenCount3
        basilisk4.screenCount4 = basilisk4Memory2.screenCount4
        basilisk4.screenCount5 = basilisk4Memory2.screenCount5
        basilisk4.screenCountSum = basilisk4Memory2.screenCountSum
        let gameArrayDecoded = decodeIntArray(from: basilisk4Memory2.gameArrayData)
        saveArray(gameArrayDecoded, forKey: basilisk4.gameArrayKey)
        let categoryArrayDecoded = decodeStringArray(from: basilisk4Memory2.categoryArrayData)
        saveArray(categoryArrayDecoded, forKey: basilisk4.categoryArrayKey)
        let kindArrayDecoded = decodeStringArray(from: basilisk4Memory2.kindArrayData)
        saveArray(kindArrayDecoded, forKey: basilisk4.kindArrayKey)
    }
    func loadMemory3() {
        basilisk4.kyoCherryCountNormal = basilisk4Memory3.kyoCherryCountNormal
        basilisk4.kyoCherryBtCountNormal = basilisk4Memory3.kyoCherryBtCountNormal
        basilisk4.kyoCherryCountHigh = basilisk4Memory3.kyoCherryCountHigh
        basilisk4.kyoCherryBtCountHigh = basilisk4Memory3.kyoCherryBtCountHigh
        basilisk4.makimonoCount = basilisk4Memory3.makimonoCount
        basilisk4.makimonoCzCount = basilisk4Memory3.makimonoCzCount
        basilisk4.kyoBellCountNormal = basilisk4Memory3.kyoBellCountNormal
        basilisk4.kyoBellCzCountNormal = basilisk4Memory3.kyoBellCzCountNormal
        basilisk4.kyoBellBtCountNormal = basilisk4Memory3.kyoBellBtCountNormal
        basilisk4.kyoBellCountHighA = basilisk4Memory3.kyoBellCountHighA
        basilisk4.kyoBellCzCountHighA = basilisk4Memory3.kyoBellCzCountHighA
        basilisk4.kyoBellBtCountHighA = basilisk4Memory3.kyoBellBtCountHighA
        basilisk4.kyoBellCountHighB = basilisk4Memory3.kyoBellCountHighB
        basilisk4.kyoBellCzCountHighB = basilisk4Memory3.kyoBellCzCountHighB
        basilisk4.kyoBellBtCountHighB = basilisk4Memory3.kyoBellBtCountHighB
        basilisk4.playGameSum = basilisk4Memory3.playGameSum
        basilisk4.firstHitCountCz = basilisk4Memory3.firstHitCountCz
        basilisk4.firstHitCountBt = basilisk4Memory3.firstHitCountBt
        basilisk4.manualNormalGame = basilisk4Memory3.manualNormalGame
        basilisk4.manualFirstHitCountCz = basilisk4Memory3.manualFirstHitCountCz
        basilisk4.manualFirstHitCountBt = basilisk4Memory3.manualFirstHitCountBt
        basilisk4.firstHitInputMode = basilisk4Memory3.firstHitInputMode
        basilisk4.screenCount1 = basilisk4Memory3.screenCount1
        basilisk4.screenCount2 = basilisk4Memory3.screenCount2
        basilisk4.screenCount3 = basilisk4Memory3.screenCount3
        basilisk4.screenCount4 = basilisk4Memory3.screenCount4
        basilisk4.screenCount5 = basilisk4Memory3.screenCount5
        basilisk4.screenCountSum = basilisk4Memory3.screenCountSum
        let gameArrayDecoded = decodeIntArray(from: basilisk4Memory3.gameArrayData)
        saveArray(gameArrayDecoded, forKey: basilisk4.gameArrayKey)
        let categoryArrayDecoded = decodeStringArray(from: basilisk4Memory3.categoryArrayData)
        saveArray(categoryArrayDecoded, forKey: basilisk4.categoryArrayKey)
        let kindArrayDecoded = decodeStringArray(from: basilisk4Memory3.kindArrayData)
        saveArray(kindArrayDecoded, forKey: basilisk4.kindArrayKey)
    }
}

#Preview {
    basilisk4ViewTop()
        .environmentObject(commonVar())
        .environmentObject(Bayes())
        .environmentObject(InterstitialViewModel())
}
