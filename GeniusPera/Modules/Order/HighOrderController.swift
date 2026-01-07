//
//  HighOrderController.swift
//  GeniusPera
//
//  Created by Flyer Free on 2025/7/6.
//

import Foundation
import Alamofire
import MJRefresh

class HighOrderController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    var soon = "4"
    
    var list: [[String: Any]] = []
    
    var mainModel: HighUtcListModel?
    
    lazy var tableView: UITableView = {
        let table = UITableView()
        table.delegate = self
        table.dataSource = self
        table.backgroundColor = .clear
        table.contentInsetAdjustmentBehavior = .never
        table.height = UITableView.automaticDimension
        table.register(GeniusOrderTableViewCell.self, forCellReuseIdentifier: NSStringFromClass(GeniusOrderTableViewCell.self))
        return table
    }()
    
    let highLbl: UILabel = {
        let lbl = UILabel()
        lbl.text = "Order"
        lbl.textColor = ComColorManager.color(withHex: 0x000000, alpha: 1)
        lbl.font = .boldSystemFont(ofSize: 16)
        lbl.textAlignment = .center
        return lbl
    }()
    
    let eview: HighEmptView = {
        let v = HighEmptView()
        return v
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = ComColorManager.color(withHex: 0xFFEDEB, alpha: 1)
        
        let topbg = UIImageView(image: UIImage(named: "hightop"))
        view.addSubview(topbg)
        topbg.mas_makeConstraints {
            $0?.top.leading().trailing().equalTo()(view)
            $0?.height.equalTo()(view.mas_width)?.multipliedBy()(410.0/375.0)
        }
        
        view.addSubview(highLbl)
        highLbl.mas_makeConstraints {
            $0?.centerX.equalTo()(view)
            $0?.top.mas_equalTo()(safeTop + 17)
        }
        
        if let menu = Bundle.main.loadNibNamed("GeniusMenuBarView", owner: self, options: nil)?.first as? GeniusMenuBarView {
            
            if let temp = menu.geniusAll {
                menu.geniusbtn = temp
            }
            menu.frame = .init(x: 0, y: safeTop + 44, width: UIScreen.main.bounds.width, height: 50)
            view.addSubview(menu)
            menu.menuBlcok = {[weak self] type in
                self?.soon = type
                self?.hightPeraData()
            }
        }
        
        view.addSubview(tableView)
        tableView.mas_makeConstraints {
            $0?.top.mas_equalTo()(safeTop + 92)
            $0?.left.mas_equalTo()(15)
            $0?.right.mas_equalTo()(-15)
            $0?.bottom.mas_equalTo()(-bottomSafeArea - 75)
        }
        
        tableView.addSubview(eview)
        eview.mas_makeConstraints {
            $0?.center.equalTo()(tableView)
            $0?.size.mas_equalTo()(CGSize(width: 109, height: 135))
        }
        
        tableView.mj_header = MJRefreshStateHeader(refreshingBlock: {[weak self] in
            self?.hightPeraData()
        })
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        hightPeraData()
    }
    
    func hightPeraData() {
        
        let urlRequest = HightNetWorkTool.shared.request(url: "banner/license", method: .post, parameters: ["soon": soon])
        
        AF.request(urlRequest)
            .validate()
            .responseData { [weak self] response in
                
                self?.tableView.mj_header?.endRefreshing()
                
                switch response.result {
                case .success(let data):
                    
                    
                    if let jsonString = String(data: response.data ?? Data(), encoding: .utf8) {
                        print(jsonString)
                    }
                    
                    guard let decoded = HightResPonse<HighUtcListModel>.deserialize(from: data) else {
                        return
                    }
                    
                    guard decoded.codeType == .success else {
                        return
                    }
                    
//                    print("返回结果：\(decoded.toJSONString() ?? "")")
                    
                    self?.mainModel = decoded.statementmobile
                    
                    self?.eview.isHidden = (self?.mainModel?.utc.count ?? 0) > 0
                    
                    self?.tableView.reloadData()
                     
                case .failure(let error):
                    
//                    print("错误结果：\(error)")
                    
                    let statusCode = response.response?.statusCode ?? -1
                    
                    
                }
            }
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
      
        return mainModel?.utc.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: NSStringFromClass(GeniusOrderTableViewCell.self)) as? GeniusOrderTableViewCell, let data = mainModel?.utc[indexPath.section] as? HighUtcListItem else {
            return UITableViewCell()
        }
        
        cell.geniusIcon.sd_setImage(with: URL(string: data.canadaproposed))
        
        cell.geniusLabel.text = data.annexationsproposed
        
        cell.geniusAmount.text = data.dailyhive
                
        cell.geniusTerm.text = data.offer
        
        cell.geniuStutus.setTitle(data.canadapolitical, for: .normal)
        
        cell.agrreUrl = data.lyndsay
        
        if data.lyndsay.count > 0 {
            cell.geniuAgree.isHidden = false
            cell.geniuAgree.setTitle(data.eh, for: .normal)
        } else {
            cell.geniuAgree.isHidden = true
        }
        
        for view in cell.geniustack.arrangedSubviews {
            view.removeFromSuperview()
            cell.geniustack.removeArrangedSubview(view)
            
        }
        
        for mario in data.mario {
            
            if let geniusLabel = ViewHelper.initTextColor(ComColorManager.color(withHexString: "#323436"), font: UIFont.systemFont(ofSize: 14)) {
                geniusLabel.text = mario.comparative + ": " + mario.canseco
                cell.geniustack.addArrangedSubview(geniusLabel)
                geniusLabel.mas_makeConstraints {
                    $0?.height.mas_equalTo()(20)
                }
            }
           
        }
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
       guard let data = mainModel?.utc[indexPath.section] as? HighUtcListItem else {
            return
        }
        
        if data.separatists.contains("http") {
            let web = GeniusWebController()
            web.targetURL = data.separatists
            AppCommon.push(web, animated: true)
        } else {
            let web = GeniusDetailViewController()
            web.jackie = data.anytime
            AppCommon.push(web, animated: true)
        }
    }
    
}
