//
//  zegapainTableKoyakuPattern.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//
//  ※DMMぱちタウンの左リールBAR狙い時の停止例より。
//  リプレイは unitReelReplay、ベルは🔔、チェリーは🍒、スイカは🍉、BARは unitReelBar、
//  ゼーガ目の右リール図柄は黄緑の楕円（unitReelZegapainZega）で表記。

import SwiftUI

struct zegapainTableKoyakuPattern: View {
    var body: some View {
        VStack(spacing: 20) {
            // //// 1段目
            HStack(spacing: 15) {
                // 弱チェリー（右リール中段ベル）
                unitReelPattern(
                    titleText: "弱🍒",
                    leftReel: unitReelColumn(
                        upper: unitReelReplay(),
                        middle: unitReelBar(),
                        lower: unitReelText(textBody: "🍒")
                    ),
                    centerReel: unitReelAny(),
                    rightReel: unitReelColumn(
                        upper: unitReelDefault(),
                        middle: unitReelText(textBody: "🔔"),
                        lower: unitReelDefault()
                    ),
                )
                // 強チェリー（右リール中段ベル以外）
                unitReelPattern(
                    titleText: "強🍒",
                    leftReel: unitReelColumn(
                        upper: unitReelReplay(),
                        middle: unitReelBar(),
                        lower: unitReelText(textBody: "🍒")
                    ),
                    centerReel: unitReelAny(),
                    rightReel: unitReelColumn(
                        upper: unitReelDefault(),
                        middle: unitReelText(textBody: "🔔", xmarkBool: true),
                        lower: unitReelDefault()
                    ),
                )
            }

            // //// 2段目
            VStack {
                HStack(spacing: 15) {
                    // スイカ（右下がりにスイカ）
                    unitReelPattern(
                        titleText: "🍉",
                        leftReel: unitReelColumn(
                            upper: unitReelText(textBody: "🍉"),
                            middle: unitReelText(textBody: "🔔"),
                            lower: unitReelReplay()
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
                    // チャンス目（中段スイカ→右上段スイカ）
                    unitReelPattern(
                        titleText: "チャンス目",
                        leftReel: unitReelColumn(
                            upper: unitReelText(textBody: "🍉"),
                            middle: unitReelText(textBody: "🔔"),
                            lower: unitReelReplay()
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
                Text("※ 右リールは青7でも可")
                    .foregroundStyle(Color.secondary)
                    .font(.caption)
            }

            // //// 3段目
            HStack(spacing: 15) {
                // ゼーガ目A
                unitReelPattern(
                    titleText: "ゼーガ目A",
                    leftReel: unitReelColumn(
                        upper: unitReelText(textBody: "🔔"),
                        middle: unitReelReplay(),
                        lower: unitReelBar()
                    ),
                    centerReel: unitReelColumn(
                        upper: unitReelDefault(),
                        middle: unitReelReplay(),
                        lower: unitReelDefault()
                    ),
                    rightReel: unitReelColumn(
                        upper: unitReelDefault(),
                        middle: unitReelZegapainZega(),
                        lower: unitReelDefault()
                    ),
                )
                // ゼーガ目B
                unitReelPattern(
                    titleText: "ゼーガ目B",
                    leftReel: unitReelColumn(
                        upper: unitReelText(textBody: "🔔"),
                        middle: unitReelReplay(),
                        lower: unitReelBar()
                    ),
                    centerReel: unitReelColumn(
                        upper: unitReelDefault(),
                        middle: unitReelText(textBody: "🔔"),
                        lower: unitReelDefault()
                    ),
                    rightReel: unitReelColumn(
                        upper: unitReelDefault(),
                        middle: unitReelDefault(),
                        lower: unitReelZegapainZega()
                    ),
                )
            }

            // //// 4段目
            HStack(spacing: 15) {
                // ゼーガ目C
                unitReelPattern(
                    titleText: "ゼーガ目C",
                    leftReel: unitReelColumn(
                        upper: unitReelText(textBody: "🔔"),
                        middle: unitReelReplay(),
                        lower: unitReelBar()
                    ),
                    centerReel: unitReelColumn(
                        upper: unitReelText(textBody: "🔔"),
                        middle: unitReelDefault(),
                        lower: unitReelDefault()
                    ),
                    rightReel: unitReelColumn(
                        upper: unitReelZegapainZega(),
                        middle: unitReelDefault(),
                        lower: unitReelDefault()
                    ),
                )
                // ゼーガ目D
                unitReelPattern(
                    titleText: "ゼーガ目D",
                    leftReel: unitReelColumn(
                        upper: unitReelText(textBody: "🔔"),
                        middle: unitReelReplay(),
                        lower: unitReelBar()
                    ),
                    centerReel: unitReelColumn(
                        upper: unitReelText(textBody: "🍒"),
                        middle: unitReelDefault(),
                        lower: unitReelDefault()
                    ),
                    rightReel: unitReelColumn(
                        upper: unitReelZegapainZega(),
                        middle: unitReelDefault(),
                        lower: unitReelDefault()
                    ),
                )
            }

            // //// 5段目
            HStack(spacing: 15) {
                // 是我チェリー（右下がりにBAR）
                unitReelPattern(
                    titleText: "是我🍒",
                    leftReel: unitReelColumn(
                        upper: unitReelBar(),
                        middle: unitReelText(textBody: "🍒"),
                        lower: unitReelText(textBody: "🍉")
                    ),
                    centerReel: unitReelColumn(
                        upper: unitReelDefault(),
                        middle: unitReelBar(),
                        lower: unitReelDefault()
                    ),
                    rightReel: unitReelColumn(
                        upper: unitReelDefault(),
                        middle: unitReelDefault(),
                        lower: unitReelBar()
                    ),
                )
                unitReelSpacer()
            }
        }
    }
}


// //// ゼーガ目の右リール図柄（黄緑の楕円）
struct unitReelZegapainZega: View {
    let ellipsePadding: CGFloat = 7
    var body: some View {
        unitReelDefault()
            .overlay {
                Ellipse()
                    .padding(self.ellipsePadding)
                    // 反時計回りに少し傾ける
                    .rotationEffect(.degrees(-20))
                    .foregroundStyle(Color(red: 0.395, green: 0.668, blue: 0.598))
            }
    }
}

#Preview {
    zegapainTableKoyakuPattern()
        .padding(.horizontal)
}
