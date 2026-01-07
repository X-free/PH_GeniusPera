//
//  HighDelAccController.swift
//  GeniusPera
//
//  Created by Flyer Free on 2025/7/6.
//

import Foundation
import SwiftUI

@objcMembers class HighDelAccController: UIViewController {
   
    public var finishCallback: (([String: Any]) -> Void)?

    override init(nibName nibNameOrNil: String?, bundle nibBundleOrNil: Bundle?) {
        super.init(nibName: nibNameOrNil, bundle: nibBundleOrNil)
        modalPresentationStyle = .overFullScreen
        modalTransitionStyle = .crossDissolve
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .clear
        let swiftUIview = HighDelAccView { [weak self] _ in
            self?.dismiss(animated: false) { [weak self] in
                self?.finishCallback?([:])
            }
        }
        
        let hostingVC = UIHostingController(rootView: swiftUIview)
        addChild(hostingVC)
        view.addSubview(hostingVC.view)
        hostingVC.view.backgroundColor = .clear
        
        hostingVC.view.translatesAutoresizingMaskIntoConstraints = false
        hostingVC.view.topAnchor.constraint(equalTo: view.topAnchor).isActive = true
        hostingVC.view.leadingAnchor.constraint(equalTo: view.leadingAnchor).isActive = true
        hostingVC.view.trailingAnchor.constraint(equalTo: view.trailingAnchor).isActive = true
        hostingVC.view.bottomAnchor.constraint(equalTo: view.bottomAnchor).isActive = true
        
        hostingVC.didMove(toParent: self)
        
    }
    
}
