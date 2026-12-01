//
//  BarcodeConfirmResultViewController.swift
//  ScanbotSDK Examples
//

import UIKit
import ScanbotBarcodeScannerSDK

class BarcodeConfirmResultViewController: UIViewController {

    // The instance of the scanner view controller.
    var scannerViewController: SBSDKBarcodeScannerViewController!

    override func viewDidLoad() {
        super.viewDidLoad()

        // Create the scanner view controller instance.
        self.scannerViewController = SBSDKBarcodeScannerViewController(parentViewController: self,
                                                                       parentView: self.view,
                                                                       configuration: SBSDKBarcodeScannerConfiguration(),
                                                                       delegate: self)
    }
}

extension BarcodeConfirmResultViewController: SBSDKBarcodeScannerViewControllerDelegate {

    func barcodeScannerController(_ controller: SBSDKBarcodeScannerViewController,
                                  didScanBarcodes codes: [SBSDKBarcodeItem]) {

        // Ignore a result that arrives after the scanner was paused.
        guard let barcode = codes.first, controller.viewModel.runtime.isScanningEnabled else { return }

        // Stop the barcode recognition after the first result. The camera preview keeps running.
        controller.viewModel.runtime.isScanningEnabled = false

        let alert = UIAlertController(title: barcode.text, message: barcode.format.name, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Scan next", style: .default) { _ in
            // Restart the barcode recognition when the user confirms.
            controller.viewModel.runtime.isScanningEnabled = true
        })
        self.present(alert, animated: true)
    }

    func barcodeScannerController(_ controller: SBSDKBarcodeScannerViewController,
                                  didFailScanning error: any Error) {
        // Handle the error.
        print("Error scanning barcode: \(error.localizedDescription)")
    }
}
