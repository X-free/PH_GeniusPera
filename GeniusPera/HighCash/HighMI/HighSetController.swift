//
//  HighSetController.swift
//  GeniusPera
//
//  Created by Flyer Free on 2025/7/6.
//

import Foundation
import SwiftUI

class HighSetController: BaseViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        let swiftUIview = HightSetView()
        
        let hostingVC = UIHostingController(rootView: swiftUIview)
        addChild(hostingVC)
        view.addSubview(hostingVC.view)
        
        hostingVC.view.translatesAutoresizingMaskIntoConstraints = false
        hostingVC.view.topAnchor.constraint(equalTo: view.topAnchor).isActive = true
        hostingVC.view.leadingAnchor.constraint(equalTo: view.leadingAnchor).isActive = true
        hostingVC.view.trailingAnchor.constraint(equalTo: view.trailingAnchor).isActive = true
        hostingVC.view.bottomAnchor.constraint(equalTo: view.bottomAnchor).isActive = true
        
        hostingVC.didMove(toParent: self)
        
        layoutNavigationBar()

    }
    
}
