//
//  HHorseLoopView.swift
//  GeniusPera
//
//  Created by Flyer Free on 2025/6/23.
//

import Foundation
import SDCycleScrollView
import Masonry

class HomeHorceItem: UICollectionViewCell {
        
    var hlabel = UILabel()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        hlabel.textColor = .black
        hlabel.font = UIFont.systemFont(ofSize: 14)
        contentView.addSubview(hlabel)
        hlabel.mas_makeConstraints { make in
            make?.left.mas_equalTo()(15)
            make?.centerY.equalTo()(self)
        }
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}


class HHorseLoopView: UIView, SDCycleScrollViewDelegate {
    
    var cyclescrollView =  SDCycleScrollView()
    
    var loops: [String] = []
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        self.layer.cornerRadius = 10
        self.clipsToBounds = true
        self.backgroundColor = .white
        
        cyclescrollView.autoScrollTimeInterval = 5.0;
        cyclescrollView.scrollDirection = .vertical;
        cyclescrollView.onlyDisplayText = true;
        cyclescrollView.backgroundColor = .white
        cyclescrollView.delegate = self
        addSubview(cyclescrollView)
        cyclescrollView.mas_makeConstraints {
            $0?.edges.equalTo()(self)
        }

    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
    func cycleScrollView(_ cycleScrollView: SDCycleScrollView!, didScrollTo index: Int) {
        
    }
    
    func customCollectionViewCellClass(for view: SDCycleScrollView!) -> AnyClass! {
      
        HomeHorceItem.self
    }
    
    
    
    func setupCustomCell(_ cell: UICollectionViewCell!, for index: Int, cycleScrollView view: SDCycleScrollView!) {
       
        guard let item = cell as? HomeHorceItem, index < loops.count else {
            return
        }
        
        item.hlabel.text = loops[index]
        
    }
    
    
}
