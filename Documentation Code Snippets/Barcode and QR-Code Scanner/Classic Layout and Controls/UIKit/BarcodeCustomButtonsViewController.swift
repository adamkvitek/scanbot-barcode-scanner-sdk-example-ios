//
//  BarcodeCustomButtonsViewController.swift
//  ScanbotSDK Examples
//

import UIKit
import ScanbotBarcodeScannerSDK

class BarcodeCustomButtonsViewController: UIViewController {

    // The instance of the scanner view controller.
    var scannerViewController: SBSDKBarcodeScannerViewController!

    let torchButton = UIButton(configuration: .filled())
    let pauseButton = UIButton(configuration: .filled())

    override func viewDidLoad() {
        super.viewDidLoad()

        // Create the scanner view controller instance.
        self.scannerViewController = SBSDKBarcodeScannerViewController(parentViewController: self,
                                                                       parentView: self.view,
                                                                       configuration: SBSDKBarcodeScannerConfiguration(),
                                                                       delegate: self)

        self.torchButton.setTitle("Torch", for: .normal)
        self.torchButton.addTarget(self, action: #selector(toggleTorch), for: .touchUpInside)
        self.pauseButton.setTitle("Pause", for: .normal)
        self.pauseButton.addTarget(self, action: #selector(togglePause), for: .touchUpInside)

        let buttons = UIStackView(arrangedSubviews: [self.torchButton, self.pauseButton])
        buttons.spacing = 16
        buttons.translatesAutoresizingMaskIntoConstraints = false

        // Add the buttons after the scanner, so they lie on top of the camera preview and receive the taps.
        self.view.addSubview(buttons)
        NSLayoutConstraint.activate([
            buttons.centerXAnchor.constraint(equalTo: self.view.centerXAnchor),
            buttons.bottomAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.bottomAnchor, constant: -24)
        ])
    }

    @objc func toggleTorch() {
        let camera = self.scannerViewController.camera
        if camera.isTorchAvailable {
            camera.isTorchLightEnabled.toggle()
        }
    }

    @objc func togglePause() {
        let runtime = self.scannerViewController.viewModel.runtime

        // Stop or restart the barcode recognition. The camera preview keeps running.
        runtime.isScanningEnabled.toggle()
        self.pauseButton.setTitle(runtime.isScanningEnabled ? "Pause" : "Resume", for: .normal)
    }
}

extension BarcodeCustomButtonsViewController: SBSDKBarcodeScannerViewControllerDelegate {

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
