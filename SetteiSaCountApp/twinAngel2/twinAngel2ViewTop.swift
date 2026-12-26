//
//  twinAngel2ViewTop.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import SwiftUI

struct twinAngel2ViewTop: View {
    @EnvironmentObject var common: commonVar
    @EnvironmentObject var bayes: Bayes
    @EnvironmentObject var viewModel: InterstitialViewModel
    @StateObject var twinAngel2 = TwinAngel2()
    @State var isShowAlert: Bool = false
    @StateObject var twinAngel2Memory1 = TwinAngel2Memory1()
    @StateObject var twinAngel2Memory2 = TwinAngel2Memory2()
    @StateObject var twinAngel2Memory3 = TwinAngel2Memory3()
    var body: some View {
        NavigationStack {
            List {
                Section {
                    // 注意事項
                    Text("マイスロの利用を前提としています\n遊技前にマイスロを開始してください")
                        .foregroundStyle(Color.secondary)
                        .font(.footnote)
                } header: {
                    unitLabelMachineTopTitle(
                        machineName: twinAngel2.machineName,
                    )
                }

                Section {
                    // 通常時
                    NavigationLink(destination: twinAngel2ViewNormal(
                        twinAngel2: twinAngel2,
                    )) {
                        unitLabelMenu(
                            imageSystemName: "bell.fill",
                            textBody: "通常時",
                            badgeStatus: common.twinAngel2MenuNormalBadge,
                        )
                    }

                    // 初当り
                    NavigationLink(destination: twinAngel2ViewFirstHit(
                        twinAngel2: twinAngel2,
                    )) {
                        unitLabelMenu(
                            imageSystemName: "party.popper.fill",
                            textBody: "初当り",
                            badgeStatus: common.twinAngel2MenuFirstHitBadge,
                        )
                    }

                    // ボーナス確定画面
                    NavigationLink(destination: twinAngel2ViewScreen(
                        twinAngel2: twinAngel2,
                    )) {
                        unitLabelMenu(
                            imageSystemName: "photo.on.rectangle.angled.fill",
                            textBody: "ボーナス確定画面",
                            badgeStatus: common.twinAngel2MenuScreenBadge,
                        )
                    }

                    // MB中
                    NavigationLink(destination: twinAngel2ViewDuringMb(
                        twinAngel2: twinAngel2,
                    )) {
                        unitLabelMenu(
                            imageSystemName: "star.circle.fill",
                            textBody: "MB中",
                            badgeStatus: common.twinAngel2MenuDuringMbBadge,
                        )
                    }

                    // ボーナス終了後のボイス
                    NavigationLink(destination: twinAngel2ViewVoice(
                        twinAngel2: twinAngel2,
                    )) {
                        unitLabelMenu(
                            imageSystemName: "message.fill",
                            textBody: "ボーナス終了後のボイス",
                            badgeStatus: common.twinAngel2MenuVoiceBadge,
                        )
                    }

                    // ART中
                    NavigationLink(destination: twinAngel2ViewDuringArt(
                        twinAngel2: twinAngel2,
                    )) {
                        unitLabelMenu(
                            imageSystemName: "sparkles",
                            textBody: "ART中",
                            badgeStatus: common.twinAngel2MenuDuringArtBadge,
                        )
                    }

                    // トロフィー
                    NavigationLink(destination: commonViewSammyTrophy()) {
                        unitLabelMenu(
                            imageSystemName: "trophy.fill",
                            textBody: "サミートロフィー"
                        )
                    }
//                } header: {
//                    unitLabelMachineTopTitle(
//                        machineName: twinAngel2.machineName,
//                        titleFont: .title,
//                    )
                }

                // 設定推測グラフ
                NavigationLink(destination: twinAngel2View95Ci(
                    twinAngel2: twinAngel2,
                    selection: 1,
                )) {
                    unitLabelMenu(
                        imageSystemName: "chart.bar.xaxis",
                        textBody: "設定推測グラフ"
                    )
                }

                // 設定期待値計算
                NavigationLink(destination: twinAngel2ViewBayes(
                    twinAngel2: twinAngel2,
                )) {
                    unitLabelMenu(
                        imageSystemName: "gauge.open.with.lines.needle.33percent",
                        textBody: "設定期待値",
                        badgeStatus: common.twinAngel2MenuBayesBadge
                    )
                }

                // 解析サイトへのリンク
                unitLinkSectionDMM(urlString: "https://p-town.dmm.com/machines/5101")

                // コピーライト
                unitSectionCopyright {
                    Text("©Sammy")
                }
            }
        }
        // //// バッジのリセット
        .resetMachineBadgeOnAppear(machines: $common.machines, targetId: "5101")
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: twinAngel2.machineName,
                screenClass: screenClass
            )
        }
        .navigationTitle("メニュー")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .automatic) {
                // データ読み出し
                unitButtonLoadMemory(loadView: AnyView(twinAngel2SubViewLoadMemory(
                    twinAngel2: twinAngel2,
                    twinAngel2Memory1: twinAngel2Memory1,
                    twinAngel2Memory2: twinAngel2Memory2,
                    twinAngel2Memory3: twinAngel2Memory3
                )))
            }
            ToolbarItem(placement: .automatic) {
                // データ保存
                unitButtonSaveMemory(saveView: AnyView(twinAngel2SubViewSaveMemory(
                    twinAngel2: twinAngel2,
                    twinAngel2Memory1: twinAngel2Memory1,
                    twinAngel2Memory2: twinAngel2Memory2,
                    twinAngel2Memory3: twinAngel2Memory3
                )))
            }
            ToolbarItem(placement: .automatic) {
                // データリセット
                unitButtonReset(
                    isShowAlert: $isShowAlert,
                    action: twinAngel2.resetAll,
                    message: "この機種のデータを全てリセットします"
                )
            }
        }
    }
}


