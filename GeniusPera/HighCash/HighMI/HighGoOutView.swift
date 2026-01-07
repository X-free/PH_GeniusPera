//
//  HighGoOutView.swift
//  GeniusPera
//
//  Created by Flyer Free on 2025/7/6.
//

import SwiftUI
import Alamofire

struct HighGoOutView: View {
    
    public var finishCallback: (([String: Any]) -> Void)?

    var body: some View {
        
        VStack {
            
            VStack(spacing: 0) {
                
                HStack() {
                    Spacer()
                    Button {
                        AppCommon.dismissViewController(animated: false)
                    } label: {
                        Image("Btn_Close")
                            .resizable()
                            .renderingMode(.original)
                            .aspectRatio(contentMode: .fill)
                            .edgesIgnoringSafeArea(.all)
                            .frame(width: 32 * ratio(), height: 31 * ratio())
                            .scaledToFill()
                    }
                }
                .frame(height: 55)
                .padding(.trailing, 35 * ratio())
                
                ZStack {
                    Image("gooutheader")
                        .resizable()
                        .renderingMode(.original)
                        .aspectRatio(contentMode: .fill)
                        .edgesIgnoringSafeArea(.all)
                        .frame(width: 302 * ratio(), height: 94 * ratio())
                        .scaledToFill()
                    HStack {
                        Text("Logout")
                            .multilineTextAlignment(.leading)
                            .font(.system(size: 16, weight: .bold))
                            .foregroundStyle(Color("#000000"))
                            .padding(.leading, 22)
                        Spacer()
                    }
                    .padding(.top, 25)
                }
                .frame(width: 302 * ratio(), height: 94 * ratio())

                VStack {
                    Text("Are you sure to exit the application? You will no longer receive alerts for low interest loans.")
                        .multilineTextAlignment(.leading)
                        .font(.system(size: 16, weight: .regular))
                        .foregroundStyle(Color("#000000"))
                        .padding(.leading, 15)
                        .padding(.trailing, 15)
                    
                    Spacer().frame(height: 25)

                    Button {
                        hightPeraData()
                    } label: {
                        HStack {
                            Text("Confirm")
                                .multilineTextAlignment(.leading)
                                .font(.system(size: 16, weight: .bold))
                                .foregroundStyle(Color("#000000"))
                        }
                        .frame(width: 270 * ratio(), height: 48)
                        .background(Color("#FFCF4A"))
                        .cornerRadius(10)
                    }
                }
                .frame(width: 302 * ratio(), height: 177)
                .background(Color("#FFFFFF"))
            }
        }
        .frame(width: HWidth, height: HHight)
        .background(Color("#000000", alpha: 0.6))
    }
    
    func hightPeraData() {
        
        let urlRequest = HightNetWorkTool.shared.request(url: "banner/clarke")
        HighToastMsg.showHUD()

        AF.request(urlRequest)
            .validate()
            .responseData { response in
                HighToastMsg.dismissHUD()

                switch response.result {
                case .success(let data):
                    guard let decoded = HightResPonse<HighBaseModel>.deserialize(from: data) else {
                        return
                    }
                    
                    guard decoded.codeType == .success else {
                        HighToastMsg.toast(decoded.powered)
                        return
                    }
                    
                    finishCallback?([:])
                    
                case .failure(let error):
                    HighToastMsg.dismissHUD()

                    print("错误结果：\(error)")
                    
                    let statusCode = response.response?.statusCode ?? -1
                    
                    
                }
            }
    }
    
}

#Preview {
    HighGoOutView()
}
