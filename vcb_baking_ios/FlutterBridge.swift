//
//  FlutterBridge.swift
//  vcb_baking_ios
//

import SwiftUI
import Flutter

// Singleton giữ FlutterEngine để tránh tạo nhiều lần (tốn tài nguyên)
class FlutterEngineManager {
    static let shared = FlutterEngineManager()

    let engine: FlutterEngine

    private init() {
        engine = FlutterEngine(name: "vcb_module_engine")
        engine.run(withEntrypoint: nil)
        GeneratedPluginRegistrant.register(with: engine)
    }
}

// UIViewControllerRepresentable để dùng FlutterViewController trong SwiftUI
struct FlutterModuleView: UIViewControllerRepresentable {
    let route: String?

    init(route: String? = nil) {
        self.route = route
    }

    func makeUIViewController(context: Context) -> FlutterViewController {
        let engine = FlutterEngineManager.shared.engine
        let flutterVC = FlutterViewController(engine: engine, nibName: nil, bundle: nil)
        if let route = route {
            engine.navigationChannel.invokeMethod("pushRoute", arguments: route)
        }
        return flutterVC
    }

    func updateUIViewController(_ uiViewController: FlutterViewController, context: Context) {}
}

// SwiftUI wrapper có nút đóng
struct FlutterScreen: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack(alignment: .topLeading) {
            FlutterModuleView()
                .ignoresSafeArea()

            Button {
                dismiss()
            } label: {
                Image(systemName: "xmark.circle.fill")
                    .font(.title)
                    .foregroundStyle(.white)
                    .shadow(radius: 4)
                    .padding()
            }
        }
    }
}
