Pod::Spec.new do |s|
  s.name             = 'ULinkAD'
  s.version          = '2.0.6'
  s.summary     = 'ULinkAD SDK for iOS.'
  s.description = <<-DESC
  ULinkAD 是一款 iOS 广告聚合 SDK，提供激励视频、原生、插屏、Banner、开屏等广告形式。
  以动态 xcframework 形式分发，资源包 ULinkAdSDK.bundle 与隐私清单 PrivacyInfo.xcprivacy
  已内置在 framework 中，支持真机与模拟器（arm64/x86_64），最低支持 iOS 12.0。
DESC
  s.homepage         = 'https://github.com/binhalomobi/ULinkAD-ios'
  s.license          = { :type => 'Commercial', :text => '© 2026 嗨量科技. All rights reserved.' }
  s.author           = { 'liubin' => 'liubin@halomobi.com' }
  # 公共发布：仅公开动态二进制 xcframework（闭源 Commercial），zip 根目录仅一个
  # ULinkAD.xcframework，资源与隐私清单已内置，附 SHA-256 完整性校验
  s.source           = {
    :http => 'https://github.com/binhalomobi/ULinkAD-ios/releases/download/2.0.6/ULinkAD-2.0.6.zip',
    :sha256 => 'f0912601cf8aba707a3017b095376a1fe2fa7d3af169c4caf90635d0f5ef0177'
  }
  s.platform         = :ios, '12.0'
  s.requires_arc     = true
  s.vendored_frameworks = 'ULinkAD.xcframework'

  # 关键系统依赖（动态库自身已链接，此处声明以便集成方编译期可见）
  s.frameworks = [
    'UIKit',
    'WebKit',
    'MapKit',
    'MediaPlayer',
    'CoreLocation',
    'AdSupport',
    'CoreMedia',
    'AVFoundation',
    'CoreTelephony',
    'StoreKit',
    'SystemConfiguration',
    'MobileCoreServices',
    'CoreMotion',
    'Accelerate',
    'AudioToolbox',
    'JavaScriptCore',
    'Security',
    'CoreImage',
    'ImageIO',
    'QuartzCore',
    'CoreGraphics',
    'CoreText'
  ]
  # 以下框架仅较高 iOS 版本存在，弱链接保证低版本不崩溃
  s.weak_frameworks = [
    'AppTrackingTransparency',  # iOS 14+ ATT
    'DeviceCheck',
    'CoreML',
    'CoreHaptics'
  ]
end
