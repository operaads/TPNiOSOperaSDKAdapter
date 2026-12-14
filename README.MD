# TPNiOSOperaSDKAdapter

Opera Ads SDK 的 TopOn/AnyThink 聚合平台自定义适配器。

[![CocoaPods Compatible](https://img.shields.io/cocoapods/v/TPNiOSOperaSDKAdapter.svg)](https://cocoapods.org/pods/TPNiOSOperaSDKAdapter)
[![Platform](https://img.shields.io/cocoapods/p/TPNiOSOperaSDKAdapter.svg?style=flat)](https://cocoapods.org/pods/TPNiOSOperaSDKAdapter)
[![License](https://img.shields.io/cocoapods/l/TPNiOSOperaSDKAdapter.svg?style=flat)](https://github.com/operaads/TPNiOSOperaSDKAdapter/blob/main/LICENSE)

[English](README_EN.MD) | 简体中文

## ⚠️ 重要通知：CocoaPods 集成方式变更（自 2.16.1.0 起）

### 发生了什么

CocoaPods 官方公共仓库 **Trunk 已于 2026-12-02 起永久转为只读**，不再接受任何新 pod 或已有 pod 的新版本（详见 [CocoaPods 官方公告](https://blog.cocoapods.org/CocoaPods-Specs-Repo/)）。因此：

- **TPNiOSOperaSDKAdapter 在 Trunk 上的最后一个版本为 `2.16.0.1`**，其依赖的 **OpAdxSdk 最后一个版本为 `2.16.0`**。从 `2.16.1.0` 起，二者都无法再通过 `pod 'xxx', '版本号'` 的方式直接安装。
- 已发布到 Trunk 的历史版本**不受影响**，仍可照常安装。
- CocoaPods 工具本身并未被禁用，`pod install` 依然可用；TopOn 等聚合平台 SDK 仍按原方式安装，只有 Opera Ads 的两个 pod 需要改为 **git 引用**。

### CocoaPods 用户：如何使用 2.16.1.0 及以后版本

在 `Podfile` 中将 `OpAdxSdk` 和本适配器都改为 git 地址 + tag：

```ruby
# 改动前（从 Trunk 获取）：
# pod 'OpAdxSdk', '2.16.0'
# pod 'TPNiOSOperaSDKAdapter', '2.16.0.1'

# 改动后（从 GitHub 获取）：
pod 'OpAdxSdk', :git => 'https://github.com/operaads/iOS-sdk.git', :tag => '2.16.1'
pod 'TPNiOSOperaSDKAdapter', :git => 'https://github.com/operaads/TPNiOSOperaSDKAdapter.git', :tag => '2.16.1.0'
```

然后执行 `pod install`（如果之前安装过，可执行 `pod update OpAdxSdk TPNiOSOperaSDKAdapter`）。

注意事项：

- **`OpAdxSdk` 必须在 Podfile 中显式以 git 方式声明**。适配器的 podspec 依赖 `OpAdxSdk 2.16.1`，而该版本不在 Trunk 上；如果只写适配器一行，`pod install` 会报 `None of your spec sources contain a spec satisfying the dependency: OpAdxSdk (= 2.16.1)`。
- 两个 tag 需要配套：适配器 `2.16.1.0` 对应 OpAdxSdk `2.16.1`（适配器版本号的前三位即为所需的 OpAdxSdk 版本）。
- git 引用**不支持 `~>` 等版本范围**，每次升级需手动修改两处 `:tag`。

### 未来方向：转向 Swift Package Manager

由于 CocoaPods 生态已停止更新，Opera Ads iOS SDK 整体将逐步转向 **Swift Package Manager**。**自 `2.16.1.0` 起，本适配器已支持 SPM**（SPM 版本号为 `2.16.100`，对应规则见下方[安装 > Swift Package Manager](#swift-package-manager推荐)）。推荐新接入以及有条件迁移的项目直接使用 SPM；CocoaPods git 引用方式在过渡期内继续维护。


## 概述

TPNiOSOperaSDKAdapter 是一个自定义聚合适配器，使 Opera Advertising SDK (OpAdxSdk) 能够与 TopOn (AnyThink) 聚合平台无缝集成。该适配器将 Opera Ads SDK 的回调桥接到 TopOn 的聚合回调，实现通过 TopOn 平台进行广告投放。

## 支持的广告格式

- ✅ Banner 广告（标准、MREC）
- ✅ 插屏广告（Interstitial）
- ✅ 激励视频广告（Rewarded Video）
- ✅ 原生广告（Native）
- ✅ 开屏广告/App Open 广告（Splash/App Open）

## 版本要求

- iOS 13.0+
- TopOn SDK 6.5.34+
- OpAdxSdk 2.16.1
- Xcode 16.0+

## 安装

### Swift Package Manager（推荐）

自 `2.16.1.0` 起支持 Swift Package Manager。

#### 版本号对应关系

SPM 只支持三段式语义化版本（`x.y.z`），而适配器沿用四段式版本号 `A.B.C.D`（前三段即所依赖的 OpAdxSdk 版本，第四段为适配器自身的修订号）。参照 Google Mobile Ads 官方适配器的做法，SPM 版本号按 **`A.B.(C×100+D)`** 映射：

| 适配器版本（CocoaPods tag） | SPM 版本（SPM tag） | 依赖的 OpAdxSdk |
|---|---|---|
| `2.16.1.0` | `2.16.100` | `2.16.1` |
| `2.16.1.1`（示例） | `2.16.101` | `2.16.1` |
| `2.17.0.0`（示例） | `2.17.0` | `2.17.0` |

两种 tag 指向同一份 xcframework，只是写法不同；SPM 会自动忽略四段式 tag。

#### 在 Xcode 中添加

1. 选择 **File > Add Package Dependencies...**
2. 输入仓库地址：
   ```
   https://github.com/operaads/TPNiOSOperaSDKAdapter
   ```
3. Dependency Rule 选择 **Exact Version**，填入 `2.16.100`
4. 将 `TPNiOSOperaSDKAdapter` 添加到 App target。`OpAdxSdk`（精确为 `2.16.1`）和 TopOn SDK（`TPNiOS`）会作为依赖自动引入，**无需单独添加**
5. 在 App target 的 **Build Settings > Other Linker Flags** 中添加 **`-ObjC`**（必需）

#### 在 Package.swift 中添加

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

#### 注意事项

- **必须添加 `-ObjC`**：适配器是静态库，由 TopOn 在运行时按类名加载，代码中不会直接引用。不加 `-ObjC` 时链接器会把适配器的类裁掉，运行时 TopOn 找不到 Opera 适配器，表现为广告无法填充。
- **TopOn SDK 版本范围**：SPM 方式会从 [TPNiOS_SPM](https://github.com/topon-packages/TPNiOS_SPM) 拉取 `TPNiOS`，允许的版本范围为 `6.5.86 ..< 7.0.0`。如果你的工程已经通过 SPM 引入了 TopOn SDK，版本需落在该范围内。
- **不要混用 CocoaPods 和 SPM**：同一个 SDK（OpAdxSdk、TopOn SDK、本适配器）只能选一种方式集成，否则会出现重复符号。
- **从 CocoaPods 迁移**：从 `Podfile` 删除 `OpAdxSdk` 和 `TPNiOSOperaSDKAdapter`（如果 TopOn SDK 也改用 SPM，一并删除）并执行 `pod install`，再按上面的步骤添加 SPM 依赖。注意 `-ObjC` 原本可能是由 CocoaPods 的 xcconfig 自动带上的，迁移后需要在 App target 中手动添加。

> TopOn 官方 SPM 包最早只提供 6.5.86，因此 SPM 方式要求 TPNiOS ≥ 6.5.86（CocoaPods 方式仍支持 6.5.34+）。


### CocoaPods

在您的 `Podfile` 中添加：

```ruby
# TopOn SDK
pod 'TPNiOS', '~> 6.5.34'

# Opera Ads SDK
pod 'OpAdxSdk', :git => 'https://github.com/operaads/iOS-sdk.git', :tag => '2.16.1'

# Opera Ads TopOn 适配器
pod 'TPNiOSOperaSDKAdapter', :git => 'https://github.com/operaads/TPNiOSOperaSDKAdapter.git', :tag => '2.16.1.0'
```

然后运行：

```bash
pod install
```

#### 安装失败：CDN HTTP/2 错误

若 `pod install` 报如下错误：

```
[!] CDN: trunk URL couldn't be downloaded: https://cdn.cocoapods.org/Specs/.../xxx.podspec.json
Response: Error in the HTTP2 framing layer
```

这是 CocoaPods CDN 的 HTTP/2 传输层问题，与 Podspec 本身无关（直接用 `curl` 访问该 URL 通常可正常返回 200）。禁用 HTTP/2 后重试即可：

```bash
COCOAPODS_DISABLE_HTTP2=1 pod install
```

## 快速开始

### 1. 初始化 TopOn SDK

```objective-c
#import <AnyThinkSDK/AnyThinkSDK.h>

// 在 AppDelegate 中初始化
- (BOOL)application:(UIApplication *)application 
    didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    
    // 配置 TopOn
    [[ATAPI sharedInstance] setAppID:@"your_topon_app_id" 
                              appKey:@"your_topon_app_key"];
    
    // 添加 Opera Ads 为自定义广告平台
    // TopOn 会自动识别并使用 OpAdxToponInitAdapter
    
    return YES;
}
```

### 2. 配置广告位

在 TopOn 后台配置广告位时：

1. 选择"自定义广告平台"
2. 填写服务器参数（JSON格式）：

```json
{
  "app_id": "your_opera_app_id",
  "bundle_id": "your_bundle_id",
  "slot_id": "your_opera_placement_id"
}
```

### 3. 加载和展示广告

使用 TopOn 标准 API 加载和展示广告：

#### Banner 广告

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
    NSLog(@"Banner 加载成功");
    [self.view addSubview:bannerView];
}

- (void)didFailToLoadADWithBannerView:(ATBannerView *)bannerView error:(NSError *)error {
    NSLog(@"Banner 加载失败: %@", error);
}

@end
```

#### 插屏广告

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
    NSLog(@"插屏广告加载成功");
}

- (void)didFailToLoadADWithPlacementID:(NSString *)placementID error:(NSError *)error {
    NSLog(@"插屏广告加载失败: %@", error);
}

- (void)didShowInterstitialWithPlacementID:(NSString *)placementID {
    NSLog(@"插屏广告展示");
}

@end
```

#### 激励视频广告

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
    NSLog(@"激励视频加载成功");
}

- (void)didRewardSuccessForPlacemenID:(NSString *)placementID extra:(NSDictionary *)extra {
    NSLog(@"用户获得奖励");
}

@end
```

#### 原生广告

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
    // 获取原生广告
    ATNativeADCache *nativeAd = [[ATAdManager sharedManager] getNativeADWithPlacementID:placementID];
    
    // 创建自定义视图并渲染
    UIView *adView = [self createNativeAdViewWithNativeAd:nativeAd];
    [self.view addSubview:adView];
}

@end
```

## 版本历史

### 2.16.1.0 (2026-12-14)
- 升级依赖 OpAdxSdk 至 2.16.1
- CocoaPods Trunk 已只读，CocoaPods 集成改为 git 引用方式（见文档顶部“重要通知”）
- 新增 Swift Package Manager 支持，SPM 版本号为 `2.16.100`

### 2.16.0.1 (2026-12-02)
- 修复 TopOn 激励视频适配器缺少 atOnAdVideoStart 回调的问题

### 2.16.0.0 (2026-11-26)
- 升级依赖 OpAdxSdk 至 2.16.0

### 2.15.0.0 (2026-10-10)
- 升级依赖 OpAdxSdk 至 2.15.0

### 2.14.0.0 (2026-09-01)
- 升级依赖 OpAdxSdk 至 2.14.0

### 2.12.1.0 (2026-08-13)
- 升级依赖 OpAdxSdk 至 2.12.1

### 2.12.0.0 (2026-07-31)
- 升级依赖 OpAdxSdk 至 2.12.0

### 2.11.2.1 (2026-07-09)
- 修复错误，升级到 2.11.2.1

### 2.11.2.0 (2026-06-30)
- 升级依赖 OpAdxSdk 至 2.11.2

### 2.11.1.0 (2026-05-22)
- 升级依赖 OpAdxSdk 至 2.11.1

### 2.9.1.0 (2026-04-08)
- 升级依赖 OpAdxSdk 至 2.9.1

### 2.8.3.0 (2026-03-11)
- 使用xcode(16.2)编译,提高兼容性

### 2.8.1.0 (2026-03-09)
- ✅ 支持 TopOn SDK 6.5.34+
- ✅ 修复原生广告 MediaView 类型转换问题
- ✅ 修复激励视频奖励回调逻辑
- ✅ 添加 ATSafeThreadArray 实现线程安全
- ✅ 优化初始化回调队列管理
- ✅ 完善所有广告格式的生命周期回调

### 2.8.0.0
- 初始版本
- 支持 Banner、Interstitial、Rewarded、Native、Splash 广告格式

## 注意事项

### 1. 线程安全
适配器使用 `ATSafeThreadArray_OP` 确保初始化回调的线程安全。

### 2. 回调顺序
严格遵循 TopOn 文档要求的回调顺序：
- 加载成功：`atOnAdLoadedExtra:`
- 展示：`atOnAdShow:` → 广告展示回调
- 关闭：`atOnAdClosed:`

### 3. 原生广告渲染
原生广告需要正确注册交互视图：
```objective-c
[nativeAd registerViewForInteractionWithRootView:rootView
                                 interactionViews:interactionViews
                                   viewController:viewController
                                   clickableViews:clickableViews
                                adChoicePosition:position];
```

### 4. 错误处理
所有错误都会通过 TopOn 的错误回调返回，包含详细的错误码和错误信息。


### 常见问题

**Q: 广告无法加载？**
A: 检查以下项：
1. TopOn 后台配置的服务器参数是否正确
2. Opera Ads SDK 是否成功初始化
3. 查看日志中的详细错误信息

**Q: 初始化失败？**
A: 确保在 TopOn 后台配置了正确的 `app_id` 和 `bundle_id`。

**Q: 原生广告点击无效？**
A: 检查是否正确调用了 `registerViewForInteraction` 方法。

## 示例项目

完整的示例项目请参考：
- [OpAdxSDK Demo - TopOn Adapter](https://github.com/operaads/iOS-sdk/tree/main/Demo/ToponAdapter)

## 技术支持

- 📧 Email: chenl@opera.com
- 📖 文档: [Opera Ads iOS SDK 文档](https://doc.oa.opera.com/publisher/app/sdk/ios/)
- 🐛 问题反馈: [GitHub Issues](https://github.com/operaads/TPNiOSOperaSDKAdapter/issues)

## 许可证

本项目采用 MIT 许可证。详见 [LICENSE](LICENSE) 文件。

## 相关链接

- [Opera Ads SDK](https://github.com/operaads/iOS-sdk)
- [TopOn/AnyThink 文档](https://docs.toponad.com/)
- [CocoaPods](https://cocoapods.org/pods/TPNiOSOperaSDKAdapter)
