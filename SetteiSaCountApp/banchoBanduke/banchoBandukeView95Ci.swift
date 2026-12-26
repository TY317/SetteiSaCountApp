//
//  banchoBandukeView95Ci.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import SwiftUI

struct banchoBandukeView95Ci: View {
    @ObservedObject var banchoBanduke: BanchoBanduke
    @State var selection = 1
    @State var isShow95CiExplain = false

    var body: some View {
        TabView(selection: self.$selection) {
            // CZ初当り回数
            unitListSection95Ci(
                grafTitle: "CZ初当り回数",
                grafView: AnyView(
                    unitChart95CiDenominate(
                        currentCount: $banchoBanduke.activeFirstHitCountCz,
                        bigNumber: $banchoBanduke.activeNormalGame,
                        setting1Denominate: banchoBanduke.ratioFirstHitCz[0],
                        setting2Denominate: banchoBanduke.ratioFirstHitCz[1],
                        setting3Denominate: banchoBanduke.ratioFirstHitCz[2],
                        setting4Denominate: banchoBanduke.ratioFirstHitCz[3],
                        setting5Denominate: banchoBanduke.ratioFirstHitCz[4],
                        setting6Denominate: banchoBanduke.ratioFirstHitCz[5]
                    )
                )
            )
            .tag(2)

            // AT初当り回数
            unitListSection95Ci(
                grafTitle: "AT初当り回数",
                grafView: AnyView(
                    unitChart95CiDenominate(
                        currentCount: $banchoBanduke.activeFirstHitCountAt,
                        bigNumber: $banchoBanduke.activeNormalGame,
                        setting1Denominate: banchoBanduke.ratioFirstHitAt[0],
                        setting2Denominate: banchoBanduke.ratioFirstHitAt[1],
                        setting3Denominate: banchoBanduke.ratioFirstHitAt[2],
                        setting4Denominate: banchoBanduke.ratioFirstHitAt[3],
                        setting5Denominate: banchoBanduke.ratioFirstHitAt[4],
                        setting6Denominate: banchoBanduke.ratioFirstHitAt[5]
                    )
                )
            )
            .tag(3)

            // 伍王像 継続率
            unitListSection95Ci(
                grafTitle: "伍王像 継続回数",
                grafView: AnyView(
                    unitChart95CiPercent(
                        currentCount: $banchoBanduke.goouzouContinueCountHit,
                        bigNumber: $banchoBanduke.goouzouContinueCountSum,
                        setting1Percent: banchoBanduke.ratioGoouzouContinue[0],
                        setting2Percent: banchoBanduke.ratioGoouzouContinue[1],
                        setting3Percent: banchoBanduke.ratioGoouzouContinue[2],
                        setting4Percent: banchoBanduke.ratioGoouzouContinue[3],
                        setting5Percent: banchoBanduke.ratioGoouzouContinue[4],
                        setting6Percent: banchoBanduke.ratioGoouzouContinue[5]
                    )
                )
            )
            .tag(4)

            // CCCジャッジメント 突入率
            unitListSection95Ci(
                grafTitle: "CCCジャッジメント 突入回数",
                grafView: AnyView(
                    unitChart95CiPercent(
                        currentCount: $banchoBanduke.cccEntryCountHit,
                        bigNumber: $banchoBanduke.cccEntryCountSum,
                        setting1Percent: banchoBanduke.ratioCccEntry[0],
                        setting2Percent: banchoBanduke.ratioCccEntry[1],
                        setting3Percent: banchoBanduke.ratioCccEntry[2],
                        setting4Percent: banchoBanduke.ratioCccEntry[3],
                        setting5Percent: banchoBanduke.ratioCccEntry[4],
                        setting6Percent: banchoBanduke.ratioCccEntry[5]
                    )
                )
            )
            .tag(5)

            // 鏡対決 発生率
            unitListSection95Ci(
                grafTitle: "鏡対決 発生回数",
                grafView: AnyView(
                    unitChart95CiPercent(
                        currentCount: $banchoBanduke.kagamiBattleCountHit,
                        bigNumber: $banchoBanduke.kagamiBattleCountSum,
                        setting1Percent: banchoBanduke.ratioKagamiBattle[0],
                        setting2Percent: banchoBanduke.ratioKagamiBattle[1],
                        setting3Percent: banchoBanduke.ratioKagamiBattle[2],
                        setting4Percent: banchoBanduke.ratioKagamiBattle[3],
                        setting5Percent: banchoBanduke.ratioKagamiBattle[4],
                        setting6Percent: banchoBanduke.ratioKagamiBattle[5]
                    )
                )
            )
            .tag(6)
        }
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: banchoBanduke.machineName,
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
    banchoBandukeView95Ci(
        banchoBanduke: BanchoBanduke(),
    )
}
