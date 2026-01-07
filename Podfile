platform:ios,'14.1'
use_frameworks!

target 'GeniusPera' do
xcodeproj 'GeniusPera.xcodeproj'

pod 'Masonry'
pod 'SDWebImageSwiftUI'
pod 'FBSDKCoreKit'

pod 'MBProgressHUD',:git => 'https://github.com/jdg/MBProgressHUD.git'
pod 'IQKeyboardManagerSwift', '~> 8.0.0’

pod 'MJRefresh'
#pod 'RxCocoa'
#pod 'ReactiveObjC'
pod 'SDCycleScrollView'

pod 'Alamofire'
pod 'SmartCodable'


end

post_install do |installer|
	installer.generated_projects.each do |project|
		project.targets.each do |target|
			target.build_configurations.each do |config|
				config.build_settings["IPHONEOS_DEPLOYMENT_TARGET"] = "14.1"
			end
		end
	end
end
