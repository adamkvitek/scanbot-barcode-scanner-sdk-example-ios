//
//  BarcodeCustomButtonsSwiftUIView.swift
//  ScanbotSDK Examples
//

import SwiftUI
import ScanbotBarcodeScannerSDK

struct BarcodeCustomButtonsSwiftUIView: View {

    @State private var model = try? SBSDKBarcodeScannerViewModel(scannerConfiguration: SBSDKBarcodeScannerConfiguration())
    @State private var isPaused = false

    var body: some View {
        if let model {
            ZStack(alignment: .bottom) {
                SBSDKScannerView(model: model)
                    .ignoresSafeArea()

                // Views after the scanner in the ZStack lie on top of the camera preview and receive the taps.
                HStack(spacing: 16) {
                    Button("Torch") {
                        if model.camera.isTorchAvailable {
                            model.camera.isTorchLightEnabled.toggle()
                        }
                    }
                    Button(isPaused ? "Resume" : "Pause") {
                        isPaused.toggle()

                        // Stop or restart the barcode recognition. The camera preview keeps running.
                        model.runtime.isScanningEnabled = !isPaused
                    }
                }
                .buttonStyle(.borderedProminent)
                .padding(.bottom, 24)
            }
        }
    }
}

#Preview {
    BarcodeCustomButtonsSwiftUIView()
}
