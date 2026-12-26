//
//  twinAngel2ViewDuringMb.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import SwiftUI

struct twinAngel2ViewDuringMb: View {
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
    let voiceList: [String] = [
        "ヴァ・ベーネ！…",
        "チェ・ベロ！…",
        "モルト・ベーネ！…",
        "ブオニッシモ！…",
        "グランデ！…",
    ]
    let flushColorList: [Color] = [.blue, .yellow, .green, .red, .purple]

    var body: some View {
        List {
            // ---- カカベボイス
            Section {
                // 発生手順
                VStack(alignment: .leading) {
                    Text("・MB中、左リールにカバン・カバン・ベルを狙うと1度だけボイスが発生")
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .foregroundStyle(Color.secondary)
                .font(.caption)

                // サークルピッカー
                Picker("", selection: self.$selectedIndex) {
                    ForEach(self.voiceList.indices, id: \.self) { index in
                        Text(self.voiceList[index])
                    }
                }
                .pickerStyle(.wheel)
                .frame(height: 150)

                // //// 示唆＆登録ボタン
                unitCountSubmitWithResult(
                    title: "???",
                    count: bindingMbVoice(index: self.selectedIndex),
                    bigNumber: $twinAngel2.mbVoiceCountSum,
                    flushColor: self.flushColorList[self.selectedIndex],
                    minusCheck: $twinAngel2.minusCheck
                ) {
                    twinAngel2.mbVoiceSumFunc()
                }
            } header: {
                Text("カカベボイス")
            }

            // ---- カウント結果
            Section {
                ForEach(self.voiceList.indices, id: \.self) { index in
                    unitResultCountListPercent(
                        title: self.voiceList[index],
                        count: bindingMbVoice(index: index),
                        flashColor: self.flushColorList[index],
                        bigNumber: $twinAngel2.mbVoiceCountSum
                    )
                }
            } header: {
                Text("カウント結果")
            }
        }
        // //// バッジのリセット
        .resetBadgeOnAppear($common.twinAngel2MenuDuringMbBadge)
        // //// firebaseログ
        .onAppear {
            let screenClass = String(describing: Self.self)
            logEventFirebaseScreen(
                screenName: twinAngel2.machineName,
                screenClass: screenClass
            )
        }
        .navigationTitle("MB中")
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
                unitButtonReset(isShowAlert: $isShowAlert, action: twinAngel2.resetMbVoice)
            }
        }
    }

    private func bindingMbVoice(index: Int) -> Binding<Int> {
        switch index {
        case 0: return $twinAngel2.mbVoiceCount1
        case 1: return $twinAngel2.mbVoiceCount2
        case 2: return $twinAngel2.mbVoiceCount3
        case 3: return $twinAngel2.mbVoiceCount4
        case 4: return $twinAngel2.mbVoiceCount5
        default: return .constant(0)
        }
    }
}

#Preview {
    twinAngel2ViewDuringMb(
        twinAngel2: TwinAngel2(),
    )
    .environmentObject(commonVar())
    .environmentObject(Bayes())
    .environmentObject(InterstitialViewModel())
}
