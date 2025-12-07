import 'package:bookingapp/core/utils/app_colors.dart';
import 'package:bookingapp/core/utils/app_font_style.dart';
import 'package:bookingapp/core/utils/app_images.dart';
import 'package:bookingapp/features/presentation/home/models/drawer_model.dart';
import 'package:bookingapp/features/presentation/home/drawer/drawerScreen/about_screen.dart';
import 'package:bookingapp/features/presentation/home/drawer/drawerScreen/air_trip_screen.dart';
import 'package:bookingapp/features/presentation/home/drawer/drawerScreen/bus_trip_screen.dart';
import 'package:bookingapp/features/presentation/users/profiles/user_profile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bookingapp/core/blocs/theme_Cubit/theme_cubit.dart';

class TheDrawer extends StatelessWidget {
  const TheDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              color: AppColors.primaryColor,
              width: double.infinity,
              height: MediaQuery.of(context).size.height / 5,
              child: GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, UserProfile.routName);
                },
                child: Column(
                  children: [
                    Expanded(
                      child: CircleAvatar(
                        radius: MediaQuery.of(context).size.height / 17,
                        child: SvgPicture.asset(
                          Assets.imagesUserImageAccountAvatarProfileUser,
                          width: double.infinity,
                          height: double.infinity,
                        ),
                      ),
                    ),
                    Text("Elsp3awey", style: AppFontStyle.textStyle30WithCairo),
                  ],
                ),
              ),
            ),

            ...List.generate(listOfDrawer.length, (index) {
              final item = listOfDrawer[index];

              if (item.title == "Change theme") {
                return BlocBuilder<ThemeCubit, ThemeMode>(
                  builder: (context, mode) {
                    return ListTile(
                      leading: item.theIcon,
                      title: Text(item.title),
                      trailing: Switch(
                        value: mode == ThemeMode.dark,
                        onChanged: (value) {
                          context.read<ThemeCubit>().toggleTheme(value);
                        },
                      ),
                    );
                  },
                );
              }

              return ListTile(
                leading: item.theIcon,
                title: Text(item.title),
                onTap: () {
                  if (item.ontap != null) {
                    item.ontap!(context); // Pass the BuildContext explicitly
                  }
                },
              );
            }),
          ],
        ),
      ),
    );
  }
}

List<DrawerModel> listOfDrawer = [
  DrawerModel(
    theIcon: Icon(Icons.home),
    title: "home",
    ontap: (context) {
      Navigator.pop(context);
    },
  ),
  DrawerModel(
    theIcon: Icon(Icons.airplanemode_on),
    title: "Air Trip",
    ontap: (context) {
      Navigator.pushNamed(context, AirTripScreen.routName);
    },
  ),
  DrawerModel(
    theIcon: Icon(Icons.directions_bus_outlined),
    title: "Bus Trip",
    ontap: (context) {
      Navigator.pushNamed(context, BusTripScreen.routName);
    },
  ),
  DrawerModel(theIcon: Icon(Icons.settings), title: "settings"),
  DrawerModel(
    theIcon: Icon(Icons.info),
    title: "about",
    ontap: (context) {
      Navigator.pushNamed(context, AboutScreen.routName);
    },
  ),
  DrawerModel(theIcon: Icon(Icons.color_lens), title: "Change theme"),
];
