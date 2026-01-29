import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../manager/home_cubit.dart';

class CategorySelector extends StatelessWidget {
  const CategorySelector({super.key});

  final List<String> categories = const [
    "All Coffee",
    "Cappuccino",
    "Espresso",
    "Latte",
    "Flat White",
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        String currentSelected = "All Coffee";
        
        if (state is HomeLoaded) {
          currentSelected = state.selectedCategory;
        }

        return SizedBox(
          height: 45, 
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            physics: const BouncingScrollPhysics(),
            itemBuilder: (context, index) {
              final category = categories[index];
              final isSelected = currentSelected == category;

              return GestureDetector(
                onTap: () {
                  context.read<HomeCubit>().filterCoffees(category);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  margin: const EdgeInsets.only(right: 12),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.primary : const Color(0xFF21262E),
                    borderRadius: BorderRadius.circular(16),
                    border: isSelected 
                        ? null 
                        : Border.all(color: Colors.white.withOpacity(0.05)),
                  ),
                  child: Center(
                    child: Text(
                      category,
                      style: GoogleFonts.sora(
                        color: isSelected ? Colors.white : const Color(0xFF8D8F96),
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}