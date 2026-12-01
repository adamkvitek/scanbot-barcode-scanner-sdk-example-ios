//
//  BarcodeScannerInLayoutViewController.swift
//  ScanbotSDK Examples
//

import UIKit
import ScanbotBarcodeScannerSDK

class BarcodeScannerInLayoutViewController: UIViewController {

    // The instance of the scanner view controller.
    var scannerViewController: SBSDKBarcodeScannerViewController!

    let titleLabel = UILabel()

    // The container view that sets the size and position of the camera preview.
    let cameraContainer = UIView()

    override func viewDidLoad() {
        super.viewDidLoad()

        self.view.backgroundColor = .systemBackground
        self.titleLabel.text = "Scan the product"
        self.titleLabel.font = .preferredFont(forTextStyle: .title2)

        // Round the corners of the camera preview.
        self.cameraContainer.layer.cornerRadius = 16
        self.cameraContainer.clipsToBounds = true

        for subview in [self.titleLabel, self.cameraContainer] {
            subview.translatesAutoresizingMaskIntoConstraints = false
            self.view.addSubview(subview)
        }
        NSLayoutConstraint.activate([
            self.titleLabel.topAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.topAnchor, constant: 16),
            self.titleLabel.leadingAnchor.constraint(equalTo: self.view.layoutMarginsGuide.leadingAnchor),
            self.cameraContainer.topAnchor.constraint(equalTo: self.titleLabel.bottomAnchor, constant: 16),
            self.cameraContainer.leadingAnchor.constraint(equalTo: self.view.layoutMarginsGuide.leadingAnchor),
            self.cameraContainer.trailingAnchor.constraint(equalTo: self.view.layoutMarginsGuide.trailingAnchor),
            self.cameraContainer.heightAnchor.constraint(equalToConstant: 300)
        ])

        // Create the scanner view controller instance. The camera preview fills the container and follows its size.
        self.scannerViewController = SBSDKBarcodeScannerViewController(parentViewController: self,
                                                                       parentView: self.cameraContainer,
                                                                       configuration: SBSDKBarcodeScannerConfiguration(),
                                                                       delegate: self)
    }
}

extension BarcodeScannerInLayoutViewController: SBSDKBarcodeScannerViewControllerDelegate {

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
