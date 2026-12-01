//
//  BarcodeCustomButtonsViewController.swift
//  ScanbotSDK Examples
//

import UIKit
import ScanbotBarcodeScannerSDK

class BarcodeCustomButtonsViewController: UIViewController {

    // The instance of the scanner view controller.
    var scannerViewController: SBSDKBarcodeScannerViewController!

    override func viewDidLoad() {
        super.viewDidLoad()

        // Create the scanner view controller instance.
        self.scannerViewController = SBSDKBarcodeScannerViewController(parentViewController: self,
                                                                       parentView: self.view,
                                                                       configuration: SBSDKBarcodeScannerConfiguration(),
                                                                       delegate: self)

        let camera = self.scannerViewController.camera
        let runtime = self.scannerViewController.viewModel.runtime

        // The first button switches the torch, the second one stops and restarts the barcode recognition.
        let torchButton = UIButton(configuration: .filled(), primaryAction: UIAction(title: "Torch") { _ in
            if camera.isTorchAvailable {
                camera.isTorchLightEnabled.toggle()
            }
        })
        let pauseButton = UIButton(configuration: .filled(), primaryAction: UIAction(title: "Pause") { _ in
            runtime.isScanningEnabled.toggle()
        })
        let buttons = UIStackView(arrangedSubviews: [torchButton, pauseButton])
        buttons.spacing = 16
        buttons.translatesAutoresizingMaskIntoConstraints = false

        // Add the buttons after the scanner, so they lie on top of the camera preview and receive the taps.
        self.view.addSubview(buttons)
        NSLayoutConstraint.activate([
            buttons.centerXAnchor.constraint(equalTo: self.view.centerXAnchor),
            buttons.bottomAnchor.constraint(equalTo: self.view.safeAreaLayoutGuide.bottomAnchor, constant: -24)
        ])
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
