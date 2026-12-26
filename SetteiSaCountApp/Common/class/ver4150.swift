//
//  ver4150.swift
//  SetteiSaCountApp
//
//  Created by 横田徹 on 2026/12/20.
//

import Foundation
import SwiftUI
import TipKit

//////////////////
// Tip：更新情報（機種追加／機能追加の告知）
//////////////////
struct tipVer4150UpdateInfo: Tip {
    var title: Text {
        Text("機種追加！")
//        Text("機能追加！")
    }
    var message: Text? {
        Text("・バジリスクⅣ\n・ブルーリフレクション帝\n・ツインエンジェル2")
    }
    var image: Image? {
        Image(systemName: "star")
    }
}


//////////////////
// Tip：
//////////////////
struct tipVer4150: Tip {
    var title: Text {
        Text("機能更新")
    }
    var message: Text? {
        Text("")
    }
    var image: Image? {
        Image(systemName: "exclamationmark.bubble")
    }
}


//////////////////
// Tip：東京喰種 有馬貴将ジャッジメント
//////////////////
struct tipVer4150TokyoGhoulArima: Tip {
    var title: Text {
        Text("機能更新")
    }
    var message: Text? {
        Text("有馬貴将ジャッジメントのカウント機能を追加しました")
    }
    var image: Image? {
        Image(systemName: "exclamationmark.bubble")
    }
}


//////////////////
// Tip：獣王 SC高確中のレアリプレイからのSC当選率
//////////////////
struct tipVer4150JuoScHighRareReplay: Tip {
    var title: Text {
        Text("機能更新")
    }
    var message: Text? {
        Text("SC高確中のレアリプレイからのSC当選率のカウント機能を追加しました")
    }
    var image: Image? {
        Image(systemName: "exclamationmark.bubble")
    }
}


//////////////////
// Tip：アサルトリリィ 500pt到達時のCZ当選率
//////////////////
struct tipVer4150AssaultLilyPt500Cz: Tip {
    var title: Text {
        Text("機能更新")
    }
    var message: Text? {
        Text("500pt到達時のCZ当選率のカウント機能を追加しました")
    }
    var image: Image? {
        Image(systemName: "exclamationmark.bubble")
    }
}


//////////////////
// Tip：アサルトリリィ リフレインモード
//////////////////
struct tipVer4150AssaultLilyRefrain: Tip {
    var title: Text {
        Text("機能更新")
    }
    var message: Text? {
        Text("リフレインモード当選率のカウント機能を追加しました")
    }
    var image: Image? {
        Image(systemName: "exclamationmark.bubble")
    }
}


//////////////////
// Tip：番長番付 終了画面 ストレッチの出現率
//////////////////
struct tipVer4150BanchoBandukeStretch: Tip {
    var title: Text {
        Text("情報更新")
    }
    var message: Text? {
        Text("終了画面「ストレッチ」の出現率を追加しました")
    }
    var image: Image? {
        Image(systemName: "exclamationmark.bubble")
    }
}


//////////////////
// Tip：番長番付 謎番番ゾーン
//////////////////
struct tipVer4150BanchoBandukeNazoZone: Tip {
    var title: Text {
        Text("情報更新")
    }
    var message: Text? {
        Text("謎番番ゾーンの情報を追加しました")
    }
    var image: Image? {
        Image(systemName: "exclamationmark.bubble")
    }
}
