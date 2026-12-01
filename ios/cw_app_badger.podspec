#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint cw_app_badger.podspec` to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'cw_app_badger'
  s.version          = '1.0.0'
  s.summary          = 'App launcher badge plugin with Swift Package Manager support.'
  s.description      = <<-DESC
App launcher badge plugin for iOS and Android. Maintained fork based on
flutter_app_badger, with SPM support and iOS 16+ badge APIs.
                       DESC
  s.homepage         = 'https://github.com/CoffeeWeb12345/cw_app_badger'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'CoffeeWeb' => 'coffeewebtech@gmail.com' }
  s.source           = { :path => '.' }
  s.source_files = 'cw_app_badger/Sources/cw_app_badger/**/*.swift'
  s.dependency 'Flutter'
  s.platform = :ios, '15.0'

  # Flutter.framework does not contain a i386 slice.
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }
  s.swift_version = '5.0'
end
