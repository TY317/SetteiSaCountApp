//
//  streetFighter6TableMode.swift
//  SetteiSaCountApp
//
//  Created by 横田徹 on 2026/10/11.
//

import SwiftUI

struct streetFighter6TableMode: View {
    var body: some View {
        VStack(spacing: 20) {
            VStack(alignment: .leading) {
                Text("・4種類のモードでFB当選までの規定ゲーム数を管理")
                Text("・天井ゲーム数は実ゲーム数ではなく、加算も含めた液晶表示")
            }
            // モードの特徴
            HStack(spacing: 0) {
                unitTableString(
                    columTitle: "モード",
                    stringList: [
                        "通常A",
                        "通常B",
                        "通常C",
                        "天国",
                    ],
                    maxWidth: 80,
                )
                unitTableString(
                    columTitle: "天井",
                    stringList: [
                        "1000G",
                        "900G",
                        "800G",
                        "200G",
                    ],
                    maxWidth: 80,
                )
                unitTableString(
                    columTitle: "特徴",
                    stringList: [
                        "次回は通常B以上濃厚",
                        "次回は通常C以上に期待",
                        "次回天国に期待",
                        "早いFB当選濃厚",
                    ],
                    maxWidth: 250,
                )
            }
            // 規定ゲーム数ごとの期待度
            HStack(spacing: 0) {
                unitTableGameIndex(gameList: [100,200,300,400,500,600,700,800,900,1000])
                unitTableString(
                    columTitle: "通常A",
                    stringList: [
                        "-",
                        "△",
                        "△",
                        "◯",
                        "△",
                        "◎",
                        "△",
                        "◎",
                        "△",
                        "天井",
                    ]
                )
                unitTableString(
                    columTitle: "通常B",
                    stringList: [
                        "-",
                        "△",
                        "◯",
                        "△",
                        "◎",
                        "△",
                        "◎",
                        "△",
                        "天井",
                        "grayOut",
                    ]
                )
                unitTableString(
                    columTitle: "通常C",
                    stringList: [
                        "-",
                        "◯",
                        "△",
                        "◎",
                        "△",
                        "◎",
                        "△",
                        "天井",
                        "grayOut",
                        "grayOut",
                    ]
                )
                unitTableString(
                    columTitle: "天国",
                    stringList: [
                        "◯",
                        "天井",
                        "grayOut",
                        "grayOut",
                        "grayOut",
                        "grayOut",
                        "grayOut",
                        "grayOut",
                        "grayOut",
                        "grayOut",
                    ]
                )
            }
        }
    }
}

#Preview {
    streetFighter6TableMode()
        .padding(.horizontal)
}


// モード移行率（前回モード別・設定変更時をセグメントピッカーで切り替え）
struct streetFighter6TableModeChange: View {
    let items: [String] = ["A→", "B→", "C→", "天国→", "設定変更"]
    @State private var selectedItem: String = "A→"

    var body: some View {
        VStack(spacing: 20) {
            VStack(alignment: .leading) {
                Text("・FB終了時・設定変更時に次回のモードを抽選")
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            // セグメントピッカー
            Picker("", selection: self.$selectedItem) {
                ForEach(self.items, id: \.self) { item in
                    Text(item)
                }
            }
            .pickerStyle(.segmented)

            // 選択中の表の名前
            Text(self.tableName)
                .font(.title2)

            // 表
            switch self.selectedItem {
            case self.items[0]:
                // 前回が通常A
                HStack(spacing: 0) {
                    unitTableSettingIndex()
                    unitTablePercentVer2(
                        columTitle: "通常A",
                        percentList: [0],
                        numberofDicimal: 0,
                        lineList: [6],
                    )
                    unitTablePercentVer2(
                        columTitle: "通常B",
                        percentList: [62.5,57.8,50,43.8,40.6,37.5],
                        numberofDicimal: 0,
                    )
                    unitTablePercentVer2(
                        columTitle: "通常C",
                        percentList: [25,28.1,34.4,37.5,37.5,37.5],
                        numberofDicimal: 0,
                    )
                    unitTablePercentVer2(
                        columTitle: "天国",
                        percentList: [12.5,14.1,15.6,18.8,21.9,25],
                        numberofDicimal: 0,
                    )
                }
            case self.items[1]:
                // 前回が通常B
                HStack(spacing: 0) {
                    unitTableSettingIndex()
                    unitTablePercentVer2(
                        columTitle: "通常A",
                        percentList: [34.4,31.3,26.6,18.8,15.6,12.5],
                        numberofDicimal: 0,
                    )
                    unitTablePercentVer2(
                        columTitle: "通常B",
                        percentList: [6.3],
                        numberofDicimal: 0,
                        lineList: [6],
                    )
                    unitTablePercentVer2(
                        columTitle: "通常C",
                        percentList: [34.4,35.9,39.1,40.6,42.2,43.8],
                        numberofDicimal: 0,
                    )
                    unitTablePercentVer2(
                        columTitle: "天国",
                        percentList: [25,26.6,28.1,34.4,35.9,37.5],
                        numberofDicimal: 0,
                    )
                }
            case self.items[2]:
                // 前回が通常C
                HStack(spacing: 0) {
                    unitTableSettingIndex()
                    unitTablePercentVer2(
                        columTitle: "通常A",
                        percentList: [43.8,37.5,31.3,28.1,25,21.9],
                        numberofDicimal: 0,
                    )
                    unitTablePercentVer2(
                        columTitle: "通常B",
                        percentList: [6.3],
                        numberofDicimal: 0,
                        lineList: [6],
                    )
                    unitTablePercentVer2(
                        columTitle: "通常C",
                        percentList: [6.3],
                        numberofDicimal: 0,
                        lineList: [6],
                    )
                    unitTablePercentVer2(
                        columTitle: "天国",
                        percentList: [43.8,50,56.3,59.4,62.5,65.6],
                        numberofDicimal: 0,
                    )
                }
            case self.items[3]:
                // 前回が天国
                HStack(spacing: 0) {
                    unitTableSettingIndex()
                    unitTablePercentVer2(
                        columTitle: "通常A",
                        percentList: [50,48.4,45.3,43.8,40.6,37.5],
                        numberofDicimal: 0,
                    )
                    unitTablePercentVer2(
                        columTitle: "通常B",
                        percentList: [18.8],
                        numberofDicimal: 0,
                        lineList: [6],
                    )
                    unitTablePercentVer2(
                        columTitle: "通常C",
                        percentList: [6.3,7.8,10.9,12.5,15.6,18.8],
                        numberofDicimal: 0,
                    )
                    unitTablePercentVer2(
                        columTitle: "天国",
                        percentList: [25],
                        numberofDicimal: 0,
                        lineList: [6],
                    )
                }
            case self.items[4]:
                // 設定変更時
                HStack(spacing: 0) {
                    unitTableSettingIndex()
                    unitTablePercentVer2(
                        columTitle: "通常A",
                        percentList: [0],
                        numberofDicimal: 0,
                        lineList: [6],
                    )
                    unitTablePercentVer2(
                        columTitle: "通常B",
                        percentList: [37.5,35.9,34.4,31.3,28.1,25],
                        numberofDicimal: 0,
                    )
                    unitTablePercentVer2(
                        columTitle: "通常C",
                        percentList: [37.5,35.9,34.4,31.3,28.1,25],
                        numberofDicimal: 0,
                    )
                    unitTablePercentVer2(
                        columTitle: "天国",
                        percentList: [25,28.1,31.3,37.5,43.8,50],
                        numberofDicimal: 0,
                    )
                }
            default:
                EmptyView()
            }
        }
    }

    private var tableName: String {
        switch self.selectedItem {
        case self.items[0]: return "前回が通常A"
        case self.items[1]: return "前回が通常B"
        case self.items[2]: return "前回が通常C"
        case self.items[3]: return "前回が天国"
        case self.items[4]: return "設定変更時"
        default: return ""
        }
    }
}

#Preview("モード移行率") {
    streetFighter6TableModeChange()
        .padding(.horizontal)
}
