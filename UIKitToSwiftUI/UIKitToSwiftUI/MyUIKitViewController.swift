//
//  MyUIKitViewController.swift
//  UIKitToSwiftUI
//
//  Created by Giorgi Amiranashvili on 21.08.25.
//

import UIKit

final class MyUIKitViewController: UIViewController {
    private let greetingLabel = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
    }

    private func setupView() {
        view.backgroundColor = UIColor.systemTeal.withAlphaComponent(0.2)
        greetingLabel.textAlignment = .center
        greetingLabel.font = UIFont.boldSystemFont(ofSize: 24)
        greetingLabel.textColor = UIColor.systemMint
        greetingLabel.adjustsFontSizeToFitWidth = true
        greetingLabel.numberOfLines = 2
        greetingLabel.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(greetingLabel)

        NSLayoutConstraint.activate([
            greetingLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            greetingLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            greetingLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            greetingLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20)
        ])
    }

    func updateLabel(text: String) {
        greetingLabel.text = text
    }
}
