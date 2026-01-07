//
//  GeniusGuideView.swift
//  GeniusPera
//
//  Created by lian on 2025/4/22.
//

import Foundation
import UIKit
import Masonry

class GeniusGuideView: UIView, UIScrollViewDelegate {
    
    let guide1 = UIImageView(image: UIImage(named: "guide1"))
    
    let guide2 = UIImageView(image: UIImage(named: "guide2"))
        
    let geniuScroll = UIScrollView()
    
    let geniuStack = UIStackView()
    
    let geniuNext = UIButton()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        geniuScroll.isPagingEnabled = true
        geniuScroll.bounces = false
        geniuScroll.delegate = self
        addSubview(geniuScroll)
        geniuScroll.mas_makeConstraints {
            $0?.edges.equalTo()(self)
        }
        
        geniuScroll.addSubview(geniuStack)
        geniuStack.mas_makeConstraints {
            $0?.edges.equalTo()(geniuScroll)
            $0?.height.equalTo()(geniuScroll)
        }
        
        for view in [guide1, guide2] {
            view.contentMode = .scaleAspectFill
            geniuStack.addArrangedSubview(view)
            view.mas_makeConstraints {
                $0?.width.mas_equalTo()(UIScreen.main.bounds.size.width)
            }
        }
        
        geniuNext.backgroundColor = GeniusTool.geniusColor("#FFCF4A")
        geniuNext.setTitle("Next", for: .normal)
        geniuNext.setTitleColor(GeniusTool.geniusColor("#333333"), for: .normal)
        geniuNext.titleLabel?.font = .boldSystemFont(ofSize: 16)
        geniuNext.layer.cornerRadius = 8
        addSubview(geniuNext)
        geniuNext.mas_makeConstraints {
            $0?.bottom.mas_equalTo()(-bottomSafeArea - 35)
            $0?.left.mas_equalTo()(16)
            $0?.right.mas_equalTo()(-16)
            $0?.height.mas_equalTo()(56)
        }
        geniuNext.addTarget(self, action: #selector(geniuNextClick), for: .touchUpInside)
        
    }
    
    @objc func geniuNextClick() {
        if geniuScroll.contentOffset.x/UIScreen.main.bounds.size.width == 0 {
            geniuScroll.setContentOffset(CGPoint(x: UIScreen.main.bounds.size.width, y: 0), animated: true)
        } else {
            
            UserDefaults.standard.set(true, forKey: "GeniusPeraGuide")
            UserDefaults.standard.synchronize()
            
            removeFromSuperview()
        }
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        if geniuScroll.contentOffset.x/UIScreen.main.bounds.size.width == 0 {
            geniuNext.setTitle("Next", for: .normal)
        } else {
            geniuNext.setTitle("Enter", for: .normal)
        }
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}


