echo "Cleaning pods..."
rm -rf Pods 
rm -rf Podfile.lock
pod deintegrate
echo "Clean done -> install with repo-update"  
pod install --repo-update
echo "Install done"