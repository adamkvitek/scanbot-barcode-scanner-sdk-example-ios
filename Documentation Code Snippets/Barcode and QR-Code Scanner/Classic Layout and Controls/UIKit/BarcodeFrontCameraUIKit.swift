//
//  BarcodeFrontCameraUIKit.swift
//  ScanbotSDK Examples
//

import UIKit
import ScanbotBarcodeScannerSDK

func switchToFrontCamera(_ scannerViewController: SBSDKBarcodeScannerViewController) {

    // Switch the running scanner to the front camera.
    scannerViewController.camera.device = .defaultFrontFacingCamera
}
