import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:cloud_functions/cloud_functions.dart';

class MonthlyPreviewFlags {
  final bool monthly;
  final bool firstPurchase;
  const MonthlyPreviewFlags({this.monthly = false, this.firstPurchase = false});

  // The callable returns only the current user's admin-managed flags.
  static Future<MonthlyPreviewFlags> load(String uid) async {
    if (FirebaseAuth.instance.currentUser?.uid != uid) {
      if (kDebugMode) debugPrint('[MonthlyPreview] auth user changed; skipped');
      return const MonthlyPreviewFlags();
    }
    if (!DateTime.now().toUtc().isBefore(DateTime.utc(2026, 11, 30, 16))) {
      if (kDebugMode) debugPrint('[MonthlyPreview] official start reached; preview not needed');
      return const MonthlyPreviewFlags();
    }
    if (kDebugMode) debugPrint('[MonthlyPreview] requesting us-central1/getMonthlyPreviewUs');
    try {
      final result = await FirebaseFunctions.instanceFor(region: 'us-central1')
          .httpsCallable('getMonthlyPreviewUs').call().timeout(const Duration(seconds: 8));
      if (FirebaseAuth.instance.currentUser?.uid != uid) return const MonthlyPreviewFlags();
      final data = Map<String, dynamic>.from(result.data as Map);
      final flags = MonthlyPreviewFlags(monthly: data['monthly'] == true,
          firstPurchase: data['firstPurchase'] == true);
      if (kDebugMode) {
        debugPrint('[MonthlyPreview] monthly=${flags.monthly}, firstPurchase=${flags.firstPurchase}');
      }
      return flags;
    } on FirebaseFunctionsException catch (error) {
      if (kDebugMode) debugPrint('[MonthlyPreview] callable error: ${error.code}');
      return const MonthlyPreviewFlags();
    } catch (error) {
      if (kDebugMode) debugPrint('[MonthlyPreview] request failed: ${error.runtimeType}');
      return const MonthlyPreviewFlags();
    }
  }
}
