// lib/widgets/service_description.dart

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

/// Widget لعرض وصف الخدمة مع زر لفتح رابط "اقرأ المزيد" في المتصفح.
/// استخدم `isArabic: true` لعرض النص العربي (افتراضي false -> إنجليزي).
class AboutScreen extends StatelessWidget {
  final String? readMoreUrl;
  final bool isArabic;
  static const routName = "aboutScreen";
  const AboutScreen({super.key, this.readMoreUrl, this.isArabic = false});

  // Future<void> _openUrl(BuildContext context) async {
  //   final uri = Uri.parse(readMoreUrl!);
  //   if (!await canLaunchUrl(uri)) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //         content: Text(
  //           isArabic ? 'لا يمكن فتح الرابط' : 'Could not open link',
  //         ),
  //       ),
  //     );
  //     return;
  //   }
  //   try {
  //     await launchUrl(uri, mode: LaunchMode.externalApplication);
  //   } catch (e) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //         content: Text(isArabic ? 'خطأ عند فتح الرابط' : 'Error opening link'),
  //       ),
  //     );
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    // final readMoreLabel = isArabic ? 'اقرأ المزيد' : 'Read more';

    return Scaffold(
      appBar: AppBar(),
      // margin: const EdgeInsets.all(12),
      // shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      // elevation: 4,
      // child:
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Spacer(flex: 1),
            Text(
              "aboutTitle".tr(),
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            SelectableText(
              "aboutData".tr(),
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            // SelectableText(body, style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 16),
            // Row(
            //   children: [
            //     ElevatedButton.icon(
            //       onPressed: () => _openUrl(context),
            //       icon: const Icon(Icons.open_in_new),
            //       label: Text(readMoreLabel),
            //     ),
            //     const SizedBox(width: 12),
            // TextButton(
            //   onPressed: () {
            // // مثال: يمكنك وضع هنا حدث إضافي إذا أردت.
            //   },
            //   child: Text(isArabic ? 'مشاركة' : 'Share'),
            // ),
            //   ],
            // ),
            Spacer(flex: 3),
          ],
        ),
      ),
    );
  }
}
