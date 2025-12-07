import 'package:bookingapp/core/blocs/on_boarding_cubit.dart'
    show OnBoardingPageCubit;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DotsController extends StatelessWidget {
  final int itemCount;
  const DotsController({super.key, required this.itemCount});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OnBoardingPageCubit, int>(
      builder: (context, currentIndex) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(itemCount, (index) {
            final isActive = index == currentIndex;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: isActive ? 20 : 8,
              height: 8,
              decoration: BoxDecoration(
                color: isActive ? Colors.blueAccent : Colors.grey.shade400,
                borderRadius: BorderRadius.circular(12),
              ),
            );
          }),
        );
      },
    );
  }
}
