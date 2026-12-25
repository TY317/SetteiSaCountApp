//
//  banchoBandukeViewNormal.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import SwiftUI

struct banchoBandukeViewNormal: View {
    @EnvironmentObject var common: commonVar
    @EnvironmentObject var bayes: Bayes
    @EnvironmentObject var viewModel: InterstitialViewModel
    @ObservedObject var banchoBanduke: BanchoBanduke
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
    @State var selectedItem: String = "轟：鍛錬あるのみ！"
    let selectList: [String] = [
        "轟：鍛錬あるのみ！",
        "轟：よっしゃあ！",
        "舎弟：鍛えるっす〜",
        "牡丹：そろそろ始まるかなぁ？",
        "宗次郎：チャンスよろしく！",
        "薫：仕上がってきたな！",
        "マチ子：轟く〜ん！",
        "パンダ：ぐお〜！",
        "コパンダ：キュー！",
        "舞衣：ゴーゴー！その調子だよ！",
        "操：応援するね！",
        "鋼鉄：ぐわ〜っはっはっは！",
    ]
    let sisaList: [String] = [
        "デフォルト",
        "200pt以内示唆 弱",
        "次回AT 青V示唆",
        "200pt以内示唆 強",
        "200pt以内濃厚",
        "CZ前兆濃厚＋本前兆示唆",
        "CZ本前兆濃厚",
        "漢磨きバトル本前兆濃厚",
        "設定2 以上濃厚",
        "設定5 示唆",
        "設定4 以上濃厚",
        "設定6 濃厚",
    ]
    // 番長カード（キャラのカード）
    @State var cardSelectedItem: String = "舎弟"
    let cardSelectList: [String] = [
        "舎弟",
        "牡丹",
        "舞衣",
        "轟＆ライバル",
        "トドロキング",
        "チアリーダー",
        "鋼鉄",
    ]
    let cardSisaList: [String] = [
        "デフォルト",
        "偶数示唆",
        "設定5 示唆",
        "高設定示唆",
        "設定4 以上濃厚",
        "設定5 以上濃厚",
        "設定6 濃厚",
    ]
    var body: some View {
        List {
            // ---- 番長カード
            Section {
                // 参考情報）番長カードの示唆
                unitLinkButtonViewBuilder(sheetTitle: "番長カードの示唆") {
                    banchoBandukeTableBanchoCard()
                }

                // カウント
                DisclosureGroup {
                    Text("ゲーム数の下2桁が50Gのときに出現するキャラのカードをカウント")
                        .foregroundStyle(Color.secondary)
                        .font(.caption)
                    // サークルピッカー
                    Picker("", selection: self.$cardSelectedItem) {
                        ForEach(self.cardSelectList, id: \.self) { item in
                            Text(item)
                        }
                    }
                    .pickerStyle(.wheel)
                    .frame(height: 150)

                    // //// 示唆＆登録ボタン
                    unitCountSubmitWithResult(
                        title: cardSisaText(item: self.cardSelectedItem),
                        count: bindingCard(item: self.cardSelectedItem),
                        bigNumber: $banchoBanduke.cardCountSum,
                        flushColor: cardFlushColor(item: self.cardSelectedItem),
                        minusCheck: $banchoBanduke.minusCheck) {
                            banchoBanduke.cardSumFunc()
                        }

                    // 空白スペース
                    Text("")
                        .listRowBackground(Color(UIColor.systemGroupedBackground))
                        .listRowSeparator(.hidden)

                    // //// カウント結果
                    ForEach(self.cardSelectList, id: \.self) { item in
                        unitResultCountListPercent(
                            title: cardSisaText(item: item),
                            count: bindingCard(item: item),
                            flashColor: cardFlushColor(item: item),
                            bigNumber: $banchoBanduke.cardCountSum,
                            titleFont: .subheadline,
                        )
                    }

                    // //// 設定期待値へのリンク
                    unitNaviLinkBayes {
                        banchoBandukeViewBayes(
                            banchoBanduke: banchoBanduke,
                        )
                    }
                } label: {
                    Text("カウント")
                        .foregroundStyle(Color.blue)
                }
            } header: {
                Text("番長カード")
            }

            // ---- 番番ゾーン
            Section {
                // 参考情報）謎番番ゾーンについて
                unitLinkButtonViewBuilder(sheetTitle: "謎番番ゾーンについて") {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("・リプレイからの番番ゾーン当選\n　（＝謎番番ゾーン）の出現は、高設定ほど優遇")
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                .popoverTip(tipVer4150BanchoBandukeNazoZone())
            } header: {
                Text("番番ゾーン")
            }

            // ---- 番番ゾーン終了時のボイス
            Section {
                // 参考情報）ボイスの示唆
                unitLinkButtonViewBuilder(sheetTitle: "番番ゾーン終了時のボイス") {
                    banchoBandukeTableVoice()
                }

                // カウント
                DisclosureGroup {
                    Text("番番ゾーン終了時の獲得ポイント表示中にPUSHボタンで発生")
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
                        count: bindingVoice(item: self.selectedItem),
                        bigNumber: $banchoBanduke.voiceCountSum,
                        flushColor: flushColor(item: self.selectedItem),
                        minusCheck: $banchoBanduke.minusCheck) {
                            banchoBanduke.voiceSumFunc()
                        }

                    // 空白スペース
                    Text("")
                        .listRowBackground(Color(UIColor.systemGroupedBackground))
                        .listRowSeparator(.hidden)

                    // //// カウント結果
                    ForEach(self.selectList, id: \.self) { item in
                        unitResultCountListPercent(
                            title: sisaText(item: item),
                            count: bindingVoice(item: item),
                            flashColor: flushColor(item: item),
                            bigNumber: $banchoBanduke.voiceCountSum,
                            titleFont: .subheadline,
                        )
                    }
                } label: {
                    Text("カウント")
                        .foregroundStyle(Color.blue)
                }
            } header: {
                Text("番番ゾーン終了時のボイス")
            }

            // ---- 小役
            Section {
                // 参考情報）レア役停止系
                unitLinkButtonViewBuilder(sheetTitle: "レア役停止系") {
                    banchoBandukeTableKoyakuPattern()
                }
            } header: {
                Text("小役")
            }

            // ---- モード
            Section {
                // 参考情報）通常モード
                unitLinkButtonViewBuilder(sheetTitle: "通常モード") {
                    banchoBandukeTableMode()
                }
                // 参考情報）番記者モード
                unitLinkButtonViewBuilder(sheetTitle: "番記者モード") {
                    banchoBandukeTableBankishaMode()
                }
            } header: {
                Text("モード")
            }
        }
        // //// バッジのリセット
        .resetBadgeOnAppear($common.banchoBandukeMenuNormalBadge)
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: banchoBanduke.machineName,
                screenClass: screenClass
            )
        }
        .navigationTitle("通常時")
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
                unitButtonMinusCheck(minusCheck: $banchoBanduke.minusCheck)
            }
            ToolbarItem(placement: .automatic) {
                // /// リセット
                unitButtonReset(isShowAlert: $isShowAlert, action: banchoBanduke.resetNormal)
            }
        }
    }

    // 番長カード
    private func cardSisaText(item: String) -> String {
        switch item {
        case self.cardSelectList[0]: return self.cardSisaList[0]
        case self.cardSelectList[1]: return self.cardSisaList[1]
        case self.cardSelectList[2]: return self.cardSisaList[2]
        case self.cardSelectList[3]: return self.cardSisaList[3]
        case self.cardSelectList[4]: return self.cardSisaList[4]
        case self.cardSelectList[5]: return self.cardSisaList[5]
        case self.cardSelectList[6]: return self.cardSisaList[6]
        default: return "???"
        }
    }

    private func bindingCard(item: String) -> Binding<Int> {
        switch item {
        case self.cardSelectList[0]: return $banchoBanduke.cardCount1
        case self.cardSelectList[1]: return $banchoBanduke.cardCount2
        case self.cardSelectList[2]: return $banchoBanduke.cardCount3
        case self.cardSelectList[3]: return $banchoBanduke.cardCount4
        case self.cardSelectList[4]: return $banchoBanduke.cardCount5
        case self.cardSelectList[5]: return $banchoBanduke.cardCount6
        case self.cardSelectList[6]: return $banchoBanduke.cardCount7
        default: return .constant(0)
        }
    }

    private func cardFlushColor(item: String) -> Color {
        switch item {
        case self.cardSelectList[0]: return .blue
        case self.cardSelectList[1]: return .orange
        case self.cardSelectList[2]: return .cyan
        case self.cardSelectList[3]: return .yellow
        case self.cardSelectList[4]: return .green
        case self.cardSelectList[5]: return .purple
        case self.cardSelectList[6]: return .red
        default: return .gray
        }
    }

    private func sisaText(item: String) -> String {
        switch item {
        case self.selectList[0]: return self.sisaList[0]
        case self.selectList[1]: return self.sisaList[1]
        case self.selectList[2]: return self.sisaList[2]
        case self.selectList[3]: return self.sisaList[3]
        case self.selectList[4]: return self.sisaList[4]
        case self.selectList[5]: return self.sisaList[5]
        case self.selectList[6]: return self.sisaList[6]
        case self.selectList[7]: return self.sisaList[7]
        case self.selectList[8]: return self.sisaList[8]
        case self.selectList[9]: return self.sisaList[9]
        case self.selectList[10]: return self.sisaList[10]
        case self.selectList[11]: return self.sisaList[11]
        default: return "???"
        }
    }

    private func bindingVoice(item: String) -> Binding<Int> {
        switch item {
        case self.selectList[0]: return $banchoBanduke.voiceCount1
        case self.selectList[1]: return $banchoBanduke.voiceCount2
        case self.selectList[2]: return $banchoBanduke.voiceCount3
        case self.selectList[3]: return $banchoBanduke.voiceCount4
        case self.selectList[4]: return $banchoBanduke.voiceCount5
        case self.selectList[5]: return $banchoBanduke.voiceCount6
        case self.selectList[6]: return $banchoBanduke.voiceCount7
        case self.selectList[7]: return $banchoBanduke.voiceCount8
        case self.selectList[8]: return $banchoBanduke.voiceCount9
        case self.selectList[9]: return $banchoBanduke.voiceCount10
        case self.selectList[10]: return $banchoBanduke.voiceCount11
        case self.selectList[11]: return $banchoBanduke.voiceCount12
        default: return .constant(0)
        }
    }

    private func flushColor(item: String) -> Color {
        switch item {
        case self.selectList[0]: return .blue
        case self.selectList[1]: return .green
        case self.selectList[2]: return .teal
        case self.selectList[3]: return .green
        case self.selectList[4]: return .yellow
        case self.selectList[5]: return .orange
        case self.selectList[6]: return .pink
        case self.selectList[7]: return .brown
        case self.selectList[8]: return .red
        case self.selectList[9]: return .cyan
        case self.selectList[10]: return .red
        case self.selectList[11]: return .purple
        default: return .gray
        }
    }
}


// //// 番長カードの示唆
struct banchoBandukeTableBanchoCard: View {
    var body: some View {
        VStack {
            VStack(alignment: .leading) {
                Text("・ゲーム数の下2桁が50Gのときに液晶右側に出現")
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.bottom)
            HStack(spacing: 0) {
                unitTableString(
                    columTitle: "カード",
                    stringList: [
                        "岩運び",
                        "兎跳び",
                        "崖腹筋",
                        "轟子園\n100・200・400",
                        "轟子園\n200・400・600",
                        "轟子園\n天井はなく",
                        "舎弟",
                        "牡丹",
                        "舞衣",
                        "轟＆ライバル",
                        "トドロキング",
                        "チアリーダー",
                        "鋼鉄",
                    ],
                    lineList: [1,1,1,2,2,2]
                )
                unitTableString(
                    columTitle: "示唆",
                    stringList: [
                        "残り100pt以内",
                        "残り200pt以内",
                        "残り300pt以内",
                        "100・200・400pt示唆",
                        "200・400・600pt示唆",
                        "900pt（天井）否定",
                        "デフォルト",
                        "偶数示唆",
                        "設定5 示唆",
                        "高設定示唆",
                        "設定4 以上濃厚",
                        "設定5 以上濃厚",
                        "設定6 濃厚",
                    ],
                    lineList: [1,1,1,2,2,2]
                )
            }
        }
    }
}

