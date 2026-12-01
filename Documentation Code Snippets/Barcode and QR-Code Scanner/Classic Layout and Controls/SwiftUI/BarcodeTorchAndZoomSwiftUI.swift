//
//  BarcodeTorchAndZoomSwiftUI.swift
//  ScanbotSDK Examples
//

import SwiftUI
import ScanbotBarcodeScannerSDK

func configureTorchAndZoom(of model: SBSDKBarcodeScannerViewModel) {

    let camera = model.camera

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
