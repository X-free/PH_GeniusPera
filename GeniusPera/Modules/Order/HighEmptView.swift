//
//  HighEmptView.swift
//  GeniusPera
//
//  Created by Flyer Free on 2025/7/6.
//

import Foundation


class HighEmptView: UIStackView {
    
    
    let highIcon: UIImageView = {
        let ic = UIImageView(image: UIImage(named: "geniusempty"))
        return ic
    }()
    
    let highLbl: UILabel = {
        let lbl = UILabel()
        lbl.text = "NO ORDERS"
        lbl.textColor = ComColorManager.color(withHex: 0x323742, alpha: 1)
        lbl.font = .systemFont(ofSize: 14)
        lbl.textAlignment = .center
        return lbl
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        self.distribution = .equalCentering
        self.alignment = .center
        self.axis = .vertical
        
        self.spacing = 5
        
        addArrangedSubview(highIcon)
        highIcon.mas_makeConstraints {
            $0?.size.mas_equalTo()(CGSize(width: 109, height: 117))
        }
        addArrangedSubview(highLbl)
        
    }
    
    required init(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
    
}
