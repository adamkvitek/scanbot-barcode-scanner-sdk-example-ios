//
//  BarcodeScannerModelHolderSwiftUIView.swift
//  ScanbotSDK Examples
//

import SwiftUI
import ScanbotBarcodeScannerSDK

// Holds the scanner model. `@StateObject` creates the holder once per view identity,
// even when a parent view re-renders and re-creates the view's struct.
class BarcodeScannerModelHolder: ObservableObject {
    let model = try? SBSDKBarcodeScannerViewModel(scannerConfiguration: SBSDKBarcodeScannerConfiguration())
}

struct BarcodeScannerModelHolderSwiftUIView: View {

    @StateObject private var holder = BarcodeScannerModelHolder()

    var body: some View {
        if let model = holder.model {
            SBSDKScannerView(model: model)
        }
    }
}

#Preview {
    BarcodeScannerModelHolderSwiftUIView()
}
