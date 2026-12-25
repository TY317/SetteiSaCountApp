//
//  assaultLilyView95Ci.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import SwiftUI

struct assaultLilyView95Ci: View {
    @ObservedObject var assaultLily: AssaultLily
    @State var selection = 1
    @State var isShow95CiExplain = false

    var body: some View {
        TabView(selection: self.$selection) {
            // CZ初当り回数
            unitListSection95Ci(
                grafTitle: "CZ初当り回数",
                grafView: AnyView(
                    unitChart95CiDenominate(
                        currentCount: $assaultLily.activeFirstHitCountCz,
                        bigNumber: $assaultLily.activeNormalGame,
                        setting1Denominate: assaultLily.ratioFirstHitCz[0],
                        setting2Denominate: assaultLily.ratioFirstHitCz[1],
                        setting3Denominate: assaultLily.ratioFirstHitCz[2],
                        setting4Denominate: assaultLily.ratioFirstHitCz[3],
                        setting5Denominate: assaultLily.ratioFirstHitCz[4],
                        setting6Denominate: assaultLily.ratioFirstHitCz[5]
                    )
                )
            )
            .tag(1)

            // ボーナス初当り回数
            unitListSection95Ci(
                grafTitle: "ボーナス初当り回数",
                grafView: AnyView(
                    unitChart95CiDenominate(
                        currentCount: $assaultLily.activeFirstHitCountBonus,
                        bigNumber: $assaultLily.activeNormalGame,
                        setting1Denominate: assaultLily.ratioFirstHitBonus[0],
                        setting2Denominate: assaultLily.ratioFirstHitBonus[1],
                        setting3Denominate: assaultLily.ratioFirstHitBonus[2],
                        setting4Denominate: assaultLily.ratioFirstHitBonus[3],
                        setting5Denominate: assaultLily.ratioFirstHitBonus[4],
                        setting6Denominate: assaultLily.ratioFirstHitBonus[5]
                    )
                )
            )
            .tag(2)

            // AT初当り回数
            unitListSection95Ci(
                grafTitle: "AT初当り回数",
                grafView: AnyView(
                    unitChart95CiDenominate(
                        currentCount: $assaultLily.activeFirstHitCountAt,
                        bigNumber: $assaultLily.activeNormalGame,
                        setting1Denominate: assaultLily.ratioFirstHitAt[0],
                        setting2Denominate: assaultLily.ratioFirstHitAt[1],
                        setting3Denominate: assaultLily.ratioFirstHitAt[2],
                        setting4Denominate: assaultLily.ratioFirstHitAt[3],
                        setting5Denominate: assaultLily.ratioFirstHitAt[4],
                        setting6Denominate: assaultLily.ratioFirstHitAt[5]
                    )
                )
            )
            .tag(3)

            // 初当り合算回数
            unitListSection95Ci(
                grafTitle: "初当り合算回数",
                grafView: AnyView(
                    unitChart95CiDenominate(
                        currentCount: $assaultLily.activeFirstHitCountSum,
                        bigNumber: $assaultLily.activeNormalGame,
                        setting1Denominate: assaultLily.ratioFirstHitSum[0],
                        setting2Denominate: assaultLily.ratioFirstHitSum[1],
                        setting3Denominate: assaultLily.ratioFirstHitSum[2],
                        setting4Denominate: assaultLily.ratioFirstHitSum[3],
                        setting5Denominate: assaultLily.ratioFirstHitSum[4],
                        setting6Denominate: assaultLily.ratioFirstHitSum[5]
                    )
                )
            )
            .tag(4)

            // 500pt到達時のCZ当選回数（梨璃）
            unitListSection95Ci(
                grafTitle: "500pt到達時のCZ当選回数\n（梨璃）",
                grafView: AnyView(
                    unitChart95CiPercent(
                        currentCount: $assaultLily.pt500CzCountRiri,
                        bigNumber: $assaultLily.pt500CountRiri,
                        setting1Percent: assaultLily.ratioPt500CzRiri[0],
                        setting2Percent: assaultLily.ratioPt500CzRiri[1],
                        setting3Percent: assaultLily.ratioPt500CzRiri[2],
                        setting4Percent: assaultLily.ratioPt500CzRiri[3],
                        setting5Percent: assaultLily.ratioPt500CzRiri[4],
                        setting6Percent: assaultLily.ratioPt500CzRiri[5]
                    )
                )
            )
            .tag(5)

            // 500pt到達時のCZ当選回数（夢結）
            unitListSection95Ci(
                grafTitle: "500pt到達時のCZ当選回数\n（夢結）",
                grafView: AnyView(
                    unitChart95CiPercent(
                        currentCount: $assaultLily.pt500CzCountYuyu,
                        bigNumber: $assaultLily.pt500CountYuyu,
                        setting1Percent: assaultLily.ratioPt500CzYuyu[0],
                        setting2Percent: assaultLily.ratioPt500CzYuyu[1],
                        setting3Percent: assaultLily.ratioPt500CzYuyu[2],
                        setting4Percent: assaultLily.ratioPt500CzYuyu[3],
                        setting5Percent: assaultLily.ratioPt500CzYuyu[4],
                        setting6Percent: assaultLily.ratioPt500CzYuyu[5]
                    )
                )
            )
            .tag(6)

            // 500pt到達時のCZ当選回数（梨璃＆夢結）
            unitListSection95Ci(
                grafTitle: "500pt到達時のCZ当選回数\n（梨璃＆夢結）",
                grafView: AnyView(
                    unitChart95CiPercent(
                        currentCount: $assaultLily.pt500CzCountBoth,
                        bigNumber: $assaultLily.pt500CountBoth,
                        setting1Percent: assaultLily.ratioPt500CzBoth[0],
                        setting2Percent: assaultLily.ratioPt500CzBoth[1],
                        setting3Percent: assaultLily.ratioPt500CzBoth[2],
                        setting4Percent: assaultLily.ratioPt500CzBoth[3],
                        setting5Percent: assaultLily.ratioPt500CzBoth[4],
                        setting6Percent: assaultLily.ratioPt500CzBoth[5]
                    )
                )
            )
            .tag(7)

            // リフレインモード当選回数
            unitListSection95Ci(
                grafTitle: "リフレインモード当選回数",
                grafView: AnyView(
                    unitChart95CiPercent(
                        currentCount: $assaultLily.refrainHitCount,
                        bigNumber: $assaultLily.refrainWhite7Count,
                        setting1Percent: assaultLily.ratioRefrainHit[0],
                        setting2Percent: assaultLily.ratioRefrainHit[1],
                        setting3Percent: assaultLily.ratioRefrainHit[2],
                        setting4Percent: assaultLily.ratioRefrainHit[3],
                        setting5Percent: assaultLily.ratioRefrainHit[4],
                        setting6Percent: assaultLily.ratioRefrainHit[5]
                    )
                )
            )
            .tag(8)
        }
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: assaultLily.machineName,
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
    assaultLilyView95Ci(
        assaultLily: AssaultLily(),
    )
}
