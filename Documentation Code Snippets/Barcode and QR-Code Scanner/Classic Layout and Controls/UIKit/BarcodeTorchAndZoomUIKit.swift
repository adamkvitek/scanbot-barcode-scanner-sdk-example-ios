//
//  BarcodeTorchAndZoomUIKit.swift
//  ScanbotSDK Examples
//

import UIKit
import ScanbotBarcodeScannerSDK

func configureTorchAndZoom(of scannerViewController: SBSDKBarcodeScannerViewController) {

    let camera = scannerViewController.camera

    // Limit the zoom to 1x to 4x and start at 2x.
    camera.zoomRange = SBSDKZoomRange(minZoom: 1, maxZoom: 4)
    camera.setZoom(2, animated: false)

    // Disable the pinch and double-tap zoom gestures.
    camera.isPinchToZoomEnabled = false
    camera.isDoubleTapToZoomEnabled = false

    // Turn on the torch on devices that have one.
    if camera.isTorchAvailable {
        camera.isTorchLightEnabled = true
    }
}
