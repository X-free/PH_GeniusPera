//
//  GeniusBankConrimView.swift
//  GeniusPera
//
//  Created by lian on 2025/5/1.
//

import Foundation

@objcMembers class GeniusBankConrimView: GeniusAlertController {

    var bankNo = ""
    
    override func geniusContentView() {
        
        geniusTop.image = UIImage(named: "bankheader")
        
        let geniuslabl = ViewHelper.initTextColor(ComColorManager.color(withHex: 0x000000, alpha: 1), font: UIFont.systemFont(ofSize: 15), sview: view) ?? UILabel()
        geniuslabl.text = "Please confirm wheeelhe  bank card number is conrrect?"
        geniuslabl.numberOfLines = 0
        
        let geniusBtn = ViewHelper.initBtnColor(ComColorManager.color(withHex: 0x000000, alpha: 1), font: UIFont.boldSystemFont(ofSize: 15), bgColor: ComColorManager.color(withHex: 0xFFCF4A, alpha: 1), sview: view) ?? UIButton()
        geniusBtn.setTitle("Confirm", for: .normal)
        
        geniusContent.addSubview(geniuslabl)
        geniuslabl.mas_makeConstraints {
            $0?.top.equalTo()(geniusContent.mas_top)?.offset()(24)
            $0?.left.mas_equalTo()(16)
            $0?.right.mas_equalTo()(-16)
        }
        
        let geniustack = UIStackView()
        geniustack.axis = .vertical
        geniustack.distribution = .fill
        geniustack.spacing = 16
        geniustack.alignment = .fill
        geniusContent.addSubview(geniustack)
        geniustack.mas_makeConstraints {
            $0?.left.right().equalTo()(geniuslabl)
            $0?.top.equalTo()(geniuslabl.mas_bottom)?.offset()(24)
        }
        
        let geniusnumber = ViewHelper.initTextColor(ComColorManager.color(withHex: 0x62666A, alpha: 1), font: UIFont.systemFont(ofSize: 15), sview: view) ?? UILabel()
        geniusnumber.text = "Bank card number"
        geniusnumber.numberOfLines = 0
        geniustack.addArrangedSubview(geniusnumber)
        geniustack.setCustomSpacing(8, after: geniusnumber)
        
        guard let view = Bundle.main.loadNibNamed("GeniusCommonInput", owner: nil)?.first as? GeniusCommonInput else {
            return
        }
        view.geniusField?.text = bankNo;
        view.isUserInteractionEnabled = false
        view.geniusControl?.isUserInteractionEnabled = false
        geniustack.addArrangedSubview(view)
       
        geniusContent.addSubview(geniusBtn)
        geniusBtn.mas_makeConstraints {
            $0?.top.equalTo()(geniustack.mas_bottom)?.offset()(24)
            $0?.left.mas_equalTo()(16)
            $0?.right.mas_equalTo()(-16)
            $0?.height.mas_equalTo()(44)
            $0?.bottom.mas_equalTo()(-25)
        }
        
        geniusBtn.addTarget(self, action: #selector(geniusBtnClick), for: .touchUpInside)
        
        geniusContent.addRoundedCorners([.bottomLeft, .bottomRight], withRadii: CGSize(width: 12, height: 12))

    }
    
}

extension GeniusBankConrimView {
    
    
    @objc func geniusBtnClick() {
        dismiss(animated: true, completion: {[weak self] in
            self?.finishCallback?([:])
        })
    }
    
}
