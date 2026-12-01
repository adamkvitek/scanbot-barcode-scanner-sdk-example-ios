//
//  BarcodeCameraPlaceholderSwiftUIView.swift
//  ScanbotSDK Examples
//

import SwiftUI
import ScanbotBarcodeScannerSDK

struct BarcodeCameraPlaceholderSwiftUIView: View {

    @State private var model = try? SBSDKBarcodeScannerViewModel(scannerConfiguration: SBSDKBarcodeScannerConfiguration())
    @State private var hasFirstFrame = false

    var body: some View {
        if let model {
            ZStack {
                SBSDKScannerView(model: model)

                // Cover the camera preview until the scanner has processed its first camera frame.
                if !hasFirstFrame {
                    Color.indigo
                        .overlay(Text("Starting the camera…").foregroundColor(.white))
                        .transition(.opacity)
                }
            }
            .ignoresSafeArea()
            .onReceive(model.frameEngine.events) { event in
                // Fade out the placeholder at the first event that isn't a failure.
                if case .failure = event { return }
                if !hasFirstFrame {
                    withAnimation(.easeOut(duration: 0.3)) { hasFirstFrame = true }
                }
            }
        }
    }
}

#Preview {
    BarcodeCameraPlaceholderSwiftUIView()
}
