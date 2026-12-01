//
//  BarcodeViewFinderSizeUIKit.swift
//  ScanbotSDK Examples
//

import UIKit
import ScanbotBarcodeScannerSDK

func configureViewFinderSize(of scannerViewController: SBSDKBarcodeScannerViewController) {

    let viewFinder = scannerViewController.viewModel.configuration.viewFinder

    // Enable the view finder. The scanner reads only the barcodes inside it.
    viewFinder.isViewFinderEnabled = true

    // Make the view finder three times as wide as it is high.
    viewFinder.aspectRatio = SBSDKAspectRatio(width: 3, height: 1)

    // Keep at least 24 points between the view finder and the edges of the camera preview.
    viewFinder.minimumInset = UIEdgeInsets(top: 24, left: 24, bottom: 24, right: 24)

    // Limit the width on large screens, in points.
    viewFinder.maxWidth = 500
}
