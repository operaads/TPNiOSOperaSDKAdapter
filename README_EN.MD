# TPNiOSOperaSDKAdapter

Custom adapter for integrating Opera Ads SDK with TopOn/AnyThink mediation platform.

[![CocoaPods Compatible](https://img.shields.io/cocoapods/v/TPNiOSOperaSDKAdapter.svg)](https://cocoapods.org/pods/TPNiOSOperaSDKAdapter)
[![Platform](https://img.shields.io/cocoapods/p/TPNiOSOperaSDKAdapter.svg?style=flat)](https://cocoapods.org/pods/TPNiOSOperaSDKAdapter)
[![License](https://img.shields.io/cocoapods/l/TPNiOSOperaSDKAdapter.svg?style=flat)](https://github.com/operaads/TPNiOSOperaSDKAdapter/blob/main/LICENSE)

English | [简体中文](README.MD)

## ⚠️ Important: CocoaPods Integration Change (since 2.16.1.0)

### What happened

The official CocoaPods public repository **Trunk became permanently read-only on 2026-12-02** and no longer accepts new pods or new versions of existing pods (see the [CocoaPods announcement](https://blog.cocoapods.org/CocoaPods-Specs-Repo/)). As a result:

- **The last version of TPNiOSOperaSDKAdapter on Trunk is `2.16.0.1`**, and the last version of its dependency **OpAdxSdk is `2.16.0`**. Starting from `2.16.1.0`, neither can be installed with `pod 'xxx', 'version'` anymore.
- Versions already published to Trunk are **not affected** and can still be installed as before.
- CocoaPods itself still works and `pod install` is unchanged. The TopOn mediation SDK is installed the same way as before; only the two Opera Ads pods need to switch to **git references**.

### CocoaPods users: how to use 2.16.1.0 and later

Change both `OpAdxSdk` and this adapter in your `Podfile` to a git URL + tag:

```ruby
# Before (from Trunk):
# pod 'OpAdxSdk', '2.16.0'
# pod 'TPNiOSOperaSDKAdapter', '2.16.0.1'

# After (from GitHub):
pod 'OpAdxSdk', :git => 'https://github.com/operaads/iOS-sdk.git', :tag => '2.16.1'
pod 'TPNiOSOperaSDKAdapter', :git => 'https://github.com/operaads/TPNiOSOperaSDKAdapter.git', :tag => '2.16.1.0'
```

Then run `pod install` (or `pod update OpAdxSdk TPNiOSOperaSDKAdapter` if already installed).

Notes:

- **`OpAdxSdk` must be declared explicitly as a git reference in your Podfile.** The adapter podspec depends on `OpAdxSdk 2.16.1`, which is not on Trunk; declaring only the adapter makes `pod install` fail with `None of your spec sources contain a spec satisfying the dependency: OpAdxSdk (= 2.16.1)`.
- The two tags must match: adapter `2.16.1.0` requires OpAdxSdk `2.16.1` (the first three components of the adapter version are the required OpAdxSdk version).
- Git references **do not support version ranges such as `~>`**; update both `:tag` values manually when upgrading.

### Going forward: moving to Swift Package Manager

As the CocoaPods ecosystem no longer receives updates, Opera Ads iOS SDK is gradually moving to **Swift Package Manager**. **This adapter supports SPM since `2.16.1.0`** (SPM version `2.16.100`; see the mapping in [Installation > Swift Package Manager](#swift-package-manager-recommended) below). New integrations, and projects that can migrate, are recommended to use SPM; the CocoaPods git reference approach remains maintained during the transition.


## Overview

TPNiOSOperaSDKAdapter is a custom mediation adapter that enables seamless integration of Opera Advertising SDK (OpAdxSdk) with the TopOn (AnyThink) mediation platform. This adapter bridges Opera Ads SDK callbacks to TopOn mediation callbacks, enabling ad serving through the TopOn platform.

## Supported Ad Formats

- ✅ Banner Ads (Standard, MREC)
- ✅ Interstitial Ads
- ✅ Rewarded Video Ads
- ✅ Native Ads
- ✅ Splash/App Open Ads

## Requirements

- iOS 13.0+
- TopOn SDK 6.5.34+
- OpAdxSdk 2.16.1
- Xcode 16.0+

## Installation

### Swift Package Manager (Recommended)

Swift Package Manager is supported since `2.16.1.0`.

#### Version mapping

SPM only supports three-part semantic versions (`x.y.z`), while the adapter keeps its four-part version `A.B.C.D` (the first three parts are the required OpAdxSdk version, the fourth is the adapter's own revision). Following the approach of Google Mobile Ads' official adapters, the SPM version is mapped as **`A.B.(C×100+D)`**:

| Adapter version (CocoaPods tag) | SPM version (SPM tag) | Required OpAdxSdk |
|---|---|---|
| `2.16.1.0` | `2.16.100` | `2.16.1` |
| `2.16.1.1` (example) | `2.16.101` | `2.16.1` |
| `2.17.0.0` (example) | `2.17.0` | `2.17.0` |

Both tags point to the same xcframework; SPM simply ignores the four-part tags.

#### Add in Xcode

1. Select **File > Add Package Dependencies...**
2. Enter the repository URL:
   ```
   https://github.com/operaads/TPNiOSOperaSDKAdapter
   ```
3. Set Dependency Rule to **Exact Version** and enter `2.16.100`
4. Add `TPNiOSOperaSDKAdapter` to your app target. `OpAdxSdk` (pinned to `2.16.1`) and the TopOn SDK (`TPNiOS`) are pulled in automatically as dependencies — **no need to add them separately**
5. Add **`-ObjC`** to your app target's **Build Settings > Other Linker Flags** (required)

#### Add in Package.swift

```swift
dependencies: [
    .package(url: "https://github.com/operaads/TPNiOSOperaSDKAdapter", exact: "2.16.100")
],
targets: [
    .target(
        name: "YourApp",
        dependencies: [
            .product(name: "TPNiOSOperaSDKAdapter", package: "TPNiOSOperaSDKAdapter")
        ]
    )
]
```

#### Notes

- **`-ObjC` is required**: the adapter is a static library loaded by TopOn by class name at runtime and is never referenced directly in code. Without `-ObjC` the linker strips the adapter classes, TopOn cannot find the Opera adapter at runtime, and ads will not fill.
- **TopOn SDK version range**: SPM pulls `TPNiOS` from [TPNiOS_SPM](https://github.com/topon-packages/TPNiOS_SPM) within `6.5.86 ..< 7.0.0`. If your project already adds the TopOn SDK via SPM, its version must fall within this range.
- **Do not mix CocoaPods and SPM**: each SDK (OpAdxSdk, the TopOn SDK, this adapter) must be integrated in only one way, otherwise you will get duplicate symbols.
- **Migrating from CocoaPods**: remove `OpAdxSdk` and `TPNiOSOperaSDKAdapter` from your `Podfile` (and the TopOn SDK too if you move it to SPM), run `pod install`, then add the SPM dependency as above. `-ObjC` may previously have come from the CocoaPods xcconfig, so add it to your app target manually after migrating.

> TopOn's official SPM package starts at 6.5.86, so SPM requires TPNiOS ≥ 6.5.86 (CocoaPods still supports 6.5.34+).


### CocoaPods

Add the following to your `Podfile`:

```ruby
# TopOn SDK
pod 'TPNiOS', '~> 6.5.34'

# Opera Ads SDK
pod 'OpAdxSdk', :git => 'https://github.com/operaads/iOS-sdk.git', :tag => '2.16.1'

# Opera Ads TopOn Adapter
pod 'TPNiOSOperaSDKAdapter', :git => 'https://github.com/operaads/TPNiOSOperaSDKAdapter.git', :tag => '2.16.1.0'
```

Then run:

```bash
pod install
```

#### Installation Failure: CDN HTTP/2 Error

If `pod install` fails with the following error:

```
[!] CDN: trunk URL couldn't be downloaded: https://cdn.cocoapods.org/Specs/.../xxx.podspec.json
Response: Error in the HTTP2 framing layer
```

This is an HTTP/2 transport-layer issue with the CocoaPods CDN, not a problem with the Podspec itself (fetching the same URL directly via `curl` usually returns 200). Retry with HTTP/2 disabled:

```bash
COCOAPODS_DISABLE_HTTP2=1 pod install
```

## Quick Start

### 1. Initialize TopOn SDK

```objective-c
#import <AnyThinkSDK/AnyThinkSDK.h>

// Initialize in AppDelegate
- (BOOL)application:(UIApplication *)application 
    didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    
    // Configure TopOn
    [[ATAPI sharedInstance] setAppID:@"your_topon_app_id" 
                              appKey:@"your_topon_app_key"];
    
    // Add Opera Ads as custom ad network
    // TopOn will automatically detect and use OpAdxToponInitAdapter
    
    return YES;
}
```

### 2. Configure Ad Placements

When configuring ad placements in TopOn dashboard:

1. Select "Custom Ad Network"
2. Fill in server parameters (JSON format):

```json
{
  "app_id": "your_opera_app_id",
  "bundle_id": "your_bundle_id",
  "slot_id": "your_opera_placement_id"
}
```

### 3. Load and Show Ads

Use TopOn's standard APIs to load and show ads:

#### Banner Ads

```objective-c
#import <AnyThinkSDK/AnyThinkSDK.h>

@interface BannerViewController () <ATBannerDelegate>
@property (nonatomic, strong) ATBannerView *bannerView;
@end

@implementation BannerViewController

- (void)loadBanner {
    self.bannerView = [[ATBannerView alloc] initWithPlacementID:@"topon_placement_id"
                                                          frame:CGRectMake(0, 0, 320, 50)];
    self.bannerView.delegate = self;
    [self.bannerView loadAD];
}

#pragma mark - ATBannerDelegate

- (void)didFinishLoadingADWithBannerView:(ATBannerView *)bannerView {
    NSLog(@"Banner loaded successfully");
    [self.view addSubview:bannerView];
}

- (void)didFailToLoadADWithBannerView:(ATBannerView *)bannerView error:(NSError *)error {
    NSLog(@"Banner failed to load: %@", error);
}

@end
```

#### Interstitial Ads

```objective-c
#import <AnyThinkSDK/AnyThinkSDK.h>

@interface InterstitialViewController () <ATInterstitialDelegate>
@end

@implementation InterstitialViewController

- (void)loadInterstitial {
    [[ATAdManager sharedManager] loadADWithPlacementID:@"topon_placement_id"
                                                 extra:nil
                                              delegate:self];
}

- (void)showInterstitial {
    if ([[ATAdManager sharedManager] interstitialReadyForPlacementID:@"topon_placement_id"]) {
        [[ATAdManager sharedManager] showInterstitialWithPlacementID:@"topon_placement_id"
                                                              inViewController:self
                                                                      delegate:self];
    }
}

#pragma mark - ATInterstitialDelegate

- (void)didFinishLoadingADWithPlacementID:(NSString *)placementID {
    NSLog(@"Interstitial loaded successfully");
}

- (void)didFailToLoadADWithPlacementID:(NSString *)placementID error:(NSError *)error {
    NSLog(@"Interstitial failed to load: %@", error);
}

- (void)didShowInterstitialWithPlacementID:(NSString *)placementID {
    NSLog(@"Interstitial displayed");
}

@end
```

#### Rewarded Video Ads

```objective-c
#import <AnyThinkSDK/AnyThinkSDK.h>

@interface RewardedViewController () <ATRewardedVideoDelegate>
@end

@implementation RewardedViewController

- (void)loadRewardedVideo {
    [[ATAdManager sharedManager] loadADWithPlacementID:@"topon_placement_id"
                                                 extra:nil
                                              delegate:self];
}

- (void)showRewardedVideo {
    if ([[ATAdManager sharedManager] rewardedVideoReadyForPlacementID:@"topon_placement_id"]) {
        [[ATAdManager sharedManager] showRewardedVideoWithPlacementID:@"topon_placement_id"
                                                       inViewController:self
                                                               delegate:self];
    }
}

#pragma mark - ATRewardedVideoDelegate

- (void)didFinishLoadingADWithPlacementID:(NSString *)placementID {
    NSLog(@"Rewarded video loaded successfully");
}

- (void)didRewardSuccessForPlacemenID:(NSString *)placementID extra:(NSDictionary *)extra {
    NSLog(@"User earned reward");
}

@end
```

#### Native Ads

```objective-c
#import <AnyThinkSDK/AnyThinkSDK.h>

@interface NativeViewController () <ATNativeADDelegate>
@end

@implementation NativeViewController

- (void)loadNative {
    [[ATAdManager sharedManager] loadADWithPlacementID:@"topon_placement_id"
                                                 extra:@{kATExtraInfoNativeAdSizeKey: [NSValue valueWithCGSize:CGSizeMake(320, 250)]}
                                              delegate:self];
}

#pragma mark - ATNativeADDelegate

- (void)didFinishLoadingADWithPlacementID:(NSString *)placementID {
    // Get native ad
    ATNativeADCache *nativeAd = [[ATAdManager sharedManager] getNativeADWithPlacementID:placementID];
    
    // Create custom view and render
    UIView *adView = [self createNativeAdViewWithNativeAd:nativeAd];
    [self.view addSubview:adView];
}

@end
```

## Version History

### 2.16.1.0 (2026-12-14)
- Upgraded OpAdxSdk dependency to 2.16.1
- CocoaPods Trunk is read-only; CocoaPods integration now uses git references (see "Important" at the top)
- Added Swift Package Manager support; SPM version is `2.16.100`

### 2.16.0.1 (2026-12-02)
- Fix missing atOnAdVideoStart in TopOn rewarded adapter

### 2.16.0.0 (2026-11-26)
- Upgraded OpAdxSdk dependency to 2.16.0

### 2.15.0.0 (2026-10-10)
- Upgraded OpAdxSdk dependency to 2.15.0

### 2.14.0.0 (2026-09-01)
- Upgraded OpAdxSdk dependency to 2.14.0

### 2.12.1.0 (2026-08-13)
- Upgraded OpAdxSdk dependency to 2.12.1

### 2.12.0.0 (2026-07-31)
- Upgraded OpAdxSdk dependency to 2.12.0

### 2.11.2.0 (2026-06-30)
- Upgraded OpAdxSdk dependency to 2.11.2

### 2.11.1.0 (2026-05-22)
- Upgraded OpAdxSdk dependency to 2.11.1

### 2.9.1.0 (2026-04-08)
- Upgraded OpAdxSdk dependency to 2.9.1

### 2.8.3.0 (2026-03-11)
- Built with Xcode 16.2 for improved compatibility

### 2.8.1.0 (2026-03-09)
- ✅ Support for TopOn SDK 6.5.34+
- ✅ Fixed native ad MediaView type conversion issue
- ✅ Fixed rewarded video reward callback logic
- ✅ Added ATSafeThreadArray for thread safety
- ✅ Optimized initialization callback queue management
- ✅ Improved lifecycle callbacks for all ad formats

### 2.8.0.0
- Initial release
- Support for Banner, Interstitial, Rewarded, Native, and Splash ad formats

## Important Notes

### 1. Thread Safety
The adapter uses `ATSafeThreadArray_OP` to ensure thread-safe initialization callbacks.

### 2. Callback Order
Strictly follows TopOn documentation requirements for callback order:
- Load success: `atOnAdLoadedExtra:`
- Display: `atOnAdShow:` → ad display callbacks
- Close: `atOnAdClosed:`

### 3. Native Ad Rendering
Native ads require proper interaction view registration:
```objective-c
[nativeAd registerViewForInteractionWithRootView:rootView
                                 interactionViews:interactionViews
                                   viewController:viewController
                                   clickableViews:clickableViews
                                adChoicePosition:position];
```

### 4. Error Handling
All errors are returned through TopOn's error callbacks with detailed error codes and messages.


### Common Issues

**Q: Ads not loading?**
A: Check the following:
1. Verify server parameters in TopOn dashboard are correct
2. Ensure Opera Ads SDK is successfully initialized
3. Review detailed error messages in logs

**Q: Initialization failed?**
A: Make sure correct `app_id` and `bundle_id` are configured in TopOn dashboard.

**Q: Native ad clicks not working?**
A: Verify that `registerViewForInteraction` method is called correctly.

## Sample Project

For complete sample projects, see:
- [OpAdxSDK Demo - TopOn Adapter](https://github.com/operaads/iOS-sdk/tree/main/Demo/ToponAdapter)

## Support

- 📧 Email: chenl@opera.com
- 📖 Documentation: [Opera Ads iOS SDK Documentation](https://doc.oa.opera.com/publisher/app/sdk/ios/)
- 🐛 Issue Tracker: [GitHub Issues](https://github.com/operaads/TPNiOSOperaSDKAdapter/issues)

## License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.

## Related Links

- [Opera Ads SDK](https://github.com/operaads/iOS-sdk)
- [TopOn/AnyThink Documentation](https://docs.toponad.com/)
- [CocoaPods](https://cocoapods.org/pods/TPNiOSOperaSDKAdapter)
