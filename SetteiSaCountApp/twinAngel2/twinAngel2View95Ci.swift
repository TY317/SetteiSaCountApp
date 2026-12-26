//
//  twinAngel2View95Ci.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import SwiftUI

struct twinAngel2View95Ci: View {
    @ObservedObject var twinAngel2: TwinAngel2
    @State var selection = 1
    @State var isShow95CiExplain = false

    var body: some View {
        TabView(selection: self.$selection) {
            // カバン回数
            unitListSection95Ci(
                grafTitle: "カバン回数",
                grafView: AnyView(
                    unitChart95CiDenominate(
                        currentCount: $twinAngel2.koyakuCountKaban,
                        bigNumber: $twinAngel2.normalGame,
                        setting1Denominate: twinAngel2.ratioKoyakuKaban[0],
                        setting2Denominate: twinAngel2.ratioKoyakuKaban[1],
                        setting3Denominate: twinAngel2.ratioKoyakuKaban[2],
                        setting4Denominate: twinAngel2.ratioKoyakuKaban[3],
                        setting5Denominate: twinAngel2.ratioKoyakuKaban[4],
                        setting6Denominate: twinAngel2.ratioKoyakuKaban[5]
                    )
                )
            )
            .tag(1)

            // 🍒回数
            unitListSection95Ci(
                grafTitle: "🍒回数",
                grafView: AnyView(
                    unitChart95CiDenominate(
                        currentCount: $twinAngel2.koyakuCountCherry,
                        bigNumber: $twinAngel2.normalGame,
                        setting1Denominate: twinAngel2.ratioKoyakuCherry[0],
                        setting2Denominate: twinAngel2.ratioKoyakuCherry[1],
                        setting3Denominate: twinAngel2.ratioKoyakuCherry[2],
                        setting4Denominate: twinAngel2.ratioKoyakuCherry[3],
                        setting5Denominate: twinAngel2.ratioKoyakuCherry[4],
                        setting6Denominate: twinAngel2.ratioKoyakuCherry[5]
                    )
                )
            )
            .tag(2)

            // 🍒重複当選回数
            unitListSection95Ci(
                grafTitle: "🍒重複当選回数",
                grafView: AnyView(
                    unitChart95CiPercent(
                        currentCount: $twinAngel2.chofukuCountCherry,
                        bigNumber: $twinAngel2.koyakuCountCherry,
                        setting1Percent: twinAngel2.ratioChofukuCherry[0],
                        setting2Percent: twinAngel2.ratioChofukuCherry[1],
                        setting3Percent: twinAngel2.ratioChofukuCherry[2],
                        setting4Percent: twinAngel2.ratioChofukuCherry[3],
                        setting5Percent: twinAngel2.ratioChofukuCherry[4],
                        setting6Percent: twinAngel2.ratioChofukuCherry[5]
                    )
                )
            )
            .tag(3)

            // SBB回数
            unitListSection95Ci(
                grafTitle: "SBB回数",
                grafView: AnyView(
                    unitChart95CiDenominate(
                        currentCount: $twinAngel2.firstHitCountSbb,
                        bigNumber: $twinAngel2.normalGame,
                        setting1Denominate: twinAngel2.ratioFirstHitSbb[0],
                        setting2Denominate: twinAngel2.ratioFirstHitSbb[1],
                        setting3Denominate: twinAngel2.ratioFirstHitSbb[2],
                        setting4Denominate: twinAngel2.ratioFirstHitSbb[3],
                        setting5Denominate: twinAngel2.ratioFirstHitSbb[4],
                        setting6Denominate: twinAngel2.ratioFirstHitSbb[5]
                    )
                )
            )
            .tag(4)

            // 同色BB回数
            unitListSection95Ci(
                grafTitle: "同色BB回数",
                grafView: AnyView(
                    unitChart95CiDenominate(
                        currentCount: $twinAngel2.firstHitCountSameBb,
                        bigNumber: $twinAngel2.normalGame,
                        setting1Denominate: twinAngel2.ratioFirstHitSameBb[0],
                        setting2Denominate: twinAngel2.ratioFirstHitSameBb[1],
                        setting3Denominate: twinAngel2.ratioFirstHitSameBb[2],
                        setting4Denominate: twinAngel2.ratioFirstHitSameBb[3],
                        setting5Denominate: twinAngel2.ratioFirstHitSameBb[4],
                        setting6Denominate: twinAngel2.ratioFirstHitSameBb[5]
                    )
                )
            )
            .tag(5)

            // 異色BB回数
            unitListSection95Ci(
                grafTitle: "異色BB回数",
                grafView: AnyView(
                    unitChart95CiDenominate(
                        currentCount: $twinAngel2.firstHitCountDiffBb,
                        bigNumber: $twinAngel2.normalGame,
                        setting1Denominate: twinAngel2.ratioFirstHitDiffBb[0],
                        setting2Denominate: twinAngel2.ratioFirstHitDiffBb[1],
                        setting3Denominate: twinAngel2.ratioFirstHitDiffBb[2],
                        setting4Denominate: twinAngel2.ratioFirstHitDiffBb[3],
                        setting5Denominate: twinAngel2.ratioFirstHitDiffBb[4],
                        setting6Denominate: twinAngel2.ratioFirstHitDiffBb[5]
                    )
                )
            )
            .tag(6)

            // MB回数
            unitListSection95Ci(
                grafTitle: "MB回数",
                grafView: AnyView(
                    unitChart95CiDenominate(
                        currentCount: $twinAngel2.firstHitCountMb,
                        bigNumber: $twinAngel2.normalGame,
                        setting1Denominate: twinAngel2.ratioFirstHitMb[0],
                        setting2Denominate: twinAngel2.ratioFirstHitMb[1],
                        setting3Denominate: twinAngel2.ratioFirstHitMb[2],
                        setting4Denominate: twinAngel2.ratioFirstHitMb[3],
                        setting5Denominate: twinAngel2.ratioFirstHitMb[4],
                        setting6Denominate: twinAngel2.ratioFirstHitMb[5]
                    )
                )
            )
            .tag(7)

            // 異色BB→ﾛﾘﾛﾘBIG 昇格回数
            unitListSection95Ci(
                grafTitle: "異色BB→ﾛﾘﾛﾘBIG\n昇格回数",
                grafView: AnyView(
                    unitChart95CiPercent(
                        currentCount: $twinAngel2.riseCountLoli,
                        bigNumber: $twinAngel2.firstHitCountDiffBb,
                        setting1Percent: twinAngel2.ratioRiseLoli[0],
                        setting2Percent: twinAngel2.ratioRiseLoli[1],
                        setting3Percent: twinAngel2.ratioRiseLoli[2],
                        setting4Percent: twinAngel2.ratioRiseLoli[3],
                        setting5Percent: twinAngel2.ratioRiseLoli[4],
                        setting6Percent: twinAngel2.ratioRiseLoli[5]
                    )
                )
            )
            .tag(8)

            // MB→超MB 昇格回数
            unitListSection95Ci(
                grafTitle: "MB→超MB\n昇格回数",
                grafView: AnyView(
                    unitChart95CiPercent(
                        currentCount: $twinAngel2.riseCountSuperMb,
                        bigNumber: $twinAngel2.firstHitCountMb,
                        setting1Percent: twinAngel2.ratioRiseSuperMb[0],
                        setting2Percent: twinAngel2.ratioRiseSuperMb[1],
                        setting3Percent: twinAngel2.ratioRiseSuperMb[2],
                        setting4Percent: twinAngel2.ratioRiseSuperMb[3],
                        setting5Percent: twinAngel2.ratioRiseSuperMb[4],
                        setting6Percent: twinAngel2.ratioRiseSuperMb[5]
                    )
                )
            )
            .tag(9)
        }
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: twinAngel2.machineName,
                screenClass: screenClass
            )
        }
        .navigationTitle("95%信頼区間グラフ")
        .toolbarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .automatic) {
                unitButton95CiExplain(isShow95CiExplain: isShow95CiExplain)
            }
        }
        .tabViewStyle(.page)
    }
}

#Preview {
    twinAngel2View95Ci(
        twinAngel2: TwinAngel2(),
    )
}
