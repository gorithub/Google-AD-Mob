import 'dart:io';

// all this unit Id is tesing id

class AdHelper {
  static String get bannerAdUnitId {
    if (Platform.isAndroid) {
      return '';
    } else if (Platform.isIOS) {
      return '';
    } else {
      throw UnsupportedError("Unsupported platform");
    }
  }
   static String get interstitialAdUnitId {
   if (Platform.isAndroid) {
     return '';
   } else if (Platform.isIOS) {
     return '';
   } else {
     throw UnsupportedError('Unsupported platform');
   }
 }
  static String get rewardedAdUnitId {
 if (Platform.isAndroid) {
   return '';
 } else if (Platform.isIOS) {
   return '';
 } else {
   throw UnsupportedError('Unsupported platform');
 }
}
}