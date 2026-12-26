//
//  twinAngel2ViewVoice.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import SwiftUI

struct twinAngel2ViewVoice: View {
    @EnvironmentObject var common: commonVar
    @EnvironmentObject var bayes: Bayes
    @EnvironmentObject var viewModel: InterstitialViewModel
    @ObservedObject var twinAngel2: TwinAngel2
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

    @State var selectedIndex: Int = 0
    @State var selectedMode: String = "ツイン2"
    @State var selectedChara: String = "カスタムなし"
    let modeList: [String] = ["ツイン2", "BREAK"]
    let charaListTwin: [String] = ["カスタムなし", "遥", "葵", "クルミ", "テスラ", "ナイン"]
    let charaListBreak: [String] = ["カスタムなし", "めぐる", "すみれ", "リリカ", "エリス・ダークフェニックス", "サロメ", "ミスティナイト", "遥", "葵", "クルミ", "テスラ", "ナイン"]
    // モードで選べるキャラ
    var charaList: [String] {
        self.selectedMode == self.modeList[0] ? self.charaListTwin : self.charaListBreak
    }
    // 並び順は sisaList と対応
    var voiceList: [String] {
        switch self.selectedChara {
        case "遥": return ["るんらら～♪", "こっちおいでよ！", "どれ履いていこうかな？", "しましまにしちゃうよ～！"]
        case "葵": return ["なんてすばらしいのかしら～", "はりきって参りましょう！", "大きいですね～！", "特製カレーはいかがですか？"]
        case "クルミ": return ["しっかりしなさいよね！", "チャハッ！", "はっ。何ニヤニヤしてるのよ", "やるじゃない！"]
        case "テスラ": return ["がんばってくださ～い♪", "ふんふふ～ん♪", "おイタがすぎましたね", "覚悟はいいですかぁ？…うふっ"]
        case "ナイン": return ["準備、完了", "気持ち次第", "鼓動、上昇……", "…新鮮"]
        case "めぐる": return ["バッチリだねっ！", "さすがすぎるぅ～～～！", "ほっぴーす！", "キタキタキタキター！"]
        case "すみれ": return ["やるじゃない。", "あなたって……結構やるのね", "か、かわいいっ……！！", "う、力が……お、お弁当……"]
        case "リリカ": return ["がんばるのです！", "あはははははははは～～～！！", "リリカにおまかせなのです！", "に～らめっぷ！"]
        case "エリス・ダークフェニックス": return ["さっ、はりきっていきましょ！", "がんばってね♪", "お楽しみはこれからよ♪", "ばーん♪"]
        case "サロメ": return ["はりきっていくっしょ～！", "しょーっしょっしょっしょっ！…", "さ～、跪くっしょ～～！！", "アンタは一生わたしについてくればいいっしょ！"]
        case "ミスティナイト": return ["さぁ、いこうか！", "美しい…", "飛び込んできたまえ！", "ミスティック！"]
        default:
            // カスタムなし（モードごとに異なる）
            return self.selectedMode == self.modeList[0]
            ? ["遥「るんらら～♪」", "葵「はりきって参りましょう！」", "クルミ「はっ。何ニヤニヤしてるのよ」", "遥「しましまにしちゃうよ～！」"]
            : ["めぐる「バッチリだねっ！」", "すみれ「あなたって……結構やるのね」", "クルミ「はっ。何ニヤニヤしてるのよ」", "めぐる「キタキタキタキター！」"]
        }
    }
    let sisaList: [String] = ["奇数示唆", "偶数示唆", "残りストック1個以上示唆", "残りストック2個以上示唆"]
    let flushColorList: [Color] = [.blue, .yellow, .green, .red]

    var body: some View {
        List {
            // ---- モード・キャラ選択
            Section {
                // 説明
                Text("モードとキャラによって発生するボイスが変わります\n設定中のモードとキャラを選択してください")
                    .foregroundStyle(Color.secondary)
                    .font(.caption)

                // モード
                unitPickerMenuString(
                    title: "モード",
                    selected: self.$selectedMode,
                    selectlist: self.modeList
                )
                .onChange(of: self.selectedMode) {
                    // 選べないキャラのままにしない
                    if self.charaList.contains(self.selectedChara) == false {
                        self.selectedChara = self.charaList[0]
                    }
                    self.selectedIndex = 0
                }

                // キャラ
                unitPickerMenuString(
                    title: "キャラ",
                    selected: self.$selectedChara,
                    selectlist: self.charaList
                )
                .onChange(of: self.selectedChara) {
                    self.selectedIndex = 0
                }
            } header: {
                Text("モード・キャラ選択")
            }

            // ---- ボイス選択
            Section {
                // 発生手順
                VStack(alignment: .leading) {
                    Text("・ボーナス終了後、サブ液晶をタッチするとボイスが発生")
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .foregroundStyle(Color.secondary)
                .font(.caption)

                // サークルピッカー
                Picker("", selection: self.$selectedIndex) {
                    ForEach(self.voiceList.indices, id: \.self) { index in
                        Text(self.voiceList[index])
                            .font(.callout)
                            .lineLimit(1)
                            .minimumScaleFactor(0.6)
                    }
                }
                .pickerStyle(.wheel)
                .frame(height: 150)

                // //// 示唆＆登録ボタン
                unitCountSubmitWithResult(
                    title: self.sisaList[self.selectedIndex],
                    count: bindingVoice(index: self.selectedIndex),
                    bigNumber: $twinAngel2.voiceCountSum,
                    flushColor: self.flushColorList[self.selectedIndex],
                    minusCheck: $twinAngel2.minusCheck
                ) {
                    twinAngel2.voiceSumFunc()
                }
            } header: {
                Text("ボイス選択")
            }

            // ---- カウント結果
            Section {
                ForEach(self.sisaList.indices, id: \.self) { index in
                    unitResultCountListPercent(
                        title: self.sisaList[index],
                        count: bindingVoice(index: index),
                        flashColor: self.flushColorList[index],
                        bigNumber: $twinAngel2.voiceCountSum
                    )
                }
            } header: {
                Text("カウント結果")
            }
        }
        // //// バッジのリセット
        .resetBadgeOnAppear($common.twinAngel2MenuVoiceBadge)
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: twinAngel2.machineName,
                screenClass: screenClass
            )
        }
        .navigationTitle("ボーナス終了後のボイス")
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
                unitButtonMinusCheck(minusCheck: $twinAngel2.minusCheck)
            }
            ToolbarItem(placement: .automatic) {
                // /// リセット
                unitButtonReset(isShowAlert: $isShowAlert, action: twinAngel2.resetVoice)
            }
        }
    }

    private func bindingVoice(index: Int) -> Binding<Int> {
        switch index {
        case 0: return $twinAngel2.voiceCount1
        case 1: return $twinAngel2.voiceCount2
        case 2: return $twinAngel2.voiceCount3
        case 3: return $twinAngel2.voiceCount4
        default: return .constant(0)
        }
    }
}

#Preview {
    twinAngel2ViewVoice(
        twinAngel2: TwinAngel2(),
    )
    .environmentObject(commonVar())
    .environmentObject(Bayes())
    .environmentObject(InterstitialViewModel())
}
