//
//  BarcodeTypeViewFinderUIKit.swift
//  ScanbotSDK Examples
//

import UIKit
import ScanbotBarcodeScannerSDK

func configureViewFinderForOneDBarcodes(of scannerViewController: SBSDKBarcodeScannerViewController) {

    // Make the view finder wide and flat.
    let viewFinder = scannerViewController.viewModel.configuration.viewFinder
    viewFinder.isViewFinderEnabled = true
    viewFinder.aspectRatio = SBSDKAspectRatio(width: 3, height: 1)

    // Accept only 1D barcodes.
    let formatConfiguration = SBSDKBarcodeFormatCommonConfiguration(formats: SBSDKBarcodeFormats.oned)
    scannerViewController.setConfiguration(SBSDKBarcodeScannerConfiguration(barcodeFormatConfigurations: [formatConfiguration]))
}
