Pod::Spec.new do |s|
  s.name = 'Google-Material-Design-Icons-Swift'
  s.version = '2.0.0'
  s.license = { :type => 'MIT', :file => 'LICENSE' }
  s.summary = 'Google Material Symbols for UIKit and SwiftUI, in Swift 6.'
  s.description = <<-DESC
    Google Material Symbols (4,300+ icons) for iOS, tvOS, visionOS and macOS: outlined, rounded and sharp,
    with fill and seven weights. Type-safe icon enum generated from the official code points, SwiftUI views
    and modifiers, UIKit extensions, and the 1.x API with deprecation warnings. The icons are Apache 2.0.
  DESC
  s.homepage = 'https://github.com/Vaberer/Google-Material-Design-Icons-Swift'
  s.authors = { 'Patrik Vaberer' => 'patrik.vaberer@gmail.com' }
  s.source = { :git => 'https://github.com/Vaberer/Google-Material-Design-Icons-Swift.git', :tag => s.version.to_s }

  s.swift_versions = ['6.0']
  s.ios.deployment_target = '15.0'
  s.tvos.deployment_target = '15.0'
  s.osx.deployment_target = '12.0'
  s.visionos.deployment_target = '1.0'
  s.frameworks = 'CoreText', 'CoreGraphics'
  s.ios.frameworks = 'UIKit'
  s.tvos.frameworks = 'UIKit'
  s.visionos.frameworks = 'UIKit'

  s.default_subspec = 'Outlined'

  # Icons, UIKit and SwiftUI API and the outlined font.
  s.subspec 'Outlined' do |ss|
    ss.source_files = 'Sources/GoogleMaterialDesignIcons/**/*.swift'
    ss.resource_bundles = {
      'MaterialSymbolsOutlined' => [
        'Sources/GoogleMaterialDesignIcons/Resources/MaterialSymbolsOutlined.ttf',
        'Sources/GoogleMaterialDesignIcons/Resources/LICENSE-MaterialSymbols.txt',
      ]
    }
  end

  # GMD.Style.rounded, adds one font (about 4 MB).
  s.subspec 'Rounded' do |ss|
    ss.dependency 'Google-Material-Design-Icons-Swift/Outlined'
    ss.source_files = 'Sources/GoogleMaterialDesignIconsRounded/**/*.swift'
    ss.resource_bundles = { 'MaterialSymbolsRounded' => ['Sources/GoogleMaterialDesignIconsRounded/Resources/MaterialSymbolsRounded.ttf'] }
  end

  # GMD.Style.sharp, adds one font (about 3 MB).
  s.subspec 'Sharp' do |ss|
    ss.dependency 'Google-Material-Design-Icons-Swift/Outlined'
    ss.source_files = 'Sources/GoogleMaterialDesignIconsSharp/**/*.swift'
    ss.resource_bundles = { 'MaterialSymbolsSharp' => ['Sources/GoogleMaterialDesignIconsSharp/Resources/MaterialSymbolsSharp.ttf'] }
  end
end
