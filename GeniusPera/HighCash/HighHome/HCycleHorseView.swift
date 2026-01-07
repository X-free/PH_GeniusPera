//
//  HCycleHorseView.swift
//  GeniusPera
//
//  Created by Flyer Free on 2025/6/23.
//

import Foundation
import SwiftUI



struct HCycleHorseView: UIViewRepresentable {
   
    var loops: [String] = []
    
    func makeUIView(context: Context) -> HHorseLoopView {
        let view = HHorseLoopView()
       
        return view
    }
    
    func updateUIView(_ uiView: HHorseLoopView, context: Context) {
        uiView.loops = loops
        uiView.cyclescrollView.titlesGroup = loops
    }
    
}
