//
//  BarcodeTypeViewFinderSwiftUI.swift
//  ScanbotSDK Examples
//

import SwiftUI
import ScanbotBarcodeScannerSDK

func configureViewFinderForOneDBarcodes(of model: SBSDKBarcodeScannerViewModel) {

    // Make the view finder wide and flat.
    let viewFinder = model.configuration.viewFinder
    viewFinder.isViewFinderEnabled = true
    viewFinder.aspectRatio = SBSDKAspectRatio(width: 3, height: 1)

    // Accept only 1D barcodes.
    let formatConfiguration = SBSDKBarcodeFormatCommonConfiguration(formats: SBSDKBarcodeFormats.oned)
    model.configuration.scannerConfiguration = SBSDKBarcodeScannerConfiguration(barcodeFormatConfigurations: [formatConfiguration])
}
