//
//  ver4140.swift
//  SetteiSaCountApp
//
//  Created by 横田徹 on 2026/12/13.
//

import Foundation
import SwiftUI
import TipKit

//////////////////
// Tip：更新情報（機種追加／機能追加の告知）
//////////////////
struct tipVer4140UpdateInfo: Tip {
    var title: Text {
        Text("機種追加！")
//        Text("機能追加！")
    }
    var message: Text? {
        Text("・ゼーガペイン\n・アサルトリリィ")
    }
    var image: Image? {
        Image(systemName: "star")
    }
}


//////////////////
// Tip：
//////////////////
struct tipVer4140: Tip {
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
// Tip：SAO2 デスガン選択率
//////////////////
struct tipVer4140Sao2DeathGun: Tip {
    var title: Text {
        Text("機能更新")
    }
    var message: Text? {
        Text("デスガン選択率のカウント機能を追加しました")
    }
    var image: Image? {
        Image(systemName: "exclamationmark.bubble")
    }
}
