//
//  HighPageView.swift
//  GeniusPera
//
//  Created by Flyer Free on 2025/6/23.
//

import SwiftUI
import Alamofire
import SDWebImageSwiftUI

let HWidth = UIScreen.main.bounds.width

let HHight = UIScreen.main.bounds.height


var safeTop = UIApplication.shared.windows.first?.windowScene?.statusBarManager?.statusBarFrame.size.height ?? 0

var safeBottom = UIApplication.shared.delegate?.window??.safeAreaInsets.bottom ?? 0

func ratio(w: CGFloat = 0) -> CGFloat {return (HWidth - 2 * w)/(375.0 - 2 * w) }


struct HighPageView: View {
    
    @State var loops:[String] = []
    
    @State var mainModel: HighMainModel?
    
    @State var conModel: HighControversiesseparatism?
    
    @State var slist: [HighControversiesseparatism] = []
    
    @State var indicators = false
    
    @State var showSetting = true
    
    var body: some View {
        
        ZStack(alignment: .top) {
            
            Image("hightop")
                .resizable()
                .renderingMode(.original)
                .aspectRatio(contentMode: .fill)
                .edgesIgnoringSafeArea(.all)
                .frame(width: HWidth * ratio(), height: 410 * ratio())
                .scaledToFill()
            
            RefreshableScrollView(showsIndicators: indicators) { done in
                hightPeraData()
                done()
            } content: {
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 0) {
                        
                        Spacer().frame(height: safeTop + 18)
                        
                        if slist.count == 0 {
                            HCycleHorseView(loops: mainModel?.available ?? [])
                                .frame(width: HWidth - 30, height: 32)
                        }
                        
                        Button {
                            hightPeraGoData(jackie: conModel?.statessecessionist ?? "")
                        } label: {
                            ZStack {
                                Image("Bill")
                                    .resizable()
                                    .renderingMode(.original)
                                    .aspectRatio(contentMode: .fill)
                                    .edgesIgnoringSafeArea(.all)
                                    .frame(width: HWidth - 30, height: 248 * ratio(w: 15))
                                    .scaledToFill()
                                
                                VStack (alignment: .leading, spacing: 0) {
                                    Text(conModel?.unificationspan ?? "")
                                        .multilineTextAlignment(.leading)
                                        .font(.system(size: 14, weight: .bold))
                                        .foregroundStyle(Color("#FF742A"))
                                        .padding(.top, 25 * ratio())
                                        .padding(.leading, 22)
                                    Text(conModel?.americanismpolitical ?? "")
                                        .multilineTextAlignment(.leading)
                                        .font(.system(size: 36, weight: .bold))
                                        .foregroundStyle(Color("#1B1C1D"))
                                        .padding(.top, 12 * ratio())
                                        .padding(.leading, 22)
                                    HStack {
                                        VStack {
                                            Text(conModel?.relationsirredentism ?? "")
                                                .multilineTextAlignment(.leading)
                                                .font(.system(size: 12, weight: .regular))
                                                .foregroundStyle(Color("#80868B"))
                                            Text(conModel?.statesnational ?? "")
                                                .multilineTextAlignment(.leading)
                                                .font(.system(size: 16, weight: .bold))
                                                .foregroundStyle(Color("#ED8642"))
                                        }
                                        .frame(maxWidth: .infinity)
                                        .frame(height: 50)
                                        .background(Color("#F9FAFE"))
                                        .padding(.leading, 20)
                                        
                                        Spacer().frame(width: 20)
                                        
                                        VStack {
                                            Text(conModel?.irredentism ?? "")
                                                .multilineTextAlignment(.leading)
                                                .font(.system(size: 12, weight: .regular))
                                                .foregroundStyle(Color("#80868B"))
                                            Text(conModel?.categories ?? "")
                                                .multilineTextAlignment(.leading)
                                                .font(.system(size: 16, weight: .bold))
                                                .foregroundStyle(Color("#ED8642"))
                                        }
                                        .frame(maxWidth: .infinity)
                                        .frame(height: 50)
                                        .background(Color("#F9FAFE"))
                                        .padding(.trailing, 20)
                                        
                                    }
                                    .frame(maxWidth: .infinity, maxHeight: 50)
                                    .padding(.top, 15 * ratio())
                                    
                                    Spacer().frame(height: 12 * ratio())
                                    
                                    HStack(alignment: .center) {
                                        
                                        HStack {
                                            Text(conModel?.canadapolitical ?? "")
                                                .multilineTextAlignment(.leading)
                                                .font(.system(size: 16, weight: .bold))
                                                .foregroundStyle(Color("#000000"))
                                        }
                                        .frame(width: 306 * ratio(), height: 44)
                                        .background(Color("#FFCF4A"))
                                        .cornerRadius(12)
                                    }
                                    .padding(.leading, 20 * ratio())
                                    .padding(.trailing, 20 * ratio())
                                    
                                    Spacer().frame(maxWidth: .infinity)
                                }
                                .frame(width: HWidth - 30, height: 248 * ratio(w: 15))
                                
                            }
                            .frame(width: HWidth - 30, height: 248 * ratio(w: 15))
                            .padding(.top, 12)
                        }
                        
                        if slist.count == 0 {
                            
                            Image("applys")
                                .resizable()
                                .renderingMode(.original)
                                .aspectRatio(contentMode: .fill)
                                .edgesIgnoringSafeArea(.all)
                                .frame(width: HWidth - 30, height: 160 * ratio(w: 15))
                                .scaledToFill()
                            
                            HStack {
                                Text("Loan Agreement")
                                    .multilineTextAlignment(.leading)
                                    .font(.system(size: 16, weight: .bold))
                                    .foregroundStyle(Color("#000000"))
                                    .padding(.leading, 14)
                                Spacer()
                                Image("agreerow")
                                    .resizable()
                                    .renderingMode(.original)
                                    .aspectRatio(contentMode: .fill)
                                    .edgesIgnoringSafeArea(.all)
                                    .frame(width: 38, height: 38)
                                    .scaledToFill()
                                    .padding(.trailing, 8)
                            }
                            .frame(width: HWidth - 30, height: 50)
                            .background(Color.white)
                            .padding(.top, 16)
                            .cornerRadius(10)
                            .clipped()
                            
                            Image("market")
                                .resizable()
                                .renderingMode(.original)
                                .aspectRatio(contentMode: .fill)
                                .edgesIgnoringSafeArea(.all)
                                .frame(width: HWidth - 30, height: 160 * ratio(w: 15))
                                .scaledToFill()
                                .padding(.top, 18)
                                .padding(.bottom, 20)
                        } else {
                            
                            ZStack(alignment: .top) {
                                
                                Image("process")
                                    .resizable()
                                    .renderingMode(.original)
                                    .aspectRatio(contentMode: .fill)
                                    .edgesIgnoringSafeArea(.all)
                                    .frame(width: HWidth - 40, height: 39 * ratio(w: 20))
                                    .zIndex(10000)
                                
                                VStack {
                                    
                                    Spacer().frame(height: 12)
                                    
                                    VStack {
                                        
                                        Spacer().frame(height: 35)
                                        
                                        ForEach(slist, id: \.statessecessionist) { st in
                                            Button {
                                                hightPeraGoData(jackie: st.statessecessionist)
                                            } label: {
                                                VStack {
                                                    HStack {
                                                        WebImage(url: URL(string: st.canadaproposed))
                                                            .resizable()
                                                            .frame(width: 30, height: 30)
                                                            .scaledToFill()
                                                        Spacer().frame(width: 7)
                                                        Text(st.annexationsproposed)
                                                            .multilineTextAlignment(.leading)
                                                            .font(.system(size: 16, weight: .bold))
                                                            .foregroundStyle(Color("#000000"))
                                                        Spacer()
                                                        
                                                        HStack(alignment: .center) {
                                                            Text(st.canadapolitical)
                                                                .multilineTextAlignment(.leading)
                                                                .font(.system(size: 14, weight: .regular))
                                                                .foregroundStyle(Color("#000000"))
                                                                .padding(.leading, 22)
                                                        }
                                                        .frame(height: 30)
                                                        .background(Color("#FFCF4A"))
                                                        .cornerRadius(4)
                                                        
                                                    }
                                                    
                                                    Spacer().frame(height: 22)
                                                    
                                                    HStack {
                                                        Text(st.americanismpolitical)
                                                            .multilineTextAlignment(.leading)
                                                            .font(.system(size: 16, weight: .bold))
                                                            .foregroundStyle(Color("#000000"))
                                                        Spacer()
                                                        HStack {
                                                            Text(st.categories)
                                                                .multilineTextAlignment(.leading)
                                                                .font(.system(size: 12, weight: .regular))
                                                                .foregroundStyle(Color("#ED8642"))
                                                            Text(st.statesnational)
                                                                .multilineTextAlignment(.leading)
                                                                .font(.system(size: 12, weight: .regular))
                                                                .foregroundStyle(Color("#ED8642"))
                                                                .padding(.leading, 5)
                                                        }
                                                    }
                                                }
                                                .padding(.leading, 15)
                                                .padding(.trailing, 15)
                                                .frame(height: 105)
                                            }

                                        }
                                        
                                        Spacer().frame(maxWidth: .infinity)
                                        
                                    }
                                    .background(Color.white)
                                    .cornerRadius(10)
                                }
                                
                            }
                            .padding(.leading, 20)
                            .padding(.trailing, 20)
                            
                        }
                        
                        Spacer()
                        
                    }
                    
                }
                .padding(.bottom, safeBottom + 50)
            }
            
            
        }
        .frame(width: HWidth, height: HHight)
        .background(Color("#FFEDEB"))
        .ignoresSafeArea(.all)
        .onAppear() {
            hightPeraData()
        }
        
    }
    
    func hightPeraData() {
        
        let urlRequest = HightNetWorkTool.shared.request(url: "banner/wikipediacode")
        
        indicators = true
        
        AF.request(urlRequest)
            .validate()
            .responseData {response in
                indicators = false
                
                switch response.result {
                case .success(let data):
                    guard let decoded = HightResPonse<HighMainModel>.deserialize(from: data), decoded.codeType == .success else {
                        return
                    }
                    
                    guard let model = decoded.statementmobile else {
                        return
                    }
                    
//                    print("返回结果：\(decoded.toJSONString() ?? "")")
                    
                    mainModel = model
                    
                    for con in model.utc {
                        
                        if con.edited == "thehellob" || con.edited == "thehelloc"  {
                            conModel = con.controversiesseparatism.first
                        }
                        
                        if con.edited == "thehellod" {
                            
                            slist = con.controversiesseparatism
                        }
                        
                    }
                    
                case .failure(let error):
                    
//                    print("错误结果：\(error)")
                    
                    let statusCode = response.response?.statusCode ?? -1
                    
                    
                }
            }
    }
    
    func hightPeraGoData(jackie: String) {
        
        guard jackie.isEmpty == false else {
            return
        }
        
        let offering = UserDefaults.standard.string(forKey: "offering") ?? ""
        
        guard offering.isEmpty == false else {
            AppCommon.push(GeniusLoginViewController(), animated: true)
            return
        }
        
        let profit = UserDefaults.standard.integer(forKey: "profit")
        
        if profit == 1, showSetting == true {
            showSetting = false
            
            contactSetting()
            
            return
        }
        
        HighToastMsg.showHUD()
        
        let urlRequest = HightNetWorkTool.shared.request(url: "banner/wikipediadisclaimerscontact", method: .post, parameters: ["jackie": jackie])
        
        AF.request(urlRequest)
            .validate()
            .responseData {response in
                
                //                if let jsonString = String(data: response.data ?? Data(), encoding: .utf8) {
                //                    print(jsonString)
                //                }
                
                HighToastMsg.dismissHUD()
                
                switch response.result {
                case .success(let data):
                    
                    guard let decoded = HightResPonse<HighComModel>.deserialize(from: data) else {
                        return
                    }
                    
                    if decoded.mediawiki == -2 {
                        AppCommon.push(GeniusLoginViewController(), animated: true)
                        return
                    }
                    
                    
                    guard decoded.codeType == .success else {
                        return
                    }
                    
                    guard let model = decoded.statementmobile else {
                        return
                    }
                    
//                    print("返回结果：\(decoded.toJSONString() ?? "")")
                    
                    if model.canadasecond.contains("http") {
                        
                        let web = GeniusWebController()
                        web.targetURL = model.canadasecond
                        AppCommon.push(web, animated: true)
                    }
                    else {
                        let vc = GeniusDetailViewController()
                        vc.jackie = jackie
                        AppCommon.push(vc, animated: true)
                    }
                    
                case .failure(let error):
                    
                    print("错误结果：\(error)")
                    
                    let statusCode = response.response?.statusCode ?? -1
                    
                    HighToastMsg.dismissHUD()
                    
                }
                
            }
        
    }
    
    func contactSetting() {
        let alertVC = UIAlertController.init(title: "Access restricted", message: "Please allow location in the \"Settings\" to provide you with better service", preferredStyle: .alert)
        let action = UIAlertAction.init(title: "Settings", style: .default) { _ in
            if let url = URL(string: UIApplication.openSettingsURLString) {
                if UIApplication.shared.canOpenURL(url) {
                    UIApplication.shared.open(url, options: [:], completionHandler: nil)
                }
            }
        }
        alertVC.addAction(action)
        let cancelAction = UIAlertAction.init(title: "Cancel", style: .default) { _ in }
        alertVC.addAction(cancelAction)
        topMostViewController().present(alertVC, animated: true)
    }

}

