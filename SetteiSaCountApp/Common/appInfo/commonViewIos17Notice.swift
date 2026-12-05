//
//  commonViewIos17Notice.swift
//  SetteiSaCountApp
//
//  Created by 横田徹 on 2026/12/05.
//

import SwiftUI

// iOS 17 サポート終了のお知らせ（iOS 17 の端末でホーム表示時に半画面シートで出す）
struct commonViewIos17Notice: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    // タイトル
                    Label("iOS 17 のサポート終了のお知らせ", systemImage: "exclamationmark.triangle.fill")
                        .font(.title3.bold())
                        .foregroundStyle(Color.orange)

                    // 本文
                    VStack(alignment: .leading, spacing: 8) {
                        Text("2027年以降のアップデートから、このアプリは iOS 18 以降が必要になります。")
                        Text("iOS 17 のままでも今のバージョンは引き続き使えますが、新機種の追加などのアップデートは届かなくなります。")
                        Text("お使いの iPhone は iOS 18 に更新できます。")
                    }

                    // 更新手順
                    VStack(alignment: .leading, spacing: 4) {
                        Text("更新の手順")
                            .font(.headline)
                        Text("「設定」→「一般」→「ソフトウェア・アップデート」")
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color(UIColor.secondarySystemGroupedBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }
                .padding()
            }
            .background(Color(UIColor.systemGroupedBackground))
            .navigationTitle("お知らせ")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        dismiss()
                    } label: {
                        Text("閉じる")
                    }
                }
            }
        }
        .presentationDetents([.medium, .large])
    }
}

#Preview {
    Text("ホーム")
        .sheet(isPresented: .constant(true)) {
            commonViewIos17Notice()
        }
}
