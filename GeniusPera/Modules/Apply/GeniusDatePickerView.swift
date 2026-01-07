//
//  GeniusDatePickerView.swift
//  GeniusPera
//
//  Created by lian on 2025/4/29.
//

import Foundation

@objcMembers class GeniusDatePickerView: GeniusAlertController {

    var currentDate: String = ""
    
    let dateFormate: DateFormatter = {
        let formate = DateFormatter()
        formate.dateFormat = "yyyy-MM-dd"
        return formate
    }()
    
    let picker = UIDatePicker()
    
    override func geniusContentView() {
        
        geniusTop.image = UIImage(named: "idntifyconfirm")
        
        let geniuslabl = ViewHelper.initTextColor(ComColorManager.color(withHex: 0x000000, alpha: 1), font: UIFont.systemFont(ofSize: 15), sview: view) ?? UILabel()
        geniuslabl.text = ""
        geniuslabl.numberOfLines = 0
        
        let geniusBtn = ViewHelper.initBtnColor(ComColorManager.color(withHex: 0x000000, alpha: 1), font: UIFont.boldSystemFont(ofSize: 15), bgColor: ComColorManager.color(withHex: 0xFFCF4A, alpha: 1), sview: view) ?? UIButton()
        geniusBtn.setTitle("Confirm", for: .normal)
        
        geniusContent.addSubview(geniuslabl)
        geniuslabl.mas_makeConstraints {
            $0?.top.equalTo()(geniusContent.mas_top)?.offset()(24)
            $0?.left.mas_equalTo()(16)
            $0?.right.mas_equalTo()(-16)
        }
        
        picker.datePickerMode = .date
        picker.maximumDate = Date()
        picker.preferredDatePickerStyle = .wheels
        picker.locale = Locale(identifier: "id-ID")
        geniusContent.addSubview(picker)
        picker.mas_makeConstraints {
            $0?.top.equalTo()(geniuslabl.mas_bottom)?.offset()(24)
            $0?.left.right().equalTo()(geniuslabl)
            $0?.height.mas_equalTo()(280)
        }
        picker.date = dateFormate.date(from: currentDate) ?? Date()
        
        geniusContent.addSubview(geniusBtn)
        geniusBtn.mas_makeConstraints {
            $0?.top.equalTo()(picker.mas_bottom)?.offset()(24)
            $0?.left.mas_equalTo()(16)
            $0?.right.mas_equalTo()(-16)
            $0?.height.mas_equalTo()(44)
            $0?.bottom.mas_equalTo()(-25)
        }
        
        geniusBtn.addTarget(self, action: #selector(geniusBtnClick), for: .touchUpInside)
        
        geniusContent.addRoundedCorners([.bottomLeft, .bottomRight], withRadii: CGSize(width: 12, height: 12))

    }
   
}

extension GeniusDatePickerView {
    
    @objc func geniusBtnClick() {
        let dates = dateFormate.string(from: picker.date)
        dismiss(animated: true) { [weak self] in
            self?.finishCallback?(["date": dates])
        }
        

    }
    
}
