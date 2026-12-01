//
//  BarcodeScannerInLayoutSwiftUIView.swift
//  ScanbotSDK Examples
//

import SwiftUI
import ScanbotBarcodeScannerSDK

struct BarcodeScannerInLayoutSwiftUIView: View {

    @State private var model = try? SBSDKBarcodeScannerViewModel(scannerConfiguration: SBSDKBarcodeScannerConfiguration())

    var body: some View {
        if let model {
            // The frame sets the size of the camera preview, the clip shape rounds its corners.
            SBSDKScannerView(model: model)
                .frame(height: 300)
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .padding()
        }
    }
}

#Preview {
    BarcodeScannerInLayoutSwiftUIView()
}
