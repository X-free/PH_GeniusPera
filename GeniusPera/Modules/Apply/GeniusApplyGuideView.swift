//
//  GeniusApplyGuideView.swift
//  GeniusPera
//
//  Created by lian on 2025/4/28.
//

import Foundation

@objcMembers class GeniusApplyGuideView: GeniusAlertController {
  
    var type = 11
        
    override func geniusContentView() {
        
        geniusTop.image = UIImage(named: "idenguide")
        
        let geniuslabl = ViewHelper.initTextColor(ComColorManager.color(withHex: 0x000000, alpha: 1), font: UIFont.systemFont(ofSize: 15), sview: view) ?? UILabel()
        geniuslabl.text = type == 11 ? "Please submit certification according to the example to avoid blurring,obstruction,andreflection" : "Aim your face at the screen and take a photo to avoid obstruction"
        geniuslabl.numberOfLines = 0
        
        let geniusBtn = ViewHelper.initBtnColor(ComColorManager.color(withHex: 0x000000, alpha: 1), font: UIFont.boldSystemFont(ofSize: 15), bgColor: ComColorManager.color(withHex: 0xFFCF4A, alpha: 1), sview: view) ?? UIButton()
        geniusBtn.setTitle("Confirm", for: .normal)
        
        geniusContent.addSubview(geniuslabl)
        geniuslabl.mas_makeConstraints {
            $0?.top.equalTo()(geniusContent.mas_top)?.offset()(24)
            $0?.left.mas_equalTo()(16)
            $0?.right.mas_equalTo()(-16)
        }
        
        let geniusGuide = ViewHelper.initImageCompontUI(type == 11 ? "frontguide" : "faceguide", corner: 0) ?? UIImageView()
        geniusContent.addSubview(geniusGuide)
        geniusGuide.mas_makeConstraints {
            $0?.top.equalTo()(geniuslabl.mas_bottom)?.offset()(24)
            $0?.left.right().equalTo()(geniuslabl)
            $0?.height.equalTo()(geniusGuide.mas_width)?.multipliedBy()(157.0/270.0)
        }
        
        let geniusWarn = ViewHelper.initTextColor(ComColorManager.color(withHex: 0x000000, alpha: 1), font: UIFont.systemFont(ofSize: 15), sview: view) ?? UILabel()
        geniusWarn.text = "Demonstration is wrong"
        geniusWarn.textAlignment = .center
        geniusContent.addSubview(geniusWarn)
        geniusWarn.mas_makeConstraints {
            $0?.top.equalTo()(geniusGuide.mas_bottom)?.offset()(8)
            $0?.centerX.equalTo()(geniusContent)
        }
        
        let geniusWrong = ViewHelper.initImageCompontUI(type == 11 ? "frontwrong" : "facewrong", corner: 0) ?? UIImageView()
        geniusContent.addSubview(geniusWrong)
        geniusWrong.mas_makeConstraints {
            $0?.top.equalTo()(geniusWarn.mas_bottom)?.offset()(24)
            $0?.left.right().equalTo()(geniuslabl)
            $0?.height.equalTo()(geniusWrong.mas_width)?.multipliedBy()(47.0/270.0)
        }
        
        geniusContent.addSubview(geniusBtn)
        geniusBtn.mas_makeConstraints {
            $0?.top.equalTo()(geniusWrong.mas_bottom)?.offset()(24)
            $0?.left.mas_equalTo()(16)
            $0?.right.mas_equalTo()(-16)
            $0?.height.mas_equalTo()(44)
            $0?.bottom.mas_equalTo()(-25)
        }
        
        geniusBtn.addTarget(self, action: #selector(geniusBtnClick), for: .touchUpInside)
        
        geniusContent.addRoundedCorners([.bottomLeft, .bottomRight], withRadii: CGSize(width: 12, height: 12))

    }
    
   
}

extension GeniusApplyGuideView {
    @objc func geniusBtnClick() {
        
        dismiss(animated: true) { [weak self] in
            self?.finishCallback?([:])
        }
        

    }
    
}
