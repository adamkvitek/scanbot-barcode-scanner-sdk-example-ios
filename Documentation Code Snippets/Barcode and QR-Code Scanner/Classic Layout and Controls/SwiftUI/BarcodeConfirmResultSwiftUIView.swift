//
//  BarcodeConfirmResultSwiftUIView.swift
//  ScanbotSDK Examples
//

import SwiftUI
import ScanbotBarcodeScannerSDK

struct BarcodeConfirmResultSwiftUIView: View {

    @State private var model = try? SBSDKBarcodeScannerViewModel(scannerConfiguration: SBSDKBarcodeScannerConfiguration())
    @State private var scannedText: String?

    var body: some View {
        if let model {
            SBSDKScannerView(model: model)
                .ignoresSafeArea()
                .onReceive(model.frameEngine.events) { event in
                    guard case .validResult(let result, _) = event, scannedText == nil,
                          let barcode = result.barcodes.first else { return }

                    // Stop the barcode recognition after the first result. The camera preview keeps running.
                    model.runtime.isScanningEnabled = false
                    scannedText = barcode.text
                }
                .alert(scannedText ?? "", isPresented: Binding(get: { scannedText != nil }, set: { _ in })) {
                    Button("Scan next") {
                        scannedText = nil

                        // Restart the barcode recognition when the user confirms.
                        model.runtime.isScanningEnabled = true
                    }
                }
        }
    }
}

#Preview {
    BarcodeConfirmResultSwiftUIView()
}