// //// 番番ゾーン終了時のボイス一覧
struct banchoBandukeTableVoice: View {
    var body: some View {
        VStack {
            Text("・番番ゾーン終了時の獲得ポイント表示中にPUSHボタンで発生")
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.bottom)
            HStack(spacing: 0) {
                unitTableString(
                    columTitle: "ボイス",
                    stringList: [
                        "轟\n鍛錬あるのみ！",
                        "轟\nよっしゃあ！",
                        "舎弟\n鍛えるっす〜",
                        "牡丹\nそろそろ始まるかなぁ？",
                        "宗次郎\nチャンスよろしく！",
                        "薫\n仕上がってきたな！",
                        "マチ子\n轟く〜ん！",
                        "パンダ\nぐお〜！",
                        "コパンダ\nキュー！",
                        "舞衣\nゴーゴー！その調子だよ！",
                        "操\n応援するね！",
                        "鋼鉄\nぐわ〜っはっはっは！",
                    ],
                    lineList: [2,2,2,2,2,2,2,2,2,2,2,2],
                    contentFont: .footnote,
                )
                unitTableString(
                    columTitle: "示唆",
                    stringList: [
                        "デフォルト",
                        "規定ptまで200pt以内\n示唆 弱",
                        "次回ATの\n青Vスタート示唆",
                        "規定ptまで200pt以内\n示唆 強",
                        "規定ptまで\n200pt以内濃厚",
                        "CZ前兆濃厚\n＋本前兆示唆",
                        "CZ本前兆濃厚",
                        "漢磨きバトルの\n本前兆濃厚",
                        "漢磨きバトル本前兆\n＋設定2 以上濃厚",
                        "設定5 示唆",
                        "CZ本前兆\n＋設定4 以上濃厚",
                        "CZ本前兆\n＋設定6 濃厚",
                    ],
                    lineList: [2,2,2,2,2,2,2,2,2,2,2,2],
                    contentFont: .footnote,
                )
            }
        }
    }
}

