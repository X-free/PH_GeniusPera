//
//  GeniusIdentiFixView.swift
//  GeniusPera
//
//  Created by lian on 2025/4/29.
//

import Foundation
//import RxCocoa
import Alamofire

@objcMembers class GeniusIdentiFixView: GeniusAlertController {
    
    var pronged = ""
    
    var jackie = ""
    
    var uploadModel: HighIdenImageModel?
    
    override func geniusContentView() {
        
        geniusTop.image = UIImage(named: "idntifyconfirm")
        
        let geniuslabl = ViewHelper.initTextColor(ComColorManager.color(withHex: 0x000000, alpha: 1), font: UIFont.systemFont(ofSize: 15), sview: view) ?? UILabel()
        geniuslabl.text = uploadModel?.bombastic ?? ""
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
        
        for (idx, item) in (uploadModel?.colonist ?? []).enumerated() {
            let geniuslabl = ViewHelper.initTextColor(ComColorManager.color(withHex: 0x000000, alpha: 1), font: UIFont.systemFont(ofSize: 15), sview: view) ?? UILabel()
            geniuslabl.text = item.lisa
            geniuslabl.numberOfLines = 0
            geniustack.addArrangedSubview(geniuslabl)
            geniustack.setCustomSpacing(8, after: geniuslabl)
            
            guard let view = Bundle.main.loadNibNamed("GeniusCommonInput", owner: nil)?.first as? GeniusCommonInput else {
                return
            }
            geniustack.addArrangedSubview(view)
            view.geniusField?.text = item.johnson
            view.geniusField?.tag = idx
            view.endBlock = { tx in
                item.johnson = tx
            }
            
//            view.geniusField?.delegate = self
//            _ = view.geniusField?.rx.text.orEmpty.asObservable().subscribe { tx in
//                item.johnson = tx
//            }
            
            if 2 == idx {
                view.geniusControl?.isHidden = false
                view.geniusRow?.isHidden = false
                view.block = {[weak self] field in
                    let picker = GeniusDatePickerView()
                    picker.currentDate = item.johnson
                    picker.finishCallback = { ss in
                        if let date = ss["date"] as? String {
                            view.geniusField?.text = date
                            item.johnson = date
                        }
                    }
                    self?.present(picker, animated: true)
                }
            }
            
        }
        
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
    
    @objc func geniusBtnClick() {
        
        view.endEditing(true)
        
        var dicts: [String: String] = [:]
        for (idx, item) in (uploadModel?.colonist ?? []).enumerated() {
            dicts.updateValue(item.johnson, forKey: item.mediawiki)
        }
        dicts.updateValue(jackie, forKey: "jackie")
        dicts.updateValue(pronged, forKey: "pronged")
        dicts.updateValue("11", forKey: "edited")
        
        HighToastMsg.showHUD()
        
        let urlRequest = HightNetWorkTool.shared.request(url: "banner/foundation", method: .post, parameters: dicts)
        
        AF.request(urlRequest)
            .validate()
            .responseData {[weak self] response in
                
                HighToastMsg.dismissHUD()
                
                switch response.result {
                case .success(let data):
                    guard let decoded = HightResPonse<HighIdenModel>.deserialize(from: data) else {
                        return
                    }
                    
                    guard decoded.codeType == .success else {
                        HighToastMsg.toast(decoded.powered)

                        return
                    }
                    
                    self?.dismiss(animated: true, completion: {
                        self?.finishCallback?([:])
                    })
                    
                    
                case .failure(let error):
                    
                    
                    HighToastMsg.dismissHUD()
                    
                    
                }
            }
        
        
    }
    
    
//    func textFieldDidEndEditing(_ textField: UITextField) {
//        
//        
//        guard let item = uploadModel?.colonist[textField.tag] else {
//            
//            return
//        }
//        
//        item.johnson = textField.text ?? ""
//        
//    }
}
