import 'dart:io';
import 'package:device_info/device_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter_web_browser/flutter_web_browser.dart';

void openInAppBrowser(String url) {
  FlutterWebBrowser.openWebPage(
    url: url,
    customTabsOptions: const CustomTabsOptions(
      colorScheme: CustomTabsColorScheme.dark,
      defaultColorSchemeParams: CustomTabsColorSchemeParams(
        toolbarColor: Colors.black,
        secondaryToolbarColor: Colors.black,
        navigationBarColor: Colors.black,
      ),
      shareState: CustomTabsShareState.on,
      instantAppsEnabled: true,
      showTitle: true,
      urlBarHidingEnabled: true,
    ),
    safariVCOptions: const SafariViewControllerOptions(
      barCollapsingEnabled: true,
      preferredBarTintColor: Colors.black,
      preferredControlTintColor: Colors.black,
      dismissButtonStyle: SafariViewControllerDismissButtonStyle.close,
      modalPresentationCapturesStatusBarAppearance: true,
    ),
  );
}

class DeviceInfo {
  String deviceType;
  String deviceId;
  DeviceInfo({required this.deviceType, required this.deviceId});
}

Future<DeviceInfo> getDeviceInfo() async {
  DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
  if (Platform.isAndroid) {
    AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
    return DeviceInfo(deviceType: "Android", deviceId: androidInfo.androidId);
  } else if (Platform.isIOS) {
    IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
    return DeviceInfo(deviceType: "iOS", deviceId: iosInfo.identifierForVendor);
  }
  return DeviceInfo(deviceType: Platform.operatingSystem, deviceId: "Unknown");
}