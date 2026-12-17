//
//  assaultLilyViewEnding.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import SwiftUI

struct assaultLilyViewEnding: View {
    @EnvironmentObject var common: commonVar
    @EnvironmentObject var bayes: Bayes
    @EnvironmentObject var viewModel: InterstitialViewModel
    @ObservedObject var assaultLily: AssaultLily
    @State var isShowDestination: Bool = false
    @State var isShowAlert: Bool = false
    @FocusState var isFocused: Bool
    @State private var orientation: UIDeviceOrientation = UIDevice.current.orientation
    @State private var lastOrientation: UIDeviceOrientation = .portrait // 直前の向き
    let scrollViewHeightPortrait = 250.0
    let scrollViewHeightLandscape = 150.0
    @State var scrollViewHeight = 250.0
    let spaceHeightPortrait = 250.0
    let spaceHeightLandscape = 0.0
    @State var spaceHeight = 250.0
    let lazyVGridCountPortrait: Int = 3
    let lazyVGridCountLandscape: Int = 5
    @State var lazyVGridCount: Int = 3
    // セリフ選択
    @State var selectedItem: String = "四葉のクローバー…"
    let selectList: [String] = [
        "四葉のクローバー…",
        "私に出来るのは…",
        "お気楽で…",
        "はいっ！ご心配なく…",
        "はいっ あ～ん",
        "女の子の憧れ…",
        "あいにく個性派…",
        "なかなか面白かった…",
        "タコの腕って…",
        "苦労しとるんじゃ…",
        "夢結…自分を…",
        "梨璃が結梨って…",
    ]
    let sisaList: [String] = [
        "デフォルト",
        "デフォルト",
        "奇数示唆 弱",
        "偶数示唆 弱",
        "奇数示唆 中",
        "偶数示唆 中",
        "奇数示唆 強",
        "偶数示唆 強",
        "偶数 濃厚",
        "設定2 以上濃厚",
        "設定5 以上濃厚",
        "設定6 濃厚",
    ]
    let charaList: [String] = [
        "梨璃",
        "夢結",
        "楓",
        "二水",
        "神琳",
        "雨嘉",
        "鶴紗",
        "梅",
        "百由",
        "ミリアム",
        "美鈴",
        "結梨",
    ]
    let buttonColorList: [String] = [
        "青",
        "青",
        "黄",
        "黄",
        "緑",
        "緑",
        "赤",
        "赤",
        "紫",
        "紫",
        "紫",
        "紫",
    ]
    var body: some View {
        List {
            // ---- ボイス選択
            Section {
//                // 参考情報）エンディング中のボイス
//                unitLinkButtonViewBuilder(sheetTitle: "エンディング中のボイス") {
//                    VStack(alignment: .leading) {
//                        Text("・エンディング中にレア役成立でPUSHボタンを押すとボイスが発生し、キャラとボタンの色で設定を示唆")
//                        Text("・楓・二水・神琳・雨嘉の奇数・偶数は通常時のアイキャッチと逆になっており、公式情報のどちらかが誤っている可能性あり")
//                    }
//                    .padding(.bottom)
//                    HStack(spacing: 0) {
//                        unitTableString(
//                            columTitle: "キャラ",
//                            stringList: self.charaList,
//                            maxWidth: 80,
//                            lineList: [1,1,1,1,1,1,1,1,1,1,1,1],
//                        )
//                        unitTableString(
//                            columTitle: "ボタン",
//                            stringList: self.buttonColorList,
//                            maxWidth: 60,
//                            lineList: [1,1,1,1,1,1,1,1,1,1,1,1],
//                        )
//                        unitTableString(
//                            columTitle: "セリフ",
//                            stringList: self.selectList,
//                            maxWidth: 200,
//                            lineList: [1,1,1,1,1,1,1,1,1,1,1,1],
//                            contentFont: .footnote,
//                        )
//                        unitTableString(
//                            columTitle: "示唆",
//                            stringList: self.sisaList,
//                            lineList: [1,1,1,1,1,1,1,1,1,1,1,1],
//                            contentFont: .footnote,
//                        )
//                    }
//                }
                Text("レア役成立時にPUSHでボイスが発生")
                    .foregroundStyle(Color.secondary)
                    .font(.caption)

                // サークルピッカー
                Picker("", selection: self.$selectedItem) {
                    ForEach(self.selectList, id: \.self) { item in
                        Text(item)
                    }
                }
                .pickerStyle(.wheel)
                .frame(height: 150)

                // //// 示唆＆登録ボタン
                unitCountSubmitWithResult(
                    title: sisaText(item: self.selectedItem),
                    count: bindingEnding(item: self.selectedItem),
                    bigNumber: $assaultLily.endingCountSum,
                    flushColor: flushColor(item: self.selectedItem),
                    minusCheck: $assaultLily.minusCheck) {
                        assaultLily.endingSumFunc()
                    }
            } header: {
                Text("ボイス選択")
            }

            // ---- カウント結果
            Section {
                // デフォルトの2つ（梨璃・夢結）は1行にまとめて表示
                ForEach(self.selectList.indices.filter { $0 != 1 }, id: \.self) { index in
                    let item = self.selectList[index]
                    unitResultCountListPercent(
                        title: sisaText(item: item),
                        count: bindingEnding(item: item),
                        flashColor: flushColor(item: item),
                        bigNumber: $assaultLily.endingCountSum,
                        titleFont: .body,
                    )
                }

                // //// 設定期待値へのリンク
                unitNaviLinkBayes {
                    assaultLilyViewBayes(
                        assaultLily: assaultLily,
                    )
                }
            } header: {
                Text("カウント結果")
            }

            unitClearScrollSectionBinding(spaceHeight: self.$spaceHeight)
        }
        // //// バッジのリセット
        .resetBadgeOnAppear($common.assaultLilyMenuEndingBadge)
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: assaultLily.machineName,
                screenClass: screenClass
            )
        }
        .navigationTitle("エンディング")
        .navigationBarTitleDisplayMode(.inline)
        // //// 画面の向き情報の取得部分
        .applyOrientationHandling(
            orientation: self.$orientation,
            lastOrientation: self.$lastOrientation,
            scrollViewHeight: self.$scrollViewHeight,
            spaceHeight: self.$spaceHeight,
            lazyVGridCount: self.$lazyVGridCount,
            scrollViewHeightPortrait: self.scrollViewHeightPortrait,
            scrollViewHeightLandscape: self.scrollViewHeightLandscape,
            spaceHeightPortrait: self.spaceHeightPortrait,
            spaceHeightLandscape: self.spaceHeightLandscape,
            lazyVGridCountPortrait: self.lazyVGridCountPortrait,
            lazyVGridCountLandscape: self.lazyVGridCountLandscape
        )
        .toolbar {
            ToolbarItem(placement: .automatic) {
                // //// マイナスチェック
                unitButtonMinusCheck(minusCheck: $assaultLily.minusCheck)
            }
            ToolbarItem(placement: .automatic) {
                // /// リセット
                unitButtonReset(isShowAlert: $isShowAlert, action: assaultLily.resetEnding)
            }
        }
    }
    private func sisaText(item: String) -> String {
        guard let index = self.selectList.firstIndex(of: item), self.sisaList.indices.contains(index) else { return "???" }
        return self.sisaList[index]
    }
    private func bindingEnding(item: String) -> Binding<Int> {
        switch item {
        case self.selectList[0]: return $assaultLily.endingCount1
        case self.selectList[1]: return $assaultLily.endingCount1
        case self.selectList[2]: return $assaultLily.endingCount2
        case self.selectList[3]: return $assaultLily.endingCount3
        case self.selectList[4]: return $assaultLily.endingCount4
        case self.selectList[5]: return $assaultLily.endingCount5
        case self.selectList[6]: return $assaultLily.endingCount6
        case self.selectList[7]: return $assaultLily.endingCount7
        case self.selectList[8]: return $assaultLily.endingCount8
        case self.selectList[9]: return $assaultLily.endingCount9
        case self.selectList[10]: return $assaultLily.endingCount10
        case self.selectList[11]: return $assaultLily.endingCount11
        default: return .constant(0)
        }
    }
    private func flushColor(item: String) -> Color {
        switch item {
        case self.selectList[0]: return .blue
        case self.selectList[1]: return .blue
        case self.selectList[2]: return .yellow
        case self.selectList[3]: return .yellow
        case self.selectList[4]: return .green
        case self.selectList[5]: return .green
        case self.selectList[6]: return .red
        case self.selectList[7]: return .red
        case self.selectList[8]: return .purple
        case self.selectList[9]: return .purple
        case self.selectList[10]: return .purple
        case self.selectList[11]: return .purple
        default: return .gray
        }
    }
}

#Preview {
    assaultLilyViewEnding(
        assaultLily: AssaultLily(),
    )
    .environmentObject(commonVar())
    .environmentObject(Bayes())
    .environmentObject(InterstitialViewModel())
}
