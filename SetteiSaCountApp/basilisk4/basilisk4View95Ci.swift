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

            // 巻物からのCZ当選率
            unitListSection95Ci(
                grafTitle: "巻物からのCZ当選率",
                grafView: AnyView(
                    unitChart95CiPercent(
                        currentCount: $basilisk4.makimonoCzCount,
                        bigNumber: $basilisk4.makimonoCount,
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

            // 強ベルからのCZ当選率(通常・高確A)
            unitListSection95Ci(
                grafTitle: "強ベルからのCZ当選率\n(通常・高確A)",
                grafView: AnyView(
                    unitChart95CiPercent(
                        currentCount: $basilisk4.kyoBellCzCountForCz,
                        bigNumber: $basilisk4.kyoBellCountForCz,
                        setting1Percent: basilisk4.ratioRareCz[0],
                        setting2Percent: basilisk4.ratioRareCz[1],
                        setting3Percent: basilisk4.ratioRareCz[2],
                        setting4Percent: basilisk4.ratioRareCz[3],
                        setting5Percent: basilisk4.ratioRareCz[4],
                        setting6Percent: basilisk4.ratioRareCz[5]
                    )
                )
            )
            .tag(4)

            // 強🍒からのBT直撃率(通常)
            unitListSection95Ci(
                grafTitle: "強🍒からのBT直撃率\n(通常)",
                grafView: AnyView(
                    unitChart95CiPercent(
                        currentCount: $basilisk4.kyoCherryBtCountNormal,
                        bigNumber: $basilisk4.kyoCherryCountNormal,
                        setting1Percent: basilisk4.ratioRareBtNormal[0],
                        setting2Percent: basilisk4.ratioRareBtNormal[1],
                        setting3Percent: basilisk4.ratioRareBtNormal[2],
                        setting4Percent: basilisk4.ratioRareBtNormal[3],
                        setting5Percent: basilisk4.ratioRareBtNormal[4],
                        setting6Percent: basilisk4.ratioRareBtNormal[5]
                    )
                )
            )
            .tag(5)

            // 強🍒からのBT直撃率(高確A・B)
            unitListSection95Ci(
                grafTitle: "強🍒からのBT直撃率\n(高確A・B)",
                grafView: AnyView(
                    unitChart95CiPercent(
                        currentCount: $basilisk4.kyoCherryBtCountHigh,
                        bigNumber: $basilisk4.kyoCherryCountHigh,
                        setting1Percent: basilisk4.ratioRareBtHigh[0],
                        setting2Percent: basilisk4.ratioRareBtHigh[1],
                        setting3Percent: basilisk4.ratioRareBtHigh[2],
                        setting4Percent: basilisk4.ratioRareBtHigh[3],
                        setting5Percent: basilisk4.ratioRareBtHigh[4],
                        setting6Percent: basilisk4.ratioRareBtHigh[5]
                    )
                )
            )
            .tag(6)

            // 強ベルからのBT直撃率(通常)
            unitListSection95Ci(
                grafTitle: "強ベルからのBT直撃率\n(通常)",
                grafView: AnyView(
                    unitChart95CiPercent(
                        currentCount: $basilisk4.kyoBellBtCountNormal,
                        bigNumber: $basilisk4.kyoBellCountNormal,
                        setting1Percent: basilisk4.ratioRareBtNormal[0],
                        setting2Percent: basilisk4.ratioRareBtNormal[1],
                        setting3Percent: basilisk4.ratioRareBtNormal[2],
                        setting4Percent: basilisk4.ratioRareBtNormal[3],
                        setting5Percent: basilisk4.ratioRareBtNormal[4],
                        setting6Percent: basilisk4.ratioRareBtNormal[5]
                    )
                )
            )
            .tag(7)

            // 強ベルからのBT直撃率(高確A・B)
            unitListSection95Ci(
                grafTitle: "強ベルからのBT直撃率\n(高確A・B)",
                grafView: AnyView(
                    unitChart95CiPercent(
                        currentCount: $basilisk4.kyoBellBtCountHigh,
                        bigNumber: $basilisk4.kyoBellCountHigh,
                        setting1Percent: basilisk4.ratioRareBtHigh[0],
                        setting2Percent: basilisk4.ratioRareBtHigh[1],
                        setting3Percent: basilisk4.ratioRareBtHigh[2],
                        setting4Percent: basilisk4.ratioRareBtHigh[3],
                        setting5Percent: basilisk4.ratioRareBtHigh[4],
                        setting6Percent: basilisk4.ratioRareBtHigh[5]
                    )
                )
            )
            .tag(8)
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
