//
//  zegapainClass.swift
//  SetteiSaCountApp
//
//  Created by 横田徹.
//

import Foundation
import SwiftUI
import Combine

class Zegapain: ObservableObject {
    // -------
    // 通常時
    // -------

    func resetNormal() {
        minusCheck = false
    }

    // --------
    // 初当り
    // --------

    func resetFirstHit() {
        minusCheck = false
    }

    // -----------
    // 共通
    // -----------
    let machineName: String = "ゼーガペイン"
    @AppStorage("zegapainMinusCheck") var minusCheck: Bool = false
    @AppStorage("zegapainSelectedMemory") var selectedMemory = "メモリー1"

    func resetAll() {
        resetNormal()
        resetFirstHit()
    }
}


class ZegapainMemory1: ObservableObject {
    @AppStorage("zegapainMemoMemory1") var memo = ""
    @AppStorage("zegapainDateMemory1") var dateDouble = 0.0
}


class ZegapainMemory2: ObservableObject {
    @AppStorage("zegapainMemoMemory2") var memo = ""
    @AppStorage("zegapainDateMemory2") var dateDouble = 0.0
}


class ZegapainMemory3: ObservableObject {
    @AppStorage("zegapainMemoMemory3") var memo = ""
    @AppStorage("zegapainDateMemory3") var dateDouble = 0.0
}
