//
//  ver4121.swift
//  SetteiSaCountApp
//
//  Created by 横田徹 on 2026/11/27.
//

import Foundation
import SwiftUI
import TipKit

//////////////////
// Tip：更新情報（機種追加／機能追加の告知）
//////////////////
struct tipVer4121UpdateInfo: Tip {
    var title: Text {
        Text("機種追加！")
//        Text("機能追加！")
    }
    var message: Text? {
        Text("")
    }
    var image: Image? {
        Image(systemName: "star")
    }
}


//////////////////
// Tip：
//////////////////
struct tipVer4121: Tip {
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
// Tip：seiya AT中 VゲットチャレンジEX昇格率・降臨成功時の報酬ポイント
//////////////////
struct tipVer4121SeiyaDuringAt: Tip {
    var title: Text {
        Text("情報更新")
    }
    var message: Text? {
        Text("VゲットチャレンジEXの昇格率と黄金降臨チャンスの報酬ポイントを追加しました")
    }
    var image: Image? {
        Image(systemName: "exclamationmark.bubble")
    }
}


//////////////////
// Tip：vivy 終了画面の示唆判明
//////////////////
struct tipVer4121VivyScreen: Tip {
    var title: Text {
        Text("情報更新")
    }
    var message: Text? {
        Text("終了画面の示唆を更新しました")
    }
    var image: Image? {
        Image(systemName: "exclamationmark.bubble")
    }
}


//////////////////
// Tip：sao2 CZ前半パートでの逆転当選
//////////////////
struct tipVer4121Sao2CzGyakuten: Tip {
    var title: Text {
        Text("機能更新")
    }
    var message: Text? {
        Text("CZ前半パートでの逆転当選率のカウント機能を追加しました")
    }
    var image: Image? {
        Image(systemName: "exclamationmark.bubble")
    }
}
