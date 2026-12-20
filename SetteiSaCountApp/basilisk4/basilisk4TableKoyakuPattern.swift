//
//  basilisk4TableKoyakuPattern.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//
//  「滅」図柄は黒の楕円（unitReelBasilisk4Metsu）、「運」図柄は緑の楕円（unitReelBasilisk4Un）で表記。

import SwiftUI

struct basilisk4TableKoyakuPattern: View {
    var body: some View {
        VStack(spacing: 20) {
            // //// 1段目
            HStack(spacing: 15) {
                // 弱🍒
                unitReelPattern(
                    titleText: "弱🍒",
                    leftReel: unitReelColumn(
                        upper: unitReelBasilisk4Metsu(),
                        middle: unitReelText(textBody: "or", textFont: .title2),
                        lower: unitReelBasilisk4Metsu()
                    ),
                    centerReel: unitReelColumn(
                        upper: unitReelDefault(),
                        middle: unitReelBasilisk4Un(),
                        lower: unitReelDefault()
                    ),
                    rightReel: unitReelColumn(
                        upper: unitReelDefault(),
                        middle: unitReelBasilisk4Metsu(),
                        lower: unitReelDefault()
                    ),
                )
                // 強ベル
                unitReelPattern(
                    titleText: "強ベル",
                    leftReel: unitReelAny(),
                    centerReel: unitReelAny(),
                    rightReel: unitReelColumn(
                        upper: unitReelDefault(),
                        middle: unitReelDefault(),
                        lower: unitReelBasilisk4Metsu()
                    ),
                )
            }

            // //// 2段目
            HStack(spacing: 15) {
                // 強🍒①
                unitReelPattern(
                    titleText: "強🍒①",
                    leftReel: unitReelColumn(
                        upper: unitReelDefault(),
                        middle: unitReelBasilisk4Metsu(xmarkBool: true),
                        lower: unitReelDefault()
                    ),
                    centerReel: unitReelColumn(
                        upper: unitReelDefault(),
                        middle: unitReelBasilisk4Metsu(),
                        lower: unitReelDefault()
                    ),
                    rightReel: unitReelColumn(
                        upper: unitReelDefault(),
                        middle: unitReelBasilisk4Metsu(),
                        lower: unitReelDefault()
                    ),
                )
                // 強🍒②
                unitReelPattern(
                    titleText: "強🍒②",
                    leftReel: unitReelColumn(
                        upper: unitReelDefault(),
                        middle: unitReelBasilisk4Metsu(),
                        lower: unitReelDefault()
                    ),
                    centerReel: unitReelColumn(
                        upper: unitReelDefault(),
                        middle: unitReelBasilisk4Metsu(),
                        lower: unitReelDefault()
                    ),
                    rightReel: unitReelColumn(
                        upper: unitReelBasilisk4Metsu(),
                        middle: unitReelDefault(),
                        lower: unitReelDefault()
                    ),
                )
            }

            // //// 3段目
            HStack(spacing: 15) {
                // 巻物
                unitReelPattern(
                    titleText: "巻物",
                    leftReel: unitReelAny(),
                    centerReel: unitReelColumn(
                        upper: unitReelDefault(),
                        middle: unitReelBasilisk4Metsu(xmarkBool: true),
                        lower: unitReelDefault()
                    ),
                    rightReel: unitReelColumn(
                        upper: unitReelBasilisk4Metsu(),
                        middle: unitReelDefault(),
                        lower: unitReelDefault()
                    ),
                )
                unitReelSpacer()
            }

            // //// 4段目
            HStack(spacing: 15) {
                // ﾁｬﾝｽ目①
                unitReelPattern(
                    titleText: "ﾁｬﾝｽ目①",
                    leftReel: unitReelColumn(
                        upper: unitReelDefault(),
                        middle: unitReelBasilisk4Un(),
                        lower: unitReelDefault()
                    ),
                    centerReel: unitReelColumn(
                        upper: unitReelDefault(),
                        middle: unitReelBasilisk4Metsu(),
                        lower: unitReelDefault()
                    ),
                    rightReel: unitReelColumn(
                        upper: unitReelBasilisk4Metsu(),
                        middle: unitReelDefault(),
                        lower: unitReelDefault()
                    ),
                )
                // ﾁｬﾝｽ目②
                unitReelPattern(
                    titleText: "ﾁｬﾝｽ目②",
                    leftReel: unitReelColumn(
                        upper: unitReelDefault(),
                        middle: unitReelBasilisk4Un(),
                        lower: unitReelDefault()
                    ),
                    centerReel: unitReelColumn(
                        upper: unitReelDefault(),
                        middle: unitReelBasilisk4Metsu(),
                        lower: unitReelDefault()
                    ),
                    rightReel: unitReelColumn(
                        upper: unitReelBasilisk4Un(),
                        middle: unitReelDefault(),
                        lower: unitReelDefault()
                    ),
                )
            }
        }
    }
}


// //// 滅図柄（黒の楕円）
struct unitReelBasilisk4Metsu: View {
    let ellipsePadding: CGFloat = 5
    var xmarkBool: Bool = false
    var xmarkColor: Color = .red
    var body: some View {
        unitReelDefault()
            .overlay {
                Ellipse()
                    .padding(self.ellipsePadding)
                    .foregroundStyle(Color(red: 0.20, green: 0.12, blue: 0.12))
                Text("滅")
                    .foregroundStyle(Color(red: 0.95, green: 0.80, blue: 0.35))
                    .fontWeight(.bold)
                    .font(.title3)
                if self.xmarkBool {
                    Image(systemName: "xmark")
                        .resizable()
                        .padding(5)
                        .foregroundStyle(self.xmarkColor)
                }
            }
    }
}

// //// 運図柄（緑の楕円）
struct unitReelBasilisk4Un: View {
    let ellipsePadding: CGFloat = 5
    var xmarkBool: Bool = false
    var xmarkColor: Color = .red
    var body: some View {
        unitReelDefault()
            .overlay {
                Ellipse()
                    .padding(self.ellipsePadding)
                    .foregroundStyle(Color(red: 0.10, green: 0.50, blue: 0.48))
                Text("運")
                    .foregroundStyle(Color.white)
                    .fontWeight(.bold)
                    .font(.title3)
                if self.xmarkBool {
                    Image(systemName: "xmark")
                        .resizable()
                        .padding(5)
                        .foregroundStyle(self.xmarkColor)
                }
            }
    }
}

#Preview {
    ScrollView {
        basilisk4TableKoyakuPattern()
    }
    .padding(.horizontal)
}
