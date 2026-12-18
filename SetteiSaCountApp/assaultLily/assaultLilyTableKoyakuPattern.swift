//
//  assaultLilyTableKoyakuPattern.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//
//  ※DMMぱちタウンのレア役停止例より。
//  梨璃図柄はピンクの楕円（unitReelAssaultLilyRiri）、夢結図柄は青の楕円（unitReelAssaultLilyYuyu）で表記。

import SwiftUI

struct assaultLilyTableKoyakuPattern: View {
    var body: some View {
        VStack(spacing: 20) {
            Text("・図柄が枠内に停止すれば成立（ベル揃い時を除く）")
                .foregroundStyle(Color.secondary)
                .font(.footnote)
                .frame(maxWidth: .infinity, alignment: .leading)

            // //// 1段目
            VStack(spacing: 7) {
                unitReelLongTitle(titleText: "弱梨璃")
                VStack {
                    HStack(spacing: 15) {
                        // 弱梨璃役（左リール梨璃）
                        unitReelPattern(
                            leftReel: unitReelColumn(
                                upper: unitReelDefault(),
                                middle: unitReelAssaultLilyRiri(),
                                lower: unitReelDefault()
                            ),
                            centerReel: unitReelAny(),
                            rightReel: unitReelAny(),
                        )
                        // 弱梨璃役（右リール梨璃）
                        unitReelPattern(
                            leftReel: unitReelAny(),
                            centerReel: unitReelAny(),
                            rightReel: unitReelColumn(
                                upper: unitReelDefault(),
                                middle: unitReelAssaultLilyRiri(),
                                lower: unitReelDefault()
                            ),
                        )
                    }
                }
            }

            // //// 2段目
            HStack(spacing: 15) {
                // 強梨璃役
                unitReelPattern(
                    titleText: "強梨璃",
                    leftReel: unitReelColumn(
                        upper: unitReelDefault(),
                        middle: unitReelAssaultLilyRiri(),
                        lower: unitReelDefault()
                    ),
                    centerReel: unitReelAny(),
                    rightReel: unitReelColumn(
                        upper: unitReelDefault(),
                        middle: unitReelAssaultLilyRiri(),
                        lower: unitReelDefault()
                    ),
                )
                unitReelSpacer()
            }

            // //// 3段目
            VStack(spacing: 7) {
                unitReelLongTitle(titleText: "弱夢結")
                VStack {
                    HStack(spacing: 15) {
                        // 弱夢結役（中リール夢結）
                        unitReelPattern(
                            leftReel: unitReelAny(),
                            centerReel: unitReelColumn(
                                upper: unitReelDefault(),
                                middle: unitReelAssaultLilyYuyu(),
                                lower: unitReelDefault()
                            ),
                            rightReel: unitReelAny(),
                        )
                        // 弱夢結役（右リール夢結）
                        unitReelPattern(
                            leftReel: unitReelAny(),
                            centerReel: unitReelAny(),
                            rightReel: unitReelColumn(
                                upper: unitReelDefault(),
                                middle: unitReelAssaultLilyYuyu(),
                                lower: unitReelDefault()
                            ),
                        )
                    }
                }
            }

            // //// 4段目
            HStack(spacing: 15) {
                // 強夢結役
                unitReelPattern(
                    titleText: "強夢結",
                    leftReel: unitReelAny(),
                    centerReel: unitReelColumn(
                        upper: unitReelDefault(),
                        middle: unitReelAssaultLilyYuyu(),
                        lower: unitReelDefault()
                    ),
                    rightReel: unitReelColumn(
                        upper: unitReelDefault(),
                        middle: unitReelAssaultLilyYuyu(),
                        lower: unitReelDefault()
                    ),
                )
                unitReelSpacer()
            }

            // //// 5段目
            VStack(spacing: 7) {
                unitReelLongTitle(titleText: "SE役")
                VStack {
                    HStack(spacing: 15) {
                        // SE役1
                        unitReelPattern(
                            leftReel: unitReelColumn(
                                upper: unitReelDefault(),
                                middle: unitReelAssaultLilyRiri(),
                                lower: unitReelDefault()
                            ),
                            centerReel: unitReelAny(),
                            rightReel: unitReelColumn(
                                upper: unitReelDefault(),
                                middle: unitReelAssaultLilyYuyu(),
                                lower: unitReelDefault()
                            ),
                        )
                        // SE役2
                        unitReelPattern(
                            leftReel: unitReelColumn(
                                upper: unitReelDefault(),
                                middle: unitReelAssaultLilyRiri(),
                                lower: unitReelDefault()
                            ),
                            centerReel: unitReelColumn(
                                upper: unitReelDefault(),
                                middle: unitReelAssaultLilyYuyu(),
                                lower: unitReelDefault()
                            ),
                            rightReel: unitReelAny(),
                        )
                    }
                    
                    HStack(spacing: 15) {
                        // SE役3
                        unitReelPattern(
                            leftReel: unitReelAny(),
                            centerReel: unitReelColumn(
                                upper: unitReelDefault(),
                                middle: unitReelAssaultLilyYuyu(),
                                lower: unitReelDefault()
                            ),
                            rightReel: unitReelColumn(
                                upper: unitReelDefault(),
                                middle: unitReelAssaultLilyRiri(),
                                lower: unitReelDefault()
                            ),
                        )
                        // SE役4（右リール梨璃・夢結）
                        unitReelPattern(
                            leftReel: unitReelAny(),
                            centerReel: unitReelAny(),
                            rightReel: unitReelColumn(
                                upper: unitReelAssaultLilyRiri(),
                                middle: unitReelAssaultLilyYuyu(),
                                lower: unitReelDefault()
                            ),
                        )
                    }
                }
            }

            // //// 7段目
            HStack(spacing: 15) {
                // SP役
                unitReelPattern(
                    titleText: "SP役",
                    leftReel: unitReelColumn(
                        upper: unitReelDefault(),
                        middle: unitReelAssaultLilyRiri(),
                        lower: unitReelDefault()
                    ),
                    centerReel: unitReelColumn(
                        upper: unitReelDefault(),
                        middle: unitReelAssaultLilyYuyu(),
                        lower: unitReelDefault()
                    ),
                    rightReel: unitReelColumn(
                        upper: unitReelAssaultLilyRiri(),
                        middle: unitReelAssaultLilyYuyu(),
                        lower: unitReelDefault()
                    ),
                )
                unitReelSpacer()
            }
        }
    }
}


// //// 梨璃図柄（ピンクの楕円）
struct unitReelAssaultLilyRiri: View {
    let ellipsePadding: CGFloat = 7
    var body: some View {
        unitReelDefault()
            .overlay {
                Ellipse()
                    .padding(self.ellipsePadding)
                    .foregroundStyle(Color(red: 0.93, green: 0.45, blue: 0.65))
            }
    }
}

// //// 夢結図柄（青の楕円）
struct unitReelAssaultLilyYuyu: View {
    let ellipsePadding: CGFloat = 7
    var body: some View {
        unitReelDefault()
            .overlay {
                Ellipse()
                    .padding(self.ellipsePadding)
                    .foregroundStyle(Color(red: 0.30, green: 0.45, blue: 0.85))
            }
    }
}

#Preview {
    ScrollView {
        assaultLilyTableKoyakuPattern()
    }
        .padding(.horizontal)
}
