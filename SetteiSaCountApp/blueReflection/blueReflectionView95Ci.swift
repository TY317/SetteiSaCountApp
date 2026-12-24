//
//  blueReflectionView95Ci.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import SwiftUI

struct blueReflectionView95Ci: View {
    @ObservedObject var blueReflection: BlueReflection
    @State var selection = 1
    @State var isShow95CiExplain = false

    var body: some View {
        TabView(selection: self.$selection) {
            // 🍉からの変身チャレンジ当選回数
            unitListSection95Ci(
                grafTitle: "🍉からの変身チャレンジ当選回数",
                grafView: AnyView(
                    unitChart95CiPercent(
                        currentCount: $blueReflection.suikaHenshinCountHit,
                        bigNumber: $blueReflection.suikaHenshinCountSum,
                        setting1Percent: blueReflection.ratioSuikaHenshin[0],
                        setting2Percent: blueReflection.ratioSuikaHenshin[1],
                        setting3Percent: blueReflection.ratioSuikaHenshin[2],
                        setting4Percent: blueReflection.ratioSuikaHenshin[3],
                        setting5Percent: blueReflection.ratioSuikaHenshin[4],
                        setting6Percent: blueReflection.ratioSuikaHenshin[5]
                    )
                )
            )
            .tag(1)

            // 引き戻し区間のココロトープ移行回数\n(リプレイ)
            unitListSection95Ci(
                grafTitle: "引き戻し区間のココロトープ移行回数\n(リプレイ)",
                titleFont: .headline,
                grafView: AnyView(
                    unitChart95CiPercent(
                        currentCount: $blueReflection.kokoroReplayCountHit,
                        bigNumber: $blueReflection.kokoroReplayCountSum,
                        setting1Percent: blueReflection.ratioKokoroReplay[0],
                        setting2Percent: blueReflection.ratioKokoroReplay[1],
                        setting3Percent: blueReflection.ratioKokoroReplay[2],
                        setting4Percent: blueReflection.ratioKokoroReplay[3],
                        setting5Percent: blueReflection.ratioKokoroReplay[4],
                        setting6Percent: blueReflection.ratioKokoroReplay[5]
                    )
                )
            )
            .tag(2)

            // 引き戻し区間のココロトープ移行回数\n(🍉)
            unitListSection95Ci(
                grafTitle: "引き戻し区間のココロトープ移行回数\n(🍉)",
                titleFont: .headline,
                grafView: AnyView(
                    unitChart95CiPercent(
                        currentCount: $blueReflection.kokoroSuikaCountHit,
                        bigNumber: $blueReflection.kokoroSuikaCountSum,
                        setting1Percent: blueReflection.ratioKokoroSuika[0],
                        setting2Percent: blueReflection.ratioKokoroSuika[1],
                        setting3Percent: blueReflection.ratioKokoroSuika[2],
                        setting4Percent: blueReflection.ratioKokoroSuika[3],
                        setting5Percent: blueReflection.ratioKokoroSuika[4],
                        setting6Percent: blueReflection.ratioKokoroSuika[5]
                    )
                )
            )
            .tag(3)

            // AT引き戻し回数
            unitListSection95Ci(
                grafTitle: "AT引き戻し回数",
                grafView: AnyView(
                    unitChart95CiPercent(
                        currentCount: $blueReflection.hikimodoshiCountHit,
                        bigNumber: $blueReflection.hikimodoshiCountSum,
                        setting1Percent: blueReflection.ratioHikimodoshi[0],
                        setting2Percent: blueReflection.ratioHikimodoshi[1],
                        setting3Percent: blueReflection.ratioHikimodoshi[2],
                        setting4Percent: blueReflection.ratioHikimodoshi[3],
                        setting5Percent: blueReflection.ratioHikimodoshi[4],
                        setting6Percent: blueReflection.ratioHikimodoshi[5]
                    )
                )
            )
            .tag(4)

            // AT駆け抜け時の天国当選回数
            unitListSection95Ci(
                grafTitle: "AT駆け抜け時の天国当選回数",
                grafView: AnyView(
                    unitChart95CiPercent(
                        currentCount: $blueReflection.kakenukeCountHit,
                        bigNumber: $blueReflection.kakenukeCountSum,
                        setting1Percent: blueReflection.ratioKakenukeTengoku[0],
                        setting2Percent: blueReflection.ratioKakenukeTengoku[1],
                        setting3Percent: blueReflection.ratioKakenukeTengoku[2],
                        setting4Percent: blueReflection.ratioKakenukeTengoku[3],
                        setting5Percent: blueReflection.ratioKakenukeTengoku[4],
                        setting6Percent: blueReflection.ratioKakenukeTengoku[5]
                    )
                )
            )
            .tag(5)

            // AT初当り回数
            unitListSection95Ci(
                grafTitle: "AT初当り回数",
                grafView: AnyView(
                    unitChart95CiDenominate(
                        currentCount: $blueReflection.activeFirstHitCountAt,
                        bigNumber: $blueReflection.activeNormalGame,
                        setting1Denominate: blueReflection.ratioFirstHitAt[0],
                        setting2Denominate: blueReflection.ratioFirstHitAt[1],
                        setting3Denominate: blueReflection.ratioFirstHitAt[2],
                        setting4Denominate: blueReflection.ratioFirstHitAt[3],
                        setting5Denominate: blueReflection.ratioFirstHitAt[4],
                        setting6Denominate: blueReflection.ratioFirstHitAt[5]
                    )
                )
            )
            .tag(6)
        }
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: blueReflection.machineName,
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
    blueReflectionView95Ci(
        blueReflection: BlueReflection(),
    )
}