// ///////////////////////
// メモリーセーブ画面
// ///////////////////////
struct twinAngel2SubViewSaveMemory: View {
    @ObservedObject var twinAngel2: TwinAngel2
    @ObservedObject var twinAngel2Memory1: TwinAngel2Memory1
    @ObservedObject var twinAngel2Memory2: TwinAngel2Memory2
    @ObservedObject var twinAngel2Memory3: TwinAngel2Memory3
    @State var isShowSaveAlert: Bool = false

    var body: some View {
        unitViewSaveMemory(
            machineName: twinAngel2.machineName,
            selectedMemory: $twinAngel2.selectedMemory,
            memoMemory1: $twinAngel2Memory1.memo,
            dateDoubleMemory1: $twinAngel2Memory1.dateDouble,
            actionMemory1: saveMemory1,
            memoMemory2: $twinAngel2Memory2.memo,
            dateDoubleMemory2: $twinAngel2Memory2.dateDouble,
            actionMemory2: saveMemory2,
            memoMemory3: $twinAngel2Memory3.memo,
            dateDoubleMemory3: $twinAngel2Memory3.dateDouble,
            actionMemory3: saveMemory3,
            isShowSaveAlert: $isShowSaveAlert
        )
    }
    func saveMemory1() {
        twinAngel2Memory1.normalGame = twinAngel2.normalGame
        twinAngel2Memory1.koyakuCountKaban = twinAngel2.koyakuCountKaban
        twinAngel2Memory1.koyakuCountCherry = twinAngel2.koyakuCountCherry
        twinAngel2Memory1.chofukuCountCherry = twinAngel2.chofukuCountCherry
        twinAngel2Memory1.firstHitCountSbb = twinAngel2.firstHitCountSbb
        twinAngel2Memory1.firstHitCountSameBb = twinAngel2.firstHitCountSameBb
        twinAngel2Memory1.firstHitCountDiffBb = twinAngel2.firstHitCountDiffBb
        twinAngel2Memory1.firstHitCountMb = twinAngel2.firstHitCountMb
        twinAngel2Memory1.riseCountLoli = twinAngel2.riseCountLoli
        twinAngel2Memory1.riseCountSuperMb = twinAngel2.riseCountSuperMb
        twinAngel2Memory1.screenCount1 = twinAngel2.screenCount1
        twinAngel2Memory1.screenCount2 = twinAngel2.screenCount2
        twinAngel2Memory1.screenCount3 = twinAngel2.screenCount3
        twinAngel2Memory1.screenCount4 = twinAngel2.screenCount4
        twinAngel2Memory1.screenCount5 = twinAngel2.screenCount5
        twinAngel2Memory1.screenCount6 = twinAngel2.screenCount6
        twinAngel2Memory1.screenCount7 = twinAngel2.screenCount7
        twinAngel2Memory1.screenCountSum = twinAngel2.screenCountSum
        twinAngel2Memory1.mbVoiceCount1 = twinAngel2.mbVoiceCount1
        twinAngel2Memory1.mbVoiceCount2 = twinAngel2.mbVoiceCount2
        twinAngel2Memory1.mbVoiceCount3 = twinAngel2.mbVoiceCount3
        twinAngel2Memory1.mbVoiceCount4 = twinAngel2.mbVoiceCount4
        twinAngel2Memory1.mbVoiceCount5 = twinAngel2.mbVoiceCount5
        twinAngel2Memory1.mbVoiceCountSum = twinAngel2.mbVoiceCountSum
        twinAngel2Memory1.voiceCount1 = twinAngel2.voiceCount1
        twinAngel2Memory1.voiceCount2 = twinAngel2.voiceCount2
        twinAngel2Memory1.voiceCount3 = twinAngel2.voiceCount3
        twinAngel2Memory1.voiceCount4 = twinAngel2.voiceCount4
        twinAngel2Memory1.voiceCountSum = twinAngel2.voiceCountSum
    }
    func saveMemory2() {
        twinAngel2Memory2.normalGame = twinAngel2.normalGame
        twinAngel2Memory2.koyakuCountKaban = twinAngel2.koyakuCountKaban
        twinAngel2Memory2.koyakuCountCherry = twinAngel2.koyakuCountCherry
        twinAngel2Memory2.chofukuCountCherry = twinAngel2.chofukuCountCherry
        twinAngel2Memory2.firstHitCountSbb = twinAngel2.firstHitCountSbb
        twinAngel2Memory2.firstHitCountSameBb = twinAngel2.firstHitCountSameBb
        twinAngel2Memory2.firstHitCountDiffBb = twinAngel2.firstHitCountDiffBb
        twinAngel2Memory2.firstHitCountMb = twinAngel2.firstHitCountMb
        twinAngel2Memory2.riseCountLoli = twinAngel2.riseCountLoli
        twinAngel2Memory2.riseCountSuperMb = twinAngel2.riseCountSuperMb
        twinAngel2Memory2.screenCount1 = twinAngel2.screenCount1
        twinAngel2Memory2.screenCount2 = twinAngel2.screenCount2
        twinAngel2Memory2.screenCount3 = twinAngel2.screenCount3
        twinAngel2Memory2.screenCount4 = twinAngel2.screenCount4
        twinAngel2Memory2.screenCount5 = twinAngel2.screenCount5
        twinAngel2Memory2.screenCount6 = twinAngel2.screenCount6
        twinAngel2Memory2.screenCount7 = twinAngel2.screenCount7
        twinAngel2Memory2.screenCountSum = twinAngel2.screenCountSum
        twinAngel2Memory2.mbVoiceCount1 = twinAngel2.mbVoiceCount1
        twinAngel2Memory2.mbVoiceCount2 = twinAngel2.mbVoiceCount2
        twinAngel2Memory2.mbVoiceCount3 = twinAngel2.mbVoiceCount3
        twinAngel2Memory2.mbVoiceCount4 = twinAngel2.mbVoiceCount4
        twinAngel2Memory2.mbVoiceCount5 = twinAngel2.mbVoiceCount5
        twinAngel2Memory2.mbVoiceCountSum = twinAngel2.mbVoiceCountSum
        twinAngel2Memory2.voiceCount1 = twinAngel2.voiceCount1
        twinAngel2Memory2.voiceCount2 = twinAngel2.voiceCount2
        twinAngel2Memory2.voiceCount3 = twinAngel2.voiceCount3
        twinAngel2Memory2.voiceCount4 = twinAngel2.voiceCount4
        twinAngel2Memory2.voiceCountSum = twinAngel2.voiceCountSum
    }
    func saveMemory3() {
        twinAngel2Memory3.normalGame = twinAngel2.normalGame
        twinAngel2Memory3.koyakuCountKaban = twinAngel2.koyakuCountKaban
        twinAngel2Memory3.koyakuCountCherry = twinAngel2.koyakuCountCherry
        twinAngel2Memory3.chofukuCountCherry = twinAngel2.chofukuCountCherry
        twinAngel2Memory3.firstHitCountSbb = twinAngel2.firstHitCountSbb
        twinAngel2Memory3.firstHitCountSameBb = twinAngel2.firstHitCountSameBb
        twinAngel2Memory3.firstHitCountDiffBb = twinAngel2.firstHitCountDiffBb
        twinAngel2Memory3.firstHitCountMb = twinAngel2.firstHitCountMb
        twinAngel2Memory3.riseCountLoli = twinAngel2.riseCountLoli
        twinAngel2Memory3.riseCountSuperMb = twinAngel2.riseCountSuperMb
        twinAngel2Memory3.screenCount1 = twinAngel2.screenCount1
        twinAngel2Memory3.screenCount2 = twinAngel2.screenCount2
        twinAngel2Memory3.screenCount3 = twinAngel2.screenCount3
        twinAngel2Memory3.screenCount4 = twinAngel2.screenCount4
        twinAngel2Memory3.screenCount5 = twinAngel2.screenCount5
        twinAngel2Memory3.screenCount6 = twinAngel2.screenCount6
        twinAngel2Memory3.screenCount7 = twinAngel2.screenCount7
        twinAngel2Memory3.screenCountSum = twinAngel2.screenCountSum
        twinAngel2Memory3.mbVoiceCount1 = twinAngel2.mbVoiceCount1
        twinAngel2Memory3.mbVoiceCount2 = twinAngel2.mbVoiceCount2
        twinAngel2Memory3.mbVoiceCount3 = twinAngel2.mbVoiceCount3
        twinAngel2Memory3.mbVoiceCount4 = twinAngel2.mbVoiceCount4
        twinAngel2Memory3.mbVoiceCount5 = twinAngel2.mbVoiceCount5
        twinAngel2Memory3.mbVoiceCountSum = twinAngel2.mbVoiceCountSum
        twinAngel2Memory3.voiceCount1 = twinAngel2.voiceCount1
        twinAngel2Memory3.voiceCount2 = twinAngel2.voiceCount2
        twinAngel2Memory3.voiceCount3 = twinAngel2.voiceCount3
        twinAngel2Memory3.voiceCount4 = twinAngel2.voiceCount4
        twinAngel2Memory3.voiceCountSum = twinAngel2.voiceCountSum
    }
}


