//
//  ver4130.swift
//  SetteiSaCountApp
//
//  Created by 横田徹 on 2026/12/02.
//

import Foundation
import SwiftUI
import TipKit

//////////////////
// Tip：更新情報（機種追加／機能追加の告知）
//////////////////
struct tipVer4130UpdateInfo: Tip {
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
struct tipVer4130: Tip {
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
// Tip：streetFighter6 モード移行率
//////////////////
struct tipVer4130Sf6ModeChange: Tip {
    var title: Text {
        Text("情報更新")
    }
    var message: Text? {
        Text("モード移行率を追加しました")
    }
    var image: Image? {
        Image(systemName: "exclamationmark.bubble")
    }
}


//////////////////
// Tip：sao2 規定ゲーム数の短縮抽選
//////////////////
struct tipVer4130Sao2Tanshuku: Tip {
    var title: Text {
        Text("機能更新")
    }
    var message: Text? {
        Text("規定ゲーム数の短縮抽選のカウント機能を追加しました")
    }
    var image: Image? {
        Image(systemName: "exclamationmark.bubble")
    }
}
