//
//  basilisk4View95Ci.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import SwiftUI

struct basilisk4View95Ci: View {
    @ObservedObject var basilisk4: Basilisk4
    @State var selection = 1
    @State var isShow95CiExplain = false

    var body: some View {
        TabView(selection: self.$selection) {
            // CZ初当り回数
            unitListSection95Ci(
                grafTitle: "CZ初当り回数",
                grafView: AnyView(
                    unitChart95CiDenominate(
                        currentCount: $basilisk4.activeFirstHitCountCz,
                        bigNumber: $basilisk4.activeNormalGame,
                        setting1Denominate: basilisk4.ratioFirstHitCz[0],
                        setting2Denominate: basilisk4.ratioFirstHitCz[1],
                        setting3Denominate: basilisk4.ratioFirstHitCz[2],
                        setting4Denominate: basilisk4.ratioFirstHitCz[3],
                        setting5Denominate: basilisk4.ratioFirstHitCz[4],
                        setting6Denominate: basilisk4.ratioFirstHitCz[5]
                    )
                )
            )
            .tag(1)

            // BT初当り回数
            unitListSection95Ci(
                grafTitle: "BT初当り回数",
                grafView: AnyView(
                    unitChart95CiDenominate(
                        currentCount: $basilisk4.activeFirstHitCountBt,
                        bigNumber: $basilisk4.activeNormalGame,
                        setting1Denominate: basilisk4.ratioFirstHitBt[0],
                        setting2Denominate: basilisk4.ratioFirstHitBt[1],
                        setting3Denominate: basilisk4.ratioFirstHitBt[2],
                        setting4Denominate: basilisk4.ratioFirstHitBt[3],
                        setting5Denominate: basilisk4.ratioFirstHitBt[4],
                        setting6Denominate: basilisk4.ratioFirstHitBt[5]
                    )
                )
            )
            .tag(2)

            // CZ当選率（巻物＋強🔔）
            unitListSection95Ci(
                grafTitle: "巻物・強🔔からのCZ当選回数\n(通常・高確A)",
                titleFont: .title3,
                grafView: AnyView(
                    unitChart95CiPercent(
                        currentCount: $basilisk4.rareCzCount,
                        bigNumber: $basilisk4.rareCountForCz,
                        setting1Percent: basilisk4.ratioRareCz[0],
                        setting2Percent: basilisk4.ratioRareCz[1],
                        setting3Percent: basilisk4.ratioRareCz[2],
                        setting4Percent: basilisk4.ratioRareCz[3],
                        setting5Percent: basilisk4.ratioRareCz[4],
                        setting6Percent: basilisk4.ratioRareCz[5]
                    )
                )
            )
            .tag(3)

            // BT直撃率 通常（強🍒＋強🔔）
            unitListSection95Ci(
                grafTitle: "強🍒・強🔔からのBT直撃回数\n(通常)",
                titleFont: .title3,
                grafView: AnyView(
                    unitChart95CiPercent(
                        currentCount: $basilisk4.rareBtCountNormal,
                        bigNumber: $basilisk4.rareCountForBtNormal,
                        setting1Percent: basilisk4.ratioRareBtNormal[0],
                        setting2Percent: basilisk4.ratioRareBtNormal[1],
                        setting3Percent: basilisk4.ratioRareBtNormal[2],
                        setting4Percent: basilisk4.ratioRareBtNormal[3],
                        setting5Percent: basilisk4.ratioRareBtNormal[4],
                        setting6Percent: basilisk4.ratioRareBtNormal[5]
                    )
                )
            )
            .tag(4)

            // BT直撃率 高確A・B（強🍒＋強🔔）
            unitListSection95Ci(
                grafTitle: "強🍒・強🔔からのBT直撃回数\n(高確A・B)",
                titleFont: .title3,
                grafView: AnyView(
                    unitChart95CiPercent(
                        currentCount: $basilisk4.rareBtCountHigh,
                        bigNumber: $basilisk4.rareCountForBtHigh,
                        setting1Percent: basilisk4.ratioRareBtHigh[0],
                        setting2Percent: basilisk4.ratioRareBtHigh[1],
                        setting3Percent: basilisk4.ratioRareBtHigh[2],
                        setting4Percent: basilisk4.ratioRareBtHigh[3],
                        setting5Percent: basilisk4.ratioRareBtHigh[4],
                        setting6Percent: basilisk4.ratioRareBtHigh[5]
                    )
                )
            )
            .tag(5)
        }
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: basilisk4.machineName,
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
    basilisk4View95Ci(
        basilisk4: Basilisk4(),
    )
}
