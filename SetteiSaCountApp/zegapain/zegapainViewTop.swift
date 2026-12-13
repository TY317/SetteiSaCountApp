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
                    selection: 1,
                )) {
                    unitLabelMenu(
                        imageSystemName: "chart.bar.xaxis",
                        textBody: "設定推測グラフ"
                    )
                }

                // 設定期待値計算
//                NavigationLink(destination: zegapainViewBayes(
//                    zegapain: zegapain,
//                )) {
//                    unitLabelMenu(
//                        imageSystemName: "gauge.open.with.lines.needle.33percent",
//                        textBody: "設定期待値",
//                        badgeStatus: common.zegapainMenuBayesBadge
//                    )
//                }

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

    }
    func saveMemory2() {

    }
    func saveMemory3() {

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

    }
    func loadMemory2() {

    }
    func loadMemory3() {

    }
}

#Preview {
    zegapainViewTop()
        .environmentObject(commonVar())
        .environmentObject(Bayes())
        .environmentObject(InterstitialViewModel())
}
