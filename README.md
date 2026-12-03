# CleanSafari

A personal-use Safari content blocker for iPhone.

## Project status

- `extension/`: Manifest V3 web-extension starter files.
- `ios/`: Native iOS app and Safari Content Blocker extension source.
- `.github/workflows/ios-build.yml`: macOS GitHub Actions workflow that generates the Xcode project and builds an iOS Simulator artifact.

## iPhone installation

The simulator artifact is for testing only and cannot be installed on a physical iPhone. Installing on your iPhone requires an iOS-signed app and its embedded content blocker extension. A free Apple ID can be used for personal development signing, but the app generally needs to be re-signed/reinstalled every 7 days.

A Mac with Xcode is the straightforward way to sign with a free Apple ID. A cloud build can compile the project, but it does not automatically provide your personal Apple signing identity. Do not upload your Apple ID password or private signing certificates to this repository.

After installing a signed build, enable CleanSafari under **Settings → Apps → Safari → Extensions**.

## Limitations

This is an initial domain-based blocklist, not a complete EasyList-style filter set. It will not reliably block first-party or in-stream ads (for example, many YouTube ads). Some websites may break if their content is served from a blocked advertising domain.

## Apple references

- [Safari content blockers](https://developer.apple.com/documentation/safariservices/creating-a-content-blocker)
- [SafariServices](https://developer.apple.com/documentation/safariservices)
