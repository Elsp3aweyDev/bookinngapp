import 'package:bookingapp/core/utils/app_images.dart';
import 'package:bookingapp/data/models/onboarding_model.dart';
import 'package:easy_localization/easy_localization.dart';

List<OnBoardingModel> onBoardigList = [
  OnBoardingModel(
    title: "onBoarding title".tr(),
    textBody: "you have more than products in the world",
    image: Assets.imagesOnBoardingImagesImageGirl,
  ),
  OnBoardingModel(
    title: "E-Ticket",
    textBody: "you have more than products in the world",
    image: Assets.imagesOnBoardingImagesImageTower,
  ),
  OnBoardingModel(
    title: "Refund",
    textBody: "you have more than products in the world",
    image: Assets.imagesOnBoardingImagesImagePhotos,
  ),
];
