//
//  GeniusAddrsPickerView.swift
//  GeniusPera
//
//  Created by lian on 2025/4/29.
//

import Foundation

@objcMembers class GeniusAddrsPickerView: GeniusAlertController, UIPickerViewDelegate, UIPickerViewDataSource {

    var list: [HighAddrModel] = GeniusAddrTool.share.list {
        didSet {
            picker.reloadAllComponents()
        }
    }
    
    let picker = UIPickerView()
    
    var addTitle: String = ""
    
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
        picker.delegate = self
        picker.dataSource = self
        geniusContent.addSubview(picker)
        picker.mas_makeConstraints {
            $0?.top.equalTo()(geniuslabl.mas_bottom)?.offset()(24)
            $0?.left.right().equalTo()(geniuslabl)
            $0?.height.mas_equalTo()(280)
        }
        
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

        picker.reloadAllComponents()
    }
    
}

extension GeniusAddrsPickerView {
    
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        1
    }
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        list.count
    }
    
    func pickerView(_ pickerView: UIPickerView, rowHeightForComponent component: Int) -> CGFloat {
        44
    }
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        list[row].calgaryherald
    }
    
}

extension GeniusAddrsPickerView {
    
    @objc func geniusBtnClick() {

        let row = picker.selectedRow(inComponent: 0)
        
        guard row < list.count else {
            return
        }
        
        if addTitle.isEmpty {
            addTitle += list[row].calgaryherald
        } else {
            addTitle = addTitle + "|" + list[row].calgaryherald
        }
        
        if list[row].utc.count == 0 {
            dismiss(animated: true) { [weak self] in
                self?.finishCallback?(["title": self?.addTitle])
            }
            return
        }
        
        picker.selectRow(0, inComponent: 0, animated: false)
        list = list[row].utc
    }
    
}
