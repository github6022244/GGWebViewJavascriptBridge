#
# Be sure to run `pod lib lint GGWebViewJavascriptBridge.podspec' to ensure this is a
# valid spec before submitting.
#
# Any lines starting with a # are optional, but their use is encouraged
# To learn more about a Podspec see https://guides.cocoapods.org/syntax/podspec.html
#

Pod::Spec.new do |s|
  s.name             = 'GGWebViewJavascriptBridge'
  s.version          = '0.1.1'
  s.summary          = '封装WebViewJavascriptBridge Pod'

  s.description      = <<-DESC
WebViewJavascriptBridge已经很久不维护，自己封装个Pod
                       DESC

  s.homepage         = 'https://github.com/github6022244/GGWebViewJavascriptBridge.git'
  # s.screenshots     = 'www.example.com/screenshots_1', 'www.example.com/screenshots_2'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { 'Developer' => '1563084860@qq.com' }
  s.source           = { :git => 'https://github.com/github6022244/GGWebViewJavascriptBridge.git', :tag => s.version.to_s }
  # s.social_media_url = 'https://twitter.com/<TWITTER_USERNAME>'

  s.ios.deployment_target = '13.0'

  s.source_files = 'GGWebViewJavascriptBridge/Classes/**/*'
  
  # s.resource_bundles = {
  #   'GGWebViewJavascriptBridge' => ['GGWebViewJavascriptBridge/Assets/*.png']
  # }

  # s.public_header_files = 'Pod/Classes/**/*.h'
  s.frameworks       = 'WebKit'
  s.ios.frameworks   = 'UIKit', 'WebKit'
  # s.dependency 'AFNetworking', '~> 2.3'
end
