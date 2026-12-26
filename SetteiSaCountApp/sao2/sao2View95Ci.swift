//
//  sao2View95Ci.swift
//  SetteiSaCountApp
//
//  Created by 横田徹 on 2026/05/30.
//

import SwiftUI

struct sao2View95Ci: View {
    @ObservedObject var sao2: Sao2
    @State var selection = 1
    @State var isShow95CiExplain = false
    
    var body: some View {
        TabView(selection: self.$selection) {
            // 低確スイカからのシューティングチャージ当選回数
            unitListSection95Ci(
                grafTitle: "低確 🍉\nシューティングチャージ当選回数",
                titleFont: .title2,
                grafView: AnyView(
                    unitChart95CiPercent(
                        currentCount: $sao2.lowSuikaCountShootingHit,
                        bigNumber: $sao2.lowSuikaCount,
                        setting1Percent: sao2.ratioLowSuikaShooting[0],
                        setting2Percent: sao2.ratioLowSuikaShooting[1],
                        setting3Percent: sao2.ratioLowSuikaShooting[2],
                        setting4Percent: sao2.ratioLowSuikaShooting[3],
                        setting5Percent: sao2.ratioLowSuikaShooting[4],
                        setting6Percent: sao2.ratioLowSuikaShooting[5]
                    )
                )
            )
            .tag(1)
            
            // 低確強チェリーからのCZ当選回数
            unitListSection95Ci(
                grafTitle: "低確 強🍒\nCZ当選回数",
                titleFont: .title2,
                grafView: AnyView(
                    unitChart95CiPercent(
                        currentCount: $sao2.kyoCherryCountCzHit,
                        bigNumber: $sao2.kyoCherryCount,
                        setting1Percent: sao2.ratioKyoCherryCz[0],
                        setting2Percent: sao2.ratioKyoCherryCz[1],
                        setting3Percent: sao2.ratioKyoCherryCz[2],
                        setting4Percent: sao2.ratioKyoCherryCz[3],
                        setting5Percent: sao2.ratioKyoCherryCz[4],
                        setting6Percent: sao2.ratioKyoCherryCz[5]
                    )
                )
            )
            .tag(2)
            
            // 高確　強チェリーからのCZ当選回数
            unitListSection95Ci(
                grafTitle: "高確 強🍒\nCZ当選回数",
                titleFont: .title2,
                grafView: AnyView(
                    unitChart95CiPercent(
                        currentCount: $sao2.highKyoCherryCountCzHit,
                        bigNumber: $sao2.highKyoCherryCount,
                        setting1Percent: sao2.ratioHighKyoCherryCz[0],
                        setting2Percent: sao2.ratioHighKyoCherryCz[1],
                        setting3Percent: sao2.ratioHighKyoCherryCz[2],
                        setting4Percent: sao2.ratioHighKyoCherryCz[3],
                        setting5Percent: sao2.ratioHighKyoCherryCz[4],
                        setting6Percent: sao2.ratioHighKyoCherryCz[5]
                    )
                )
            )
            .tag(3)

            // CZ失敗時のアイテム獲得回数
            unitListSection95Ci(
                grafTitle: "CZ失敗時\nアイテム獲得回数",
                titleFont: .title2,
                grafView: AnyView(
                    unitChart95CiPercent(
                        currentCount: $sao2.czItemCountHit,
                        bigNumber: $sao2.czItemCountSum,
                        setting1Percent: sao2.ratioCzItemGet[0],
                        setting2Percent: sao2.ratioCzItemGet[1],
                        setting3Percent: sao2.ratioCzItemGet[2],
                        setting4Percent: sao2.ratioCzItemGet[3],
                        setting5Percent: sao2.ratioCzItemGet[4],
                        setting6Percent: sao2.ratioCzItemGet[5]
                    )
                )
            )
            .tag(4)

            // CZ失敗時の決闘突入回数
            unitListSection95Ci(
                grafTitle: "CZ失敗時\n曠野の決闘 突入回数",
                titleFont: .title2,
                grafView: AnyView(
                    unitChart95CiPercent(
                        currentCount: $sao2.czKettouCountHit,
                        bigNumber: $sao2.czKettouCountSum,
                        setting1Percent: sao2.ratioCzKettouGet[0],
                        setting2Percent: sao2.ratioCzKettouGet[1],
                        setting3Percent: sao2.ratioCzKettouGet[2],
                        setting4Percent: sao2.ratioCzKettouGet[3],
                        setting5Percent: sao2.ratioCzKettouGet[4],
                        setting6Percent: sao2.ratioCzKettouGet[5]
                    )
                )
            )
            .tag(5)
            // CZ初当り回数
            unitListSection95Ci(
                grafTitle: "CZ初当り回数",
                grafView: AnyView(
                    unitChart95CiDenominate(
                        currentCount: $sao2.firstHitCountCz,
                        bigNumber: $sao2.normalGame,
                        setting1Denominate: sao2.ratioFirstHitCz[0],
                        setting2Denominate: sao2.ratioFirstHitCz[1],
                        setting3Denominate: sao2.ratioFirstHitCz[2],
                        setting4Denominate: sao2.ratioFirstHitCz[3],
                        setting5Denominate: sao2.ratioFirstHitCz[4],
                        setting6Denominate: sao2.ratioFirstHitCz[5]
                    )
                )
            )
            .tag(6)
            
            // AT初当り回数
            unitListSection95Ci(
                grafTitle: "AT初当り回数",
                grafView: AnyView(
                    unitChart95CiDenominate(
                        currentCount: $sao2.firstHitCountAt,
                        bigNumber: $sao2.normalGame,
                        setting1Denominate: sao2.ratioFirstHitAt[0],
                        setting2Denominate: sao2.ratioFirstHitAt[1],
                        setting3Denominate: sao2.ratioFirstHitAt[2],
                        setting4Denominate: sao2.ratioFirstHitAt[3],
                        setting5Denominate: sao2.ratioFirstHitAt[4],
                        setting6Denominate: sao2.ratioFirstHitAt[5]
                    )
                )
            )
            .tag(7)

            // AT開始時のステージ
            unitListSection95Ci(
                grafTitle: "AT開始時\n荒野ステージの回数",
                grafView: AnyView(
                    unitChart95CiPercent(
                        currentCount: $sao2.startStageCountHit,
                        bigNumber: $sao2.startStageCountSum,
                        setting1Percent: sao2.ratioStartStageKouya[0],
                        setting2Percent: sao2.ratioStartStageKouya[1],
                        setting3Percent: sao2.ratioStartStageKouya[2],
                        setting4Percent: sao2.ratioStartStageKouya[3],
                        setting5Percent: sao2.ratioStartStageKouya[4],
                        setting6Percent: sao2.ratioStartStageKouya[5]
                    )
                )
            )
            .tag(8)
            
            // 強チャンス目B確率
            unitListSection95Ci(
                grafTitle: "強チャンス目B回数",
                grafView: AnyView(
                    unitChart95CiDenominate(
                        currentCount: $sao2.kyoChanceBCount,
                        bigNumber: $sao2.gameNumberPlay,
                        setting1Denominate: sao2.ratioKyoChanceB[0],
                        setting2Denominate: sao2.ratioKyoChanceB[1],
                        setting3Denominate: sao2.ratioKyoChanceB[2],
                        setting4Denominate: sao2.ratioKyoChanceB[3],
                        setting5Denominate: sao2.ratioKyoChanceB[4],
                        setting6Denominate: sao2.ratioKyoChanceB[5]
                    )
                )
            )
            .tag(9)

            // キリトモード移行率
            unitListSection95Ci(
                grafTitle: "キリトモード移行回数",
                grafView: AnyView(
                    unitChart95CiPercent(
                        currentCount: $sao2.ggoKiritoCountHit,
                        bigNumber: $sao2.ggoKiritoCountSum,
                        setting1Percent: sao2.ratioGgoKirito[0],
                        setting2Percent: sao2.ratioGgoKirito[1],
                        setting3Percent: sao2.ratioGgoKirito[2],
                        setting4Percent: sao2.ratioGgoKirito[3],
                        setting5Percent: sao2.ratioGgoKirito[4],
                        setting6Percent: sao2.ratioGgoKirito[5]
                    )
                )
            )
            .tag(10)

            // AT終了時のセット継続率
            unitListSection95Ci(
                grafTitle: "AT終了時のセット継続回数",
                titleFont: .title2,
                grafView: AnyView(
                    unitChart95CiPercent(
                        currentCount: $sao2.atSetContinueCountHit,
                        bigNumber: $sao2.atSetContinueCountSum,
                        setting1Percent: sao2.ratioAtSetContinue[0],
                        setting2Percent: sao2.ratioAtSetContinue[1],
                        setting3Percent: sao2.ratioAtSetContinue[2],
                        setting4Percent: sao2.ratioAtSetContinue[3],
                        setting5Percent: sao2.ratioAtSetContinue[4],
                        setting6Percent: sao2.ratioAtSetContinue[5]
                    )
                )
            )
            .tag(11)

            // 前半パートでの逆転当選
            unitListSection95Ci(
                grafTitle: "CZ前半パートでの\n逆転当選回数",
                grafView: AnyView(
                    unitChart95CiPercent(
                        currentCount: $sao2.czGyakutenCountHit,
                        bigNumber: $sao2.czGyakutenCountSum,
                        setting1Percent: sao2.ratioCzGyakuten[0],
                        setting2Percent: sao2.ratioCzGyakuten[1],
                        setting3Percent: sao2.ratioCzGyakuten[2],
                        setting4Percent: sao2.ratioCzGyakuten[3],
                        setting5Percent: sao2.ratioCzGyakuten[4],
                        setting6Percent: sao2.ratioCzGyakuten[5]
                    )
                )
            )
            .tag(12)

            // 規定ゲーム数の短縮抽選
            unitListSection95Ci(
                grafTitle: "AT終了後\n350G当選回数",
                grafView: AnyView(
                    unitChart95CiPercent(
                        currentCount: $sao2.tanshukuCountHit,
                        bigNumber: $sao2.tanshukuCountSum,
                        setting1Percent: sao2.ratioTanshuku[0],
                        setting2Percent: sao2.ratioTanshuku[1],
                        setting3Percent: sao2.ratioTanshuku[2],
                        setting4Percent: sao2.ratioTanshuku[3],
                        setting5Percent: sao2.ratioTanshuku[4],
                        setting6Percent: sao2.ratioTanshuku[5]
                    )
                )
            )
            .tag(13)

            // 絶剣の選択率
            unitListSection95Ci(
                grafTitle: "絶剣の選択回数",
                grafView: AnyView(
                    unitChart95CiPercent(
                        currentCount: $sao2.zekkenCountHit,
                        bigNumber: $sao2.zekkenCountSum,
                        setting1Percent: sao2.ratioZekken[0],
                        setting2Percent: sao2.ratioZekken[1],
                        setting3Percent: sao2.ratioZekken[2],
                        setting4Percent: sao2.ratioZekken[3],
                        setting5Percent: sao2.ratioZekken[4],
                        setting6Percent: sao2.ratioZekken[5]
                    )
                )
            )
            .tag(14)

            // デスガン選択率
            unitListSection95Ci(
                grafTitle: "デスガン選択回数",
                grafView: AnyView(
                    unitChart95CiPercent(
                        currentCount: $sao2.deathGunCountHit,
                        bigNumber: $sao2.deathGunCountSum,
                        setting1Percent: sao2.ratioDeathGun[0],
                        setting2Percent: sao2.ratioDeathGun[1],
                        setting3Percent: sao2.ratioDeathGun[2],
                        setting4Percent: sao2.ratioDeathGun[3],
                        setting5Percent: sao2.ratioDeathGun[4],
                        setting6Percent: sao2.ratioDeathGun[5]
                    )
                )
            )
            .tag(15)
            
//            // 炎炎ループ初当り回数
//            unitListSection95Ci(
//                grafTitle: "炎炎ループ初当り回数",
//                grafView: AnyView(
//                    unitChart95CiDenominate(
//                        currentCount: $sao2.firstHitCountLoop,
//                        bigNumber: $sao2.normalGame,
//                        setting1Denominate: sao2.ratioFirstHitLoop[0],
//                        setting2Denominate: sao2.ratioFirstHitLoop[1],
//                        setting3Denominate: sao2.ratioFirstHitLoop[2],
//                        setting4Denominate: sao2.ratioFirstHitLoop[3],
//                        setting5Denominate: sao2.ratioFirstHitLoop[4],
//                        setting6Denominate: sao2.ratioFirstHitLoop[5]
//                    )
//                )
//            )
//            .tag(2)
//
//
            // Z-ZONE昇格回数
//            unitListSection95Ci(
//                grafTitle: "Z-ZONE昇格回数",
//                grafView: AnyView(
//                    unitChart95CiPercent(
//                        currentCount: $sao2.riseZzoneCount,
//                        bigNumber: $sao2.firstHitCountAt,
//                        setting1Percent: sao2.ratioRiseZzone[0],
//                        setting2Percent: sao2.ratioRiseZzone[1],
//                        setting3Percent: sao2.ratioRiseZzone[2],
//                        setting4Percent: sao2.ratioRiseZzone[3],
//                        setting5Percent: sao2.ratioRiseZzone[4],
//                        setting6Percent: sao2.ratioRiseZzone[5]
//                    )
//                )
//            )
//            .tag(4)
        }
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: sao2.machineName,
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
    sao2View95Ci(
        sao2: Sao2(),
    )
}