// ///////////////////////
// メモリーロード画面
// ///////////////////////
struct twinAngel2SubViewLoadMemory: View {
    @ObservedObject var twinAngel2: TwinAngel2
    @ObservedObject var twinAngel2Memory1: TwinAngel2Memory1
    @ObservedObject var twinAngel2Memory2: TwinAngel2Memory2
    @ObservedObject var twinAngel2Memory3: TwinAngel2Memory3
    @State var isShowSaveAlert: Bool = false

    var body: some View {
        unitViewLoadMemory(
            machineName: twinAngel2.machineName,
            selectedMemory: $twinAngel2.selectedMemory,
            memoMemory1: twinAngel2Memory1.memo,
            dateDoubleMemory1: twinAngel2Memory1.dateDouble,
            actionMemory1: loadMemory1,
            memoMemory2: twinAngel2Memory2.memo,
            dateDoubleMemory2: twinAngel2Memory2.dateDouble,
            actionMemory2: loadMemory2,
            memoMemory3: twinAngel2Memory3.memo,
            dateDoubleMemory3: twinAngel2Memory3.dateDouble,
            actionMemory3: loadMemory3,
            isShowLoadAlert: $isShowSaveAlert
        )
    }
    func loadMemory1() {
        twinAngel2.normalGame = twinAngel2Memory1.normalGame
        twinAngel2.koyakuCountKaban = twinAngel2Memory1.koyakuCountKaban
        twinAngel2.koyakuCountCherry = twinAngel2Memory1.koyakuCountCherry
        twinAngel2.chofukuCountCherry = twinAngel2Memory1.chofukuCountCherry
        twinAngel2.firstHitCountSbb = twinAngel2Memory1.firstHitCountSbb
        twinAngel2.firstHitCountSameBb = twinAngel2Memory1.firstHitCountSameBb
        twinAngel2.firstHitCountDiffBb = twinAngel2Memory1.firstHitCountDiffBb
        twinAngel2.firstHitCountMb = twinAngel2Memory1.firstHitCountMb
        twinAngel2.riseCountLoli = twinAngel2Memory1.riseCountLoli
        twinAngel2.riseCountSuperMb = twinAngel2Memory1.riseCountSuperMb
        twinAngel2.screenCount1 = twinAngel2Memory1.screenCount1
        twinAngel2.screenCount2 = twinAngel2Memory1.screenCount2
        twinAngel2.screenCount3 = twinAngel2Memory1.screenCount3
        twinAngel2.screenCount4 = twinAngel2Memory1.screenCount4
        twinAngel2.screenCount5 = twinAngel2Memory1.screenCount5
        twinAngel2.screenCount6 = twinAngel2Memory1.screenCount6
        twinAngel2.screenCount7 = twinAngel2Memory1.screenCount7
        twinAngel2.screenCountSum = twinAngel2Memory1.screenCountSum
        twinAngel2.mbVoiceCount1 = twinAngel2Memory1.mbVoiceCount1
        twinAngel2.mbVoiceCount2 = twinAngel2Memory1.mbVoiceCount2
        twinAngel2.mbVoiceCount3 = twinAngel2Memory1.mbVoiceCount3
        twinAngel2.mbVoiceCount4 = twinAngel2Memory1.mbVoiceCount4
        twinAngel2.mbVoiceCount5 = twinAngel2Memory1.mbVoiceCount5
        twinAngel2.mbVoiceCountSum = twinAngel2Memory1.mbVoiceCountSum
        twinAngel2.voiceCount1 = twinAngel2Memory1.voiceCount1
        twinAngel2.voiceCount2 = twinAngel2Memory1.voiceCount2
        twinAngel2.voiceCount3 = twinAngel2Memory1.voiceCount3
        twinAngel2.voiceCount4 = twinAngel2Memory1.voiceCount4
        twinAngel2.voiceCountSum = twinAngel2Memory1.voiceCountSum
    }
    func loadMemory2() {
        twinAngel2.normalGame = twinAngel2Memory2.normalGame
        twinAngel2.koyakuCountKaban = twinAngel2Memory2.koyakuCountKaban
        twinAngel2.koyakuCountCherry = twinAngel2Memory2.koyakuCountCherry
        twinAngel2.chofukuCountCherry = twinAngel2Memory2.chofukuCountCherry
        twinAngel2.firstHitCountSbb = twinAngel2Memory2.firstHitCountSbb
        twinAngel2.firstHitCountSameBb = twinAngel2Memory2.firstHitCountSameBb
        twinAngel2.firstHitCountDiffBb = twinAngel2Memory2.firstHitCountDiffBb
        twinAngel2.firstHitCountMb = twinAngel2Memory2.firstHitCountMb
        twinAngel2.riseCountLoli = twinAngel2Memory2.riseCountLoli
        twinAngel2.riseCountSuperMb = twinAngel2Memory2.riseCountSuperMb
        twinAngel2.screenCount1 = twinAngel2Memory2.screenCount1
        twinAngel2.screenCount2 = twinAngel2Memory2.screenCount2
        twinAngel2.screenCount3 = twinAngel2Memory2.screenCount3
        twinAngel2.screenCount4 = twinAngel2Memory2.screenCount4
        twinAngel2.screenCount5 = twinAngel2Memory2.screenCount5
        twinAngel2.screenCount6 = twinAngel2Memory2.screenCount6
        twinAngel2.screenCount7 = twinAngel2Memory2.screenCount7
        twinAngel2.screenCountSum = twinAngel2Memory2.screenCountSum
        twinAngel2.mbVoiceCount1 = twinAngel2Memory2.mbVoiceCount1
        twinAngel2.mbVoiceCount2 = twinAngel2Memory2.mbVoiceCount2
        twinAngel2.mbVoiceCount3 = twinAngel2Memory2.mbVoiceCount3
        twinAngel2.mbVoiceCount4 = twinAngel2Memory2.mbVoiceCount4
        twinAngel2.mbVoiceCount5 = twinAngel2Memory2.mbVoiceCount5
        twinAngel2.mbVoiceCountSum = twinAngel2Memory2.mbVoiceCountSum
        twinAngel2.voiceCount1 = twinAngel2Memory2.voiceCount1
        twinAngel2.voiceCount2 = twinAngel2Memory2.voiceCount2
        twinAngel2.voiceCount3 = twinAngel2Memory2.voiceCount3
        twinAngel2.voiceCount4 = twinAngel2Memory2.voiceCount4
        twinAngel2.voiceCountSum = twinAngel2Memory2.voiceCountSum
    }
    func loadMemory3() {
        twinAngel2.normalGame = twinAngel2Memory3.normalGame
        twinAngel2.koyakuCountKaban = twinAngel2Memory3.koyakuCountKaban
        twinAngel2.koyakuCountCherry = twinAngel2Memory3.koyakuCountCherry
        twinAngel2.chofukuCountCherry = twinAngel2Memory3.chofukuCountCherry
        twinAngel2.firstHitCountSbb = twinAngel2Memory3.firstHitCountSbb
        twinAngel2.firstHitCountSameBb = twinAngel2Memory3.firstHitCountSameBb
        twinAngel2.firstHitCountDiffBb = twinAngel2Memory3.firstHitCountDiffBb
        twinAngel2.firstHitCountMb = twinAngel2Memory3.firstHitCountMb
        twinAngel2.riseCountLoli = twinAngel2Memory3.riseCountLoli
        twinAngel2.riseCountSuperMb = twinAngel2Memory3.riseCountSuperMb
        twinAngel2.screenCount1 = twinAngel2Memory3.screenCount1
        twinAngel2.screenCount2 = twinAngel2Memory3.screenCount2
        twinAngel2.screenCount3 = twinAngel2Memory3.screenCount3
        twinAngel2.screenCount4 = twinAngel2Memory3.screenCount4
        twinAngel2.screenCount5 = twinAngel2Memory3.screenCount5
        twinAngel2.screenCount6 = twinAngel2Memory3.screenCount6
        twinAngel2.screenCount7 = twinAngel2Memory3.screenCount7
        twinAngel2.screenCountSum = twinAngel2Memory3.screenCountSum
        twinAngel2.mbVoiceCount1 = twinAngel2Memory3.mbVoiceCount1
        twinAngel2.mbVoiceCount2 = twinAngel2Memory3.mbVoiceCount2
        twinAngel2.mbVoiceCount3 = twinAngel2Memory3.mbVoiceCount3
        twinAngel2.mbVoiceCount4 = twinAngel2Memory3.mbVoiceCount4
        twinAngel2.mbVoiceCount5 = twinAngel2Memory3.mbVoiceCount5
        twinAngel2.mbVoiceCountSum = twinAngel2Memory3.mbVoiceCountSum
        twinAngel2.voiceCount1 = twinAngel2Memory3.voiceCount1
        twinAngel2.voiceCount2 = twinAngel2Memory3.voiceCount2
        twinAngel2.voiceCount3 = twinAngel2Memory3.voiceCount3
        twinAngel2.voiceCount4 = twinAngel2Memory3.voiceCount4
        twinAngel2.voiceCountSum = twinAngel2Memory3.voiceCountSum
    }
}

#Preview {
    twinAngel2ViewTop()
        .environmentObject(commonVar())
        .environmentObject(Bayes())
        .environmentObject(InterstitialViewModel())
}
