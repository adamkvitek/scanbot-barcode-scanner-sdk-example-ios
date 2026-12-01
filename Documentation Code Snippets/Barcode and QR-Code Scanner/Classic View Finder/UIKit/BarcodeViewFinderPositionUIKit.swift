//
//  BarcodeViewFinderPositionUIKit.swift
//  ScanbotSDK Examples
//

import UIKit
import ScanbotBarcodeScannerSDK

func configureViewFinderPosition(of scannerViewController: SBSDKBarcodeScannerViewController) {

    let viewFinder = scannerViewController.viewModel.configuration.viewFinder
    viewFinder.isViewFinderEnabled = true
    viewFinder.aspectRatio = SBSDKAspectRatio(width: 1, height: 1)

    // The view finder is centered in the area that the insets leave free.
    // 300 extra points at the bottom move it 150 points up.
    viewFinder.minimumInset = UIEdgeInsets(top: 20, left: 20, bottom: 320, right: 20)
}
