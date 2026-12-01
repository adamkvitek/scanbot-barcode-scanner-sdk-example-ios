//
//  BarcodeCameraPlaceholderViewController.swift
//  ScanbotSDK Examples
//

import UIKit
import Combine
import ScanbotBarcodeScannerSDK

class BarcodeCameraPlaceholderViewController: UIViewController {

    // The instance of the scanner view controller.
    var scannerViewController: SBSDKBarcodeScannerViewController!

    let placeholder = UILabel()
    var firstFrameSubscription: AnyCancellable?

    override func viewDidLoad() {
        super.viewDidLoad()

        // Create the scanner view controller instance.
        self.scannerViewController = SBSDKBarcodeScannerViewController(parentViewController: self,
                                                                       parentView: self.view,
                                                                       configuration: SBSDKBarcodeScannerConfiguration(),
                                                                       delegate: self)

        // Cover the camera preview until the scanner has processed its first camera frame.
        self.placeholder.text = "Starting the camera…"
        self.placeholder.textAlignment = .center
        self.placeholder.textColor = .white
        self.placeholder.backgroundColor = .systemIndigo
        self.placeholder.frame = self.view.bounds
        self.placeholder.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        self.view.addSubview(self.placeholder)

        // Fade out the placeholder at the first event that isn't a failure.
        self.firstFrameSubscription = self.scannerViewController.viewModel.frameEngine.events
            .first { event in
                if case .failure = event { return false }
                return true
            }
            .receive(on: DispatchQueue.main)
            .sink { [weak self] _ in
                UIView.animate(withDuration: 0.3) { self?.placeholder.alpha = 0 }
            }
    }
}

extension BarcodeCameraPlaceholderViewController: SBSDKBarcodeScannerViewControllerDelegate {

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
