//
//  BarcodeFrontCameraSwiftUIView.swift
//  ScanbotSDK Examples
//

import SwiftUI
import ScanbotBarcodeScannerSDK

struct BarcodeFrontCameraSwiftUIView: View {

    // Start the scanner with the front camera.
    @State private var model = try? SBSDKBarcodeScannerViewModel(
        scannerConfiguration: SBSDKBarcodeScannerConfiguration(),
        cameraConfiguration: SBSDKBarcodeScannerViewModel.defaultCameraConfiguration(device: .defaultFrontFacingCamera))

    var body: some View {
        if let model {
            SBSDKScannerView(model: model)
                .ignoresSafeArea()
                .overlay(alignment: .bottom) {
                    // Switch between the front and back camera while the scanner runs.
                    Button("Flip camera") {
                        model.camera.flipCamera()
                    }
                    .buttonStyle(.borderedProminent)
                    .padding(.bottom, 24)
                }
        }
    }
}

#Preview {
    BarcodeFrontCameraSwiftUIView()
}
