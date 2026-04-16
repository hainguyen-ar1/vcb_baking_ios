# Uncomment the next line to define a global platform for your project
platform :ios, '16.0'

flutter_application_path = '../vcb_module'
load File.join(flutter_application_path, '.ios', 'Flutter', 'podhelper.rb')

target 'vcb_baking_ios' do
  use_frameworks!
  use_modular_headers!

  install_all_flutter_pods flutter_application_path
end

# post_install do |installer|
#   installer.pods_project.targets.each do |target|
#     flutter_additional_ios_build_settings(target)
#     target.build_configurations.each do |config|
#       config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '16.0'
#     end
#   end
#   flutter_post_install(installer)
# end

post_install do |installer|
  flutter_post_install(installer) if defined?(flutter_post_install)
end
