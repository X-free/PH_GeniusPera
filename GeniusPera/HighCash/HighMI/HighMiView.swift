//
//  HighMiView.swift
//  GeniusPera
//
//  Created by Flyer Free on 2025/7/6.
//

import SwiftUI
import Alamofire
import SDWebImageSwiftUI

struct HighMiView: View {
    
    @State var mainModel: HighMiModel?
    
    @State var indicators = false

    var body: some View {
        
        VStack {
            
            RefreshableScrollView(showsIndicators: indicators) { done in
                hightPeraData()
                done()
            } content: {
                ScrollView {
                    
                    VStack {
                        
                        ZStack(alignment: .center) {
                            
                            Image("highmi")
                                .resizable()
                                .renderingMode(.original)
                                .edgesIgnoringSafeArea(.all)
                                .frame(width: HWidth, height: HWidth)
                                .aspectRatio(contentMode: .fill)
                                .scaledToFill()
                                
                            Text(mainModel?.userInfo?.userphone ?? "")
                                .multilineTextAlignment(.leading)
                                .font(.system(size: 16, weight: .bold))
                                .foregroundStyle(Color("#000000"))
                                .padding(.leading, 22)
                            
                            
                        }
                        .frame(width: HWidth, height: HWidth)

                        
                        ForEach(mainModel?.utc ?? [], id: \.canadasecond) { ut in
                            
                            HStack {
                                
                                Button {
                                    
                                    if ut.canadasecond == "gen://ius.pe.ra/destroyed" {
                                        AppCommon.push(HighSetController(), animated: true)
                                        
                                    } else {
                                        let web = GeniusWebController()
                                        web.targetURL = ut.canadasecond
                                        AppCommon.push(web, animated: true)
                                    }
                                    

                                } label: {
                                    HStack {
                                        
                                        Spacer().frame(width: 12)
                                     
                                        WebImage(url: URL(string: ut.attribution))
                                            .resizable()
                                            .frame(width: 30, height: 30)
                                            .scaledToFill()
                                        Spacer().frame(width: 7)
                                        Text(ut.comparative)
                                            .multilineTextAlignment(.leading)
                                            .font(.system(size: 16, weight: .bold))
                                            .foregroundStyle(Color("#000000"))
                                            .padding(.leading, 22)
                                        Spacer()
                                        Image("highrow")
                                            .frame(width: 20, height: 20)
                                        Spacer().frame(width: 12)
                                    }
                                    .frame(height: 44)
                                }
                                
                            }
                            
                        }
                        
                        Spacer()
                    }
                }
            }

            VStack {
                
            }
            .frame(height: bottomSafeArea + 55)
        }
        .ignoresSafeArea(.all)
        .frame(width: UIScreen.main.bounds.size.width, height: UIScreen.main.bounds.size.height)
        .onAppear() {
            hightPeraData()
        }
        
    }
    
    func hightPeraData() {
        
        let urlRequest = HightNetWorkTool.shared.request(url: "banner/attribution")
        indicators = true
        
        AF.request(urlRequest)
            .validate()
            .responseData {response in
                indicators = false
                
                switch response.result {
                case .success(let data):
                    guard let decoded = HightResPonse<HighMiModel>.deserialize(from: data), decoded.codeType == .success else {
                        return
                    }
                    
                    guard let model = decoded.statementmobile else {
                        return
                    }
                    
//                    print("返回结果：\(decoded.toJSONString() ?? "")")

                    mainModel = model
                   
                    
                    
                case .failure(let error):
                    
//                    print("错误结果：\(error)")
                    
                    let statusCode = response.response?.statusCode ?? -1
                    
                    
                }
            }
    }
    
}

#Preview {
    HighMiView()
}
