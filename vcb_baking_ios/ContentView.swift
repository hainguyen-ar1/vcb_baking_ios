//
//  ContentView.swift
//  vcb_baking_ios
//
//  Created by HaiNguyen on 16/4/26.
//

import SwiftUI

struct ContentView: View {
    @State private var showFlutter = false

    var body: some View {
        VStack(spacing: 24) {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)

            Text("Hello, world!")

            Button {
                showFlutter = true
            } label: {
                Label("Mở VCB Module", systemImage: "arrow.right.circle.fill")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 14)
                    .background(Color(red: 0, green: 0.478, blue: 0.243))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
        }
        .padding()
        .fullScreenCover(isPresented: $showFlutter) {
            FlutterScreen()
        }
    }
}

#Preview {
    ContentView()
}
