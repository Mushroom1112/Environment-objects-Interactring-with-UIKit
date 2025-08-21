//
//  ViewController.swift
//  HostingTask1
//
//  Created by Giorgi Amiranashvili on 21.08.25.
//

import UIKit
import SwiftUI

final class ViewController: UIViewController {
    private var isAppears: Bool = true
    private var navigationButton = UIButton(type: .system)
    private var presentButton = UIButton(type: .system)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViews()
    }
    
    private func setupViews() {
        view.backgroundColor = UIColor.systemMint
        setupNavigationButton()
        configureConstraints()
    }
    
    @objc func ButtonTapped(_ sender: UIButton) {
        let swiftUIView = SomeView()
        let hostingController = UIHostingController(rootView: swiftUIView)
        
        switch sender.tag {
        case 1:
            navigationController?.pushViewController(hostingController, animated: true)
        case 2:
            present(hostingController, animated: true)
        default:
            print("Not possible to see the view")
        }
    }
    
    private func setupNavigationButton() {
        let buttons = [navigationButton, presentButton]
        for button in buttons {
            button.setTitleColor(.white, for: .normal)
            button.backgroundColor = UIColor.blue
            button.layer.cornerRadius = 10
            button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 18)
            button.titleLabel?.adjustsFontSizeToFitWidth = true
            button.translatesAutoresizingMaskIntoConstraints = false
        }
        navigationButton.setTitle("Navigate", for: .normal)
        presentButton.setTitle("Present", for: .normal)
        navigationButton.tag = 1
        presentButton.tag = 2

        navigationButton.addTarget(self, action: #selector(ButtonTapped), for: .touchUpInside)
        presentButton.addTarget(self, action: #selector(ButtonTapped), for: .touchUpInside)
    }
    
    private func configureConstraints() {
        view.addSubview(navigationButton)
        view.addSubview(presentButton)
        
        NSLayoutConstraint.activate([
            navigationButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            navigationButton.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            navigationButton.heightAnchor.constraint(equalToConstant: 40),
            navigationButton.widthAnchor.constraint(equalToConstant: 120),
            
            presentButton.topAnchor.constraint(equalTo: navigationButton.bottomAnchor, constant: 20),
            presentButton.leadingAnchor.constraint(equalTo: navigationButton.leadingAnchor),
            presentButton.trailingAnchor.constraint(equalTo: navigationButton.trailingAnchor),
            presentButton.heightAnchor.constraint(equalToConstant: 40)
            
        ])
    }
}
