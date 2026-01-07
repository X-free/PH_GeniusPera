//
//  HightSetView.swift
//  GeniusPera
//
//  Created by Flyer Free on 2025/7/6.
//

import SwiftUI

struct HightSetView: View {
    var body: some View {
       
        ZStack(alignment: .top) {

            Image("hightop")
                .resizable()
                .renderingMode(.original)
                .aspectRatio(contentMode: .fill)
                .edgesIgnoringSafeArea(.all)
                .frame(width: HWidth * ratio(), height: 410 * ratio())
                .scaledToFill()
            
            VStack(alignment: .center) {
                
                Spacer().frame(height: safeTop + 52)
                Image("highimage")
                    .resizable()
                    .renderingMode(.original)
                    .aspectRatio(contentMode: .fill)
                    .edgesIgnoringSafeArea(.all)
                    .frame(width: 80, height: 80)
                Spacer().frame(height: 15)
                Text("HighCash")
                    .multilineTextAlignment(.leading)
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(Color("#000000"))
                
                Spacer().frame(height: 32)
                
                VStack {
                    
                    HStack {
                        Spacer().frame(width: 12)
                        Image("hiversion")
                            .resizable()
                            .renderingMode(.original)
                            .aspectRatio(contentMode: .fill)
                            .edgesIgnoringSafeArea(.all)
                            .frame(width: 24, height: 24)
                        Spacer().frame(width: 11)
                        Text("Version number")
                            .multilineTextAlignment(.leading)
                            .font(.system(size: 16, weight: .regular))
                            .foregroundStyle(Color("#000000"))
                        Spacer()
                        Text("1.0.0")
                            .multilineTextAlignment(.leading)
                            .font(.system(size: 16, weight: .regular))
                            .foregroundStyle(Color("#000000"))
                        Spacer().frame(width: 12)
                    }
                    .frame(height: 44)
                    .background(Color.white)
                    .cornerRadius(8)
                    .clipped()
                    
                    Spacer().frame(height: 15)
                    
                    Button {
                        let vc = HighDelAccController()
                        vc.finishCallback = { _ in
                            UserDefaults.standard.set("", forKey: "offering")
                            UserDefaults.standard.synchronize()
                            AppCommon.popHomeTab()
                        }
                        AppCommon.present(vc, animated: false)
                        
                    } label: {
                        HStack {
                            Spacer().frame(width: 12)
                            Image("hicancel")
                                .resizable()
                                .renderingMode(.original)
                                .aspectRatio(contentMode: .fill)
                                .edgesIgnoringSafeArea(.all)
                                .frame(width: 24, height: 24)
                            Spacer().frame(width: 11)
                            Text("Account Cancellation")
                                .multilineTextAlignment(.leading)
                                .font(.system(size: 16, weight: .regular))
                                .foregroundStyle(Color("#000000"))
                            Spacer()
                            Image("highrow")
                                .frame(width: 20, height: 20)
                            Spacer().frame(width: 12)
                        }
                        .frame(height: 44)
                        .background(Color.white)
                        .cornerRadius(8)
                        .clipped()
                    }
                    
                    Spacer().frame(height: 15)

                    Button {
                        
                        let vc = HighGoOutController()
                        vc.finishCallback = { _ in
                            UserDefaults.standard.set("", forKey: "offering")
                            UserDefaults.standard.synchronize()
                            AppCommon.popHomeTab()
                        }
                        AppCommon.present(vc, animated: false)
                        
                    } label: {
                        HStack {
                            Spacer().frame(width: 12)
                            Image("higoout")
                                .resizable()
                                .renderingMode(.original)
                                .aspectRatio(contentMode: .fill)
                                .edgesIgnoringSafeArea(.all)
                                .frame(width: 24, height: 24)
                            Spacer().frame(width: 11)
                            Text("Go out")
                                .multilineTextAlignment(.leading)
                                .font(.system(size: 16, weight: .regular))
                                .foregroundStyle(Color("#000000"))
                            Spacer()
                            Image("highrow")
                                .frame(width: 20, height: 20)
                            Spacer().frame(width: 12)
                        }
                        .frame(height: 44)
                        .background(Color.white)
                        .cornerRadius(8)
                        .clipped()
                    }
                    
                }
                .padding(.leading, 20)
                .padding(.trailing, 20)

                Spacer()
                
            }
            .frame(width: HWidth, height: HHight)

        }
        .frame(width: HWidth, height: HHight)
        .background(Color("#FFEDEB"))
        
    }
}

#Preview {
    HightSetView()
}
