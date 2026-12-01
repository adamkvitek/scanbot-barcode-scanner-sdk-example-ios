//
//  BarcodeViewFinderColorsUIKit.swift
//  ScanbotSDK Examples
//

import UIKit
import ScanbotBarcodeScannerSDK

func configureViewFinderColors(of scannerViewController: SBSDKBarcodeScannerViewController) {

    let viewFinder = scannerViewController.viewModel.configuration.viewFinder
    viewFinder.isViewFinderEnabled = true

    // Set the color of the area around the view finder: dark blue with 70% opacity.
    viewFinder.backgroundColor = UIColor(red: 0.05, green: 0.10, blue: 0.30, alpha: 0.7)

    // Draw only the corners of the view finder, in orange.
    viewFinder.style = .corners
    viewFinder.lineColor = .systemOrange
    viewFinder.lineWidth = 6
    viewFinder.lineCornerRadius = 20
}
