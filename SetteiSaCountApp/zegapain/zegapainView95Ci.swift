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
            // 回数
//            unitListSection95Ci(
//                grafTitle: "回数",
//                titleFont: .title2,
//                grafView: AnyView(
//                    unitChart95CiPercent(
//                        currentCount: $zegapain.otomeAttackHit,
//                        bigNumber: $zegapain.otomeAttackSum,
//                        setting1Percent: zegapain.ratioOtomeAttack[0],
//                        setting2Percent: zegapain.ratioOtomeAttack[1],
//                        setting3Percent: zegapain.ratioOtomeAttack[2],
//                        setting4Percent: zegapain.ratioOtomeAttack[3],
//                        setting5Percent: zegapain.ratioOtomeAttack[4],
//                        setting6Percent: zegapain.ratioOtomeAttack[5]
//                    )
//                )
//            )
//            .tag(1)
//
//            // CZ初当り回数
//            unitListSection95Ci(
//                grafTitle: "CZ初当り回数",
//                grafView: AnyView(
//                    unitChart95CiDenominate(
//                        currentCount: $zegapain.firstHitCountCz,
//                        bigNumber: $zegapain.normalGame,
//                        setting1Denominate: zegapain.ratioFirstHitCz[0],
//                        setting2Denominate: zegapain.ratioFirstHitCz[1],
//                        setting3Denominate: zegapain.ratioFirstHitCz[2],
//                        setting4Denominate: zegapain.ratioFirstHitCz[3],
//                        setting5Denominate: zegapain.ratioFirstHitCz[4],
//                        setting6Denominate: zegapain.ratioFirstHitCz[5]
//                    )
//                )
//            )
//            .tag(2)
//
//            // AT初当り回数
//            unitListSection95Ci(
//                grafTitle: "AT初当り回数",
//                grafView: AnyView(
//                    unitChart95CiDenominate(
//                        currentCount: $zegapain.firstHitCountAt,
//                        bigNumber: $zegapain.normalGame,
//                        setting1Denominate: zegapain.ratioFirstHitAt[0],
//                        setting2Denominate: zegapain.ratioFirstHitAt[1],
//                        setting3Denominate: zegapain.ratioFirstHitAt[2],
//                        setting4Denominate: zegapain.ratioFirstHitAt[3],
//                        setting5Denominate: zegapain.ratioFirstHitAt[4],
//                        setting6Denominate: zegapain.ratioFirstHitAt[5]
//                    )
//                )
//            )
//            .tag(3)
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
