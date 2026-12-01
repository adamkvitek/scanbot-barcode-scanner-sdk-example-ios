//
//  BarcodeTypeViewFinderSwiftUIView.swift
//  ScanbotSDK Examples
//

import SwiftUI
import ScanbotBarcodeScannerSDK

struct BarcodeTypeViewFinderSwiftUIView: View {

    @State private var model = try? SBSDKBarcodeScannerViewModel(scannerConfiguration: SBSDKBarcodeScannerConfiguration())

    // The variable to switch between 1D and 2D barcodes.
    @State private var scansOneD = true

    var body: some View {
        if let model {
            SBSDKScannerView(model: model)
                .ignoresSafeArea()
                .overlay(alignment: .bottom) {
                    Picker("Barcode type", selection: $scansOneD) {
                        Text("1D barcodes").tag(true)
                        Text("2D codes").tag(false)
                    }
                    .pickerStyle(.segmented)
                    .fixedSize()
                    .padding(24)
                }
                .onAppear {
                    // Enable the view finder.
                    model.configuration.viewFinder.isViewFinderEnabled = true
                    apply(scansOneD: scansOneD, to: model)
                }
                .onChange(of: scansOneD) { newValue in
                    apply(scansOneD: newValue, to: model)
                }
        }
    }

    func apply(scansOneD: Bool, to model: SBSDKBarcodeScannerViewModel) {

        // Make the view finder wide and flat for 1D barcodes, and square for 2D codes.
        model.configuration.viewFinder.aspectRatio =
            scansOneD ? SBSDKAspectRatio(width: 3, height: 1) : SBSDKAspectRatio(width: 1, height: 1)

        // Accept only the matching barcode formats.
        let formatConfiguration = SBSDKBarcodeFormatCommonConfiguration(formats: scansOneD ? SBSDKBarcodeFormats.oned : SBSDKBarcodeFormats.twod)
        model.configuration.scannerConfiguration = SBSDKBarcodeScannerConfiguration(barcodeFormatConfigurations: [formatConfiguration])
    }
}

#Preview {
    BarcodeTypeViewFinderSwiftUIView()
}
