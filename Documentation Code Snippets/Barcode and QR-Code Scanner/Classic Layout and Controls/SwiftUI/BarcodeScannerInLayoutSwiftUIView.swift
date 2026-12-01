//
//  BarcodeScannerInLayoutSwiftUIView.swift
//  ScanbotSDK Examples
//

import SwiftUI
import ScanbotBarcodeScannerSDK

struct BarcodeScannerInLayoutSwiftUIView: View {

    @State private var model = try? SBSDKBarcodeScannerViewModel(scannerConfiguration: SBSDKBarcodeScannerConfiguration())

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Scan the product")
                .font(.title2)

            if let model {
                // The frame sets the size of the camera preview, the clip shape rounds its corners.
                SBSDKScannerView(model: model)
                    .frame(height: 300)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
            }

            Spacer()
        }
        .padding()
    }
}

#Preview {
    BarcodeScannerInLayoutSwiftUIView()
}