// //// 通常モード（規定ポイントの期待度）
// kitaiList：0=－　1=△　2=◯　10=天井（各モードの最大規定ポイント）
struct banchoBandukeTableMode: View {
    let pointList: [String] = ["50pt","100pt","200pt","300pt","400pt","500pt","600pt","700pt","800pt","900pt"]
    var body: some View {
        VStack {
            VStack(alignment: .leading) {
                Text("・通常A〜Dの4モードで規定ポイントを管理")
                Text("・偶数設定は通常B以上が選ばれやすい")
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.bottom)
            HStack(spacing: 0) {
                unitTableString(
                    columTitle: "規定pt",
                    stringList: self.pointList,
                    maxWidth: 80,
                )
                unitTableZoneKitai(columTitle: "通常A", kitaiList: [0,0,2,0,2,0,2,0,2,10])
                unitTableZoneKitai(columTitle: "通常B", kitaiList: [0,1,2,0,2,0,10,0,0,0])
                unitTableZoneKitai(columTitle: "通常C", kitaiList: [1,1,2,1,10,0,0,0,0,0])
                unitTableZoneKitai(columTitle: "通常D", kitaiList: [1,1,10,0,0,0,0,0,0,0])
            }
        }
    }
}

// //// 番記者モード
struct banchoBandukeTableBankishaMode: View {
    var body: some View {
        VStack {
            VStack(alignment: .leading) {
                Text("・設定変更時とAT終了時に移行を抽選。複数のモードが重複することもある")
                Text("・番長カードのタイミングで出現する舞衣の写真で滞在を示唆（枠の色は青＜緑＜赤の順にチャンス）")
                Text("・マチ子の写真ならいずれかのモードに滞在＋性能アップ")
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.bottom)
            HStack(spacing: 0) {
                unitTableString(
                    columTitle: "モード",
                    stringList: ["ろっきー","仁王","宗次郎","パンダ","鏡"],
                    maxWidth: 80,
                    lineList: [2,2,2,2,2],
                )
                unitTableString(
                    columTitle: "恩恵",
                    stringList: [
                        "番番ゾーン\n当選率アップ",
                        "初当りが\n青V揃い濃厚",
                        "規定ポイントが\n最大450pt",
                        "CZ当選時の1/2で\n漢磨きバトル",
                        "初当りが\nCCCジャッジメント",
                    ],
                    lineList: [2,2,2,2,2],
                    contentFont: .footnote,
                )
                unitTableString(
                    columTitle: "マチ子出現時",
                    stringList: [
                        "番番ゾーン\n当選率さらにアップ",
                        "青V揃いの\nループ性能アップ",
                        "規定ポイントが\n最大250pt",
                        "CZ当選時は\n漢磨きバトル濃厚",
                        "成功濃厚の\nCCCジャッジメント",
                    ],
                    lineList: [2,2,2,2,2],
                    contentFont: .footnote,
                )
            }
        }
    }
}

#Preview {
    banchoBandukeViewNormal(
        banchoBanduke: BanchoBanduke(),
    )
    .environmentObject(commonVar())
    .environmentObject(Bayes())
    .environmentObject(InterstitialViewModel())
}
