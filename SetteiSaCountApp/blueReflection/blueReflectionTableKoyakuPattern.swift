//
//  blueReflectionTableKoyakuPattern.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//
//  ※DMMぱちタウンのレア役停止例より。

import SwiftUI

struct blueReflectionTableKoyakuPattern: View {
    var body: some View {
        VStack(spacing: 20) {
            VStack(alignment: .leading) {
                Text("・チェリーは非搭載")
                Text("・レア役の払い出しはすべてリプレイ")
                Text("・BREAK!目は中押しナビ発生時のみ有効")
            }
            .foregroundStyle(Color.secondary)
            .font(.footnote)
            .frame(maxWidth: .infinity, alignment: .leading)

            // //// スイカ
            VStack(spacing: 7) {
                unitReelLongTitle(titleText: "スイカ")
                HStack(spacing: 15) {
                    // 右下がり
                    unitReelPattern(
                        leftReel: unitReelColumn(
                            upper: unitReelText(textBody: "🍉"),
                            middle: unitReelDefault(),
                            lower: unitReelDefault()
                        ),
                        centerReel: unitReelColumn(
                            upper: unitReelDefault(),
                            middle: unitReelText(textBody: "🍉"),
                            lower: unitReelDefault()
                        ),
                        rightReel: unitReelColumn(
                            upper: unitReelDefault(),
                            middle: unitReelDefault(),
                            lower: unitReelText(textBody: "🍉")
                        ),
                    )
                    // 右上がり
                    unitReelPattern(
                        leftReel: unitReelColumn(
                            upper: unitReelDefault(),
                            middle: unitReelDefault(),
                            lower: unitReelText(textBody: "🍉")
                        ),
                        centerReel: unitReelColumn(
                            upper: unitReelDefault(),
                            middle: unitReelText(textBody: "🍉"),
                            lower: unitReelDefault()
                        ),
                        rightReel: unitReelColumn(
                            upper: unitReelText(textBody: "🍉"),
                            middle: unitReelDefault(),
                            lower: unitReelDefault()
                        ),
                    )
                }
            }

            // //// チャンス目
            VStack(spacing: 7) {
                unitReelLongTitle(titleText: "チャンス目")
                VStack(spacing: 15) {
                    // スイカの山型・V字
                    HStack(spacing: 15) {
                        unitReelPattern(
                            leftReel: unitReelColumn(
                                upper: unitReelDefault(),
                                middle: unitReelDefault(),
                                lower: unitReelText(textBody: "🍉")
                            ),
                            centerReel: unitReelColumn(
                                upper: unitReelDefault(),
                                middle: unitReelText(textBody: "🍉"),
                                lower: unitReelDefault()
                            ),
                            rightReel: unitReelColumn(
                                upper: unitReelDefault(),
                                middle: unitReelDefault(),
                                lower: unitReelText(textBody: "🍉")
                            ),
                        )
                        unitReelPattern(
                            leftReel: unitReelColumn(
                                upper: unitReelText(textBody: "🍉"),
                                middle: unitReelDefault(),
                                lower: unitReelDefault()
                            ),
                            centerReel: unitReelColumn(
                                upper: unitReelDefault(),
                                middle: unitReelText(textBody: "🍉"),
                                lower: unitReelDefault()
                            ),
                            rightReel: unitReelColumn(
                                upper: unitReelText(textBody: "🍉"),
                                middle: unitReelDefault(),
                                lower: unitReelDefault()
                            ),
                        )
                    }
                    // ベルの山型・V字
                    HStack(spacing: 15) {
                        unitReelPattern(
                            leftReel: unitReelColumn(
                                upper: unitReelDefault(),
                                middle: unitReelDefault(),
                                lower: unitReelText(textBody: "🔔")
                            ),
                            centerReel: unitReelColumn(
                                upper: unitReelDefault(),
                                middle: unitReelText(textBody: "🔔"),
                                lower: unitReelDefault()
                            ),
                            rightReel: unitReelColumn(
                                upper: unitReelDefault(),
                                middle: unitReelDefault(),
                                lower: unitReelText(textBody: "🔔")
                            ),
                        )
                        unitReelPattern(
                            leftReel: unitReelColumn(
                                upper: unitReelText(textBody: "🔔"),
                                middle: unitReelDefault(),
                                lower: unitReelDefault()
                            ),
                            centerReel: unitReelColumn(
                                upper: unitReelDefault(),
                                middle: unitReelText(textBody: "🔔"),
                                lower: unitReelDefault()
                            ),
                            rightReel: unitReelColumn(
                                upper: unitReelText(textBody: "🔔"),
                                middle: unitReelDefault(),
                                lower: unitReelDefault()
                            ),
                        )
                    }
                    // リプレイのダブル揃い
                    HStack(spacing: 15) {
                        unitReelPattern(
                            leftReel: unitReelColumn(
                                upper: unitReelReplay(),
                                middle: unitReelReplay(),
                                lower: unitReelDefault()
                            ),
                            centerReel: unitReelColumn(
                                upper: unitReelDefault(),
                                middle: unitReelReplay(),
                                lower: unitReelDefault()
                            ),
                            rightReel: unitReelColumn(
                                upper: unitReelDefault(),
                                middle: unitReelReplay(),
                                lower: unitReelReplay()
                            ),
                        )
                        unitReelPattern(
                            leftReel: unitReelColumn(
                                upper: unitReelDefault(),
                                middle: unitReelReplay(),
                                lower: unitReelReplay()
                            ),
                            centerReel: unitReelColumn(
                                upper: unitReelDefault(),
                                middle: unitReelReplay(),
                                lower: unitReelDefault()
                            ),
                            rightReel: unitReelColumn(
                                upper: unitReelReplay(),
                                middle: unitReelReplay(),
                                lower: unitReelDefault()
                            ),
                        )
                    }
                }
            }

            // //// BREAK!目
            VStack(spacing: 7) {
                unitReelLongTitle(titleText: "BREAK!目（中押し）")
                HStack(spacing: 15) {
                    // 青7・リプレイ・青7
                    unitReelPattern(
                        leftReel: unitReelAny(),
                        centerReel: unitReelColumn(
                            upper: unitReelText(textBody: "7", textColor: .blue),
                            middle: unitReelReplay(),
                            lower: unitReelText(textBody: "7", textColor: .blue)
                        ),
                        rightReel: unitReelAny(),
                    )
                    // BAR・リプレイ・BAR
                    unitReelPattern(
                        leftReel: unitReelAny(),
                        centerReel: unitReelColumn(
                            upper: unitReelBar(),
                            middle: unitReelReplay(),
                            lower: unitReelBar()
                        ),
                        rightReel: unitReelAny(),
                    )
                }
            }
        }
    }
}

#Preview {
    blueReflectionTableKoyakuPattern()
        .padding(.horizontal)
}
