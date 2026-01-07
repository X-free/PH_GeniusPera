//
//  HighDelAccView.swift
//  GeniusPera
//
//  Created by Flyer Free on 2025/7/6.
//

import SwiftUI
import Alamofire

struct HighDelAccView: View {
    
    public var finishCallback: (([String: Any]) -> Void)?

    @State var option = false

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
                        Text("Account Cancellation")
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
                    Text("The account cannot be recovered after cancellation. To ensure the security of your account, please confirm that you have properly handled account-related services before submitting the request, and please note:")
                        .multilineTextAlignment(.leading)
                        .font(.system(size: 16, weight: .regular))
                        .foregroundStyle(Color("#000000"))
                        .padding(.leading, 15)
                        .padding(.trailing, 15)
                    
                    Spacer().frame(height: 15)

                    Text("Account Cancellation")
                        .multilineTextAlignment(.leading)
                        .font(.system(size: 14, weight: .bold))
                        .foregroundStyle(Color("#FF742A"))
                    
                    Spacer().frame(height: 25)

                    HStack {
                        Button(action: {
                            option = !option
                        }) {
                            Image(option ? "geniuscheck1" : "geniuscheck0")
                                .resizable()
                                .renderingMode(.original)
                                .aspectRatio(contentMode: .fill)
                                .frame(width: 16, height: 16, alignment: .center)
                                .scaledToFill()
                        }
                        Text("I have read and agree to the above")
                            .font(.system(size: 13))
                            .foregroundColor(Color("#21242E"))
                    }
                    
                    Spacer().frame(height: 15)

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
                .frame(width: 302 * ratio(), height: 304)
                .background(Color("#FFFFFF"))
            }
        }
        .frame(width: HWidth, height: HHight)
        .background(Color("#000000", alpha: 0.6))
    }
    
    func hightPeraData() {
        
        guard option == true else {
            HighToastMsg.toast("Please read and agree to the above content")
            return
        }
        
        let urlRequest = HightNetWorkTool.shared.request(url: "banner/page")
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

//                    print("错误结果：\(error)")
                    
                    let statusCode = response.response?.statusCode ?? -1
                    
                    
                }
            }
    }
    
}

#Preview {
    HighDelAccView()
}
