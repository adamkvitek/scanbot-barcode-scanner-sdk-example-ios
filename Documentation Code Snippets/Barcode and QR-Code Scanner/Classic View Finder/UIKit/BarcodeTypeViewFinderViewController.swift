//
//  BarcodeTypeViewFinderViewController.swift
//  ScanbotSDK Examples
//

import UIKit
import ScanbotBarcodeScannerSDK

class BarcodeTypeViewFinderViewController: UIViewController {

    // The instance of the scanner view controller.
    var scannerViewController: SBSDKBarcodeScannerViewController!

    // The control to switch between 1D and 2D barcodes.
    let typeControl = UISegmentedControl(items: ["1D barcodes", "2D codes"])

    override func viewDidLoad() {
        super.viewDidLoad()

        // Create the scanner view controller instance.
        self.scannerViewController = SBSDKBarcodeScannerViewController(parentViewController: self,
                                                                       parentView: self.view,
                                                                       configuration: SBSDKBarcodeScannerConfiguration(),
                                                                       delegate: self)

        // Enable the view finder.
        self.scannerViewController.viewModel.configuration.viewFinder.isViewFinderEnabled = true

        // Add the control after the scanner, so it lies on top of the camera preview.
        self.typeControl.selectedSegmentIndex = 0
        self.typeControl.addTarget(self, action: #selector(typeChanged), for: .valueChanged)
        self.typeControl.translatesAutoresizingMaskIntoConstraints = false
        self.view.addSubview(self.typeControl)
        NSLayoutConstraint.activate([
            self.typeControl.centerXAnchor.constraint(equalTo: self.view.centerXAnchor),
            self.typeControl.bottomAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.bottomAnchor, constant: -24)
        ])

        self.typeChanged()
    }

    @objc func typeChanged() {

        let scansOneD = self.typeControl.selectedSegmentIndex == 0

        // Make the view finder wide and flat for 1D barcodes, and square for 2D codes.
        self.scannerViewController.viewModel.configuration.viewFinder.aspectRatio =
            scansOneD ? SBSDKAspectRatio(width: 3, height: 1) : SBSDKAspectRatio(width: 1, height: 1)

        // Accept only the matching barcode formats.
        let formatConfiguration = SBSDKBarcodeFormatCommonConfiguration(formats: scansOneD ? SBSDKBarcodeFormats.oned : SBSDKBarcodeFormats.twod)
        self.scannerViewController.setConfiguration(SBSDKBarcodeScannerConfiguration(barcodeFormatConfigurations: [formatConfiguration]))
    }
}

extension BarcodeTypeViewFinderViewController: SBSDKBarcodeScannerViewControllerDelegate {

    func barcodeScannerController(_ controller: SBSDKBarcodeScannerViewController,
                                  didScanBarcodes codes: [SBSDKBarcodeItem]) {
        // Process the detected barcodes.
        print(codes)
    }

    func barcodeScannerController(_ controller: SBSDKBarcodeScannerViewController,
                                  didFailScanning error: any Error) {
        // Handle the error.
        print("Error scanning barcode: \(error.localizedDescription)")
    }
}
