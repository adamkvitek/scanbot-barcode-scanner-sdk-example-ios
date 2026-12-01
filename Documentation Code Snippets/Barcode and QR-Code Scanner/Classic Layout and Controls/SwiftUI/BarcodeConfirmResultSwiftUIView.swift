//
//  BarcodeConfirmResultSwiftUIView.swift
//  ScanbotSDK Examples
//

import SwiftUI
import ScanbotBarcodeScannerSDK

struct BarcodeConfirmResultSwiftUIView: View {

    @State private var model = try? SBSDKBarcodeScannerViewModel(scannerConfiguration: SBSDKBarcodeScannerConfiguration())
    @State private var isShowingAlert = false

    var body: some View {
        if let model {
            SBSDKScannerView(model: model)
                .ignoresSafeArea()
                .onReceive(model.frameEngine.events) { event in
                    if case .validResult = event {

                        // Stop the barcode recognition after a result. The camera preview keeps running.
                        model.runtime.isScanningEnabled = false
                        isShowingAlert = true
                    }
                }
                .alert("Barcode scanned", isPresented: $isShowingAlert) {
                    Button("Scan next") {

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
