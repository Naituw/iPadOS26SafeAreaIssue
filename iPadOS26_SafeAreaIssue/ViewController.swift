//
//  ViewController.swift
//  iPadOS26_SafeAreaIssue
//
//  Created by Wu Tian on 2025/10/23.
//

import UIKit

class HideStatusBarViewController: UIViewController {
    override var prefersStatusBarHidden: Bool { true }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .yellow
        
        showLabel("This view controller hides the status bar.")

        setupPushButtons()
    }
}

class ShowStatusBarViewController: UIViewController {
    override var prefersStatusBarHidden: Bool { false }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .green
        
        showLabel("This view controller shows the status bar.")
        
        setupPushButtons()
    }
}

extension UIViewController {
    func showLabel(_ text: String) {
        let label = UILabel(frame: view.bounds)
        label.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        label.text = text
        label.textAlignment = .center
        view.addSubview(label)
    }
    
    func setupPushButtons() {
        navigationItem.leftItemsSupplementBackButton = true
        navigationItem.leftBarButtonItem = .init(primaryAction: UIAction(title: "Push Hide", handler: { [weak self] _ in
            self?.navigationController?.pushViewController(HideStatusBarViewController(), animated: true)
        }))
        navigationItem.rightBarButtonItem = .init(primaryAction: UIAction(title: "Push Show", handler: { [weak self] _ in
            self?.navigationController?.pushViewController(ShowStatusBarViewController(), animated: true)
        }))
    }
}
