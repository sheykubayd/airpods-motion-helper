# airpods-motion-helper

A small Swift helper for reading AirPods head motion on iOS with async/await. It wraps Apple's `CMHeadphoneMotionManager`.

**Status:** early first version. Not yet tested on a device.

## Requirements

iOS 15 or later, headphones that support head motion (such as AirPods Pro), and `NSMotionUsageDescription` in your app's Info.plist.

## Install

In Xcode, choose **File > Add Package Dependencies** and enter `https://github.com/sheykubayd/airpods-motion-helper`. Choose the `main` branch, as there are no releases yet.

## Use

```swift
import AirPodsMotionHelper

let headphones = HeadphoneMotion()
for try await sample in headphones.samples() { print(sample.pitch, sample.accelerationY) }
```

## Who made this

I'm the developer of [AirSteps](https://apps.apple.com/gb/app/airsteps/id6847745233), an iPhone step counter that uses AirPods motion. AirSteps itself is closed source, and its step counting isn't part of this package.
