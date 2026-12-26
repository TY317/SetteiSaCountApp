//
//  zegapainView95Ci.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import SwiftUI

struct zegapainView95Ci: View {
    @ObservedObject var zegapain: Zegapain
    @State var selection = 1
    @State var isShow95CiExplain = false

    var body: some View {
        TabView(selection: self.$selection) {
            // CZ失敗時のシステム移行率
            unitListSection95Ci(
                grafTitle: "CZ失敗時のシステム移行回数",
                grafView: AnyView(
                    unitChart95CiPercent(
                        currentCount: $zegapain.czFailSystemCountHit,
                        bigNumber: $zegapain.czFailSystemCountSum,
                        setting1Percent: zegapain.ratioCzFailSystem[0],
                        setting2Percent: zegapain.ratioCzFailSystem[1],
                        setting3Percent: zegapain.ratioCzFailSystem[2],
                        setting4Percent: zegapain.ratioCzFailSystem[3],
                        setting5Percent: zegapain.ratioCzFailSystem[4],
                        setting6Percent: zegapain.ratioCzFailSystem[5]
                    )
                )
            )
            .tag(1)

            // CZ初当り回数
            unitListSection95Ci(
                grafTitle: "CZ初当り回数",
                grafView: AnyView(
                    unitChart95CiDenominate(
                        currentCount: $zegapain.activeFirstHitCountCz,
                        bigNumber: $zegapain.activeNormalGame,
                        setting1Denominate: zegapain.ratioFirstHitCz[0],
                        setting2Denominate: zegapain.ratioFirstHitCz[1],
                        setting3Denominate: zegapain.ratioFirstHitCz[2],
                        setting4Denominate: zegapain.ratioFirstHitCz[3],
                        setting5Denominate: zegapain.ratioFirstHitCz[4],
                        setting6Denominate: zegapain.ratioFirstHitCz[5]
                    )
                )
            )
            .tag(2)

            // ボーナス初当り回数
            unitListSection95Ci(
                grafTitle: "ボーナス初当り回数",
                grafView: AnyView(
                    unitChart95CiDenominate(
                        currentCount: $zegapain.activeFirstHitCountBonus,
                        bigNumber: $zegapain.activeNormalGame,
                        setting1Denominate: zegapain.ratioFirstHitBonus[0],
                        setting2Denominate: zegapain.ratioFirstHitBonus[1],
                        setting3Denominate: zegapain.ratioFirstHitBonus[2],
                        setting4Denominate: zegapain.ratioFirstHitBonus[3],
                        setting5Denominate: zegapain.ratioFirstHitBonus[4],
                        setting6Denominate: zegapain.ratioFirstHitBonus[5]
                    )
                )
            )
            .tag(3)
        }
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: zegapain.machineName,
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
    zegapainView95Ci(
        zegapain: Zegapain(),
    )
}
