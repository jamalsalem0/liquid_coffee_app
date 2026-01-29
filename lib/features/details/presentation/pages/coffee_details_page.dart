import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:liquidcoffee/features/home/presentation/widgets/visual_size_picker.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../home/data/models/coffee_model.dart';

import '../widgets/details_header.dart';
import '../widgets/description_section.dart';
import '../widgets/price_footer.dart';

class CoffeeDetailsPage extends StatefulWidget {
  final CoffeeModel coffee;
  final String source;

  const CoffeeDetailsPage({
    super.key,
    required this.coffee,
    required this.source,
  });

  @override
  State<CoffeeDetailsPage> createState() => _CoffeeDetailsPageState();
}

class _CoffeeDetailsPageState extends State<CoffeeDetailsPage> {
  String _selectedSize = 'M';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 160),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DetailsHeader(coffee: widget.coffee),

                  const Gap(30),

                  Hero(
                    tag: "${widget.coffee.id}_${widget.source}",
                    child: Center(
                      child: Container(
                        height: 260,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(40),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.3),
                              blurRadius: 40,
                              offset: const Offset(0, 20),
                            ),
                          ],
                          image: DecorationImage(
                            image: NetworkImage(widget.coffee.imagePath),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const Gap(30),

                  const Text(
                    "Description",
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Gap(10),
                  DescriptionSection(description: widget.coffee.description),

                  const Gap(30),

                  Row(
                    children: [
                      Container(
                        width: 4,
                        height: 24,
                        color: AppColors.primary,
                        margin: const EdgeInsets.only(right: 10),
                      ),
                      const Text(
                        "Size",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const Gap(20),

                  Center(
                    child: VisualSizePicker(
                      selectedSize: _selectedSize,
                      coffeeName: widget.coffee.name,
                      onSizeChanged: (val) =>
                          setState(() => _selectedSize = val),
                    ),
                  ),
                ],
              ),
            ),

            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: PriceFooter(coffee: widget.coffee),
            ),
          ],
        ),
      ),
    );
  }
}
