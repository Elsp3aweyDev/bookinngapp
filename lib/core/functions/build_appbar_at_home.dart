import 'package:auto_size_text/auto_size_text.dart';
import 'package:bookingapp/core/utils/app_font_style.dart';
import 'package:bookingapp/core/utils/app_images.dart';
import 'package:bookingapp/features/presentation/users/profiles/user_profile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

AppBar buildAppbarAtHome(BuildContext context) {
  return AppBar(
    actions: [
      SizedBox(
        height: 60,
        width: MediaQuery.of(context).size.width / 2.5,
        child: ListTile(
          onTap: () {
            Navigator.pushNamed(context, UserProfile.routName);
          },
          subtitle: SizedBox(
            height: 100,
            child: AutoSizeText(
              textAlign: TextAlign.center,
              "Elsp3awey",
              style: TextStyle(
                fontSize: AppFontStyle.textStyle30WithCairo.fontSize,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              minFontSize: 10,
              maxFontSize: 20,
            ),
          ),
          contentPadding: EdgeInsets.zero,
          titleAlignment: ListTileTitleAlignment.top,
          title: SizedBox(
            width: 100,
            height: 20,
            child: AutoSizeText(
              textAlign: TextAlign.center,
              "Welcome..",
              minFontSize: 5,
              maxFontSize: 50,
            ),
          ),
          trailing: Padding(
            padding: const EdgeInsets.only(right: 10),
            child: CircleAvatar(
              child: SvgPicture.asset(
                Assets.imagesUserImageAccountAvatarProfileUser,
              ),
            ),
          ),
        ),
      ),
    ],
    // centerTitle: true,
    // title: Text("homePage"),
  );
}
