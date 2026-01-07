//
//  GeniusAlertController.swift
//  GeniusPera
//
//  Created by lian on 2025/4/28.
//

import Foundation

@objcMembers class GeniusAlertController: UIViewController {
    
    public var finishCallback: (([String: Any]) -> Void)?

    fileprivate var geniusView = UIView()
    
    var geniusTop = UIImageView()
    
    var geniusContent = UIView()
    
    override init(nibName nibNameOrNil: String?, bundle nibBundleOrNil: Bundle?) {
        super.init(nibName: nibNameOrNil, bundle: nibBundleOrNil)
        modalPresentationStyle = .overFullScreen
        modalTransitionStyle = .crossDissolve

    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .clear
    
        let backgroundView = UIView()
        backgroundView.backgroundColor = ComColorManager.color(withHex: 0x000000, alpha: 0.6)
        view.addSubview(backgroundView)
        backgroundView.mas_makeConstraints {
            $0?.edges.equalTo()(view)
        }
        
        geniusView.backgroundColor = .clear
        view.addSubview(geniusView)
        geniusView.mas_makeConstraints {
            $0?.left.mas_equalTo()(37)
            $0?.right.mas_equalTo()(-36)
            $0?.centerY.equalTo()(view)?.offset()(12)
        }
        
        geniusView.addSubview(geniusTop)
        geniusTop.mas_makeConstraints {
            $0?.top.leading().trailing().equalTo()(geniusView)
            $0?.height.equalTo()(geniusTop.mas_width)?.multipliedBy()(94.0/302.0)
        }
        
        geniusContent.backgroundColor = .white
        geniusView.addSubview(geniusContent)
        geniusContent.mas_makeConstraints {
            $0?.left.right().equalTo()(geniusView)
            $0?.top.equalTo()(geniusTop.mas_bottom)
            $0?.bottom.equalTo()(geniusView)
        }
        
        let close = UIButton()
        close.setImage(UIImage(named: "Btn_Close"), for: .normal)
        view.addSubview(close)
        close.mas_makeConstraints {
            $0?.right.equalTo()(geniusView)
            $0?.bottom.equalTo()(geniusView.mas_top)?.offset()(-2)
        }
        close.addTarget(self, action: #selector(closeView), for: .touchUpInside)
        
        geniusContentView()
    }
    
    @objc func geniusContentView() {
        finishCallback?([:])
    }
    
    @objc func closeView() {
        dismiss(animated: true, completion: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
}
