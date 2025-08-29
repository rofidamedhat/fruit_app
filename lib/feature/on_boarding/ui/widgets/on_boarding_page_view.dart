// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:tharwat_fruits_hub/core/const/app_images.dart';
import 'package:tharwat_fruits_hub/core/themeing/text_styles.dart';
import 'package:tharwat_fruits_hub/feature/on_boarding/ui/widgets/page_view_item.dart';


class OnBoardingPageView extends StatefulWidget {
  const OnBoardingPageView({super.key, required this.pageController});

  final PageController pageController;

  @override
  State<OnBoardingPageView> createState() => _OnBoardingPageViewState();
}

class _OnBoardingPageViewState extends State<OnBoardingPageView> {
  final List<PageViewItem> pageViewItems = [
    PageViewItem(
      backgroundImage: Assets.imagesSvgsOnboarding1Background,
      image: Assets.imagesSvgsOnboarding1Image,
      title: Text.rich(
        TextSpan(
          children: [
            TextSpan(text: 'مرحبا بك في ', style: TextStyles.font23BlackBold),
            TextSpan(text: 'Fruit', style: TextStyles.font23Green34Bold),
            TextSpan(text: 'HUB', style: TextStyles.font23Orange1EBold),
          ],
        ),
      ),
      subTitle:
          'اكتشف تجربة تسوق فريدة مع FruitHUB. استكشف مجموعتنا الواسعة من الفواكه الطازجة الممتازة واحصل على أفضل العروض والجودة العالية.',
      isVisible: true,
    ),
    PageViewItem(
      backgroundImage: Assets.imagesSvgsOnboarding2Background,
      image: Assets.imagesSvgsOnboarding2Image,
      title: Text('ابحث وتسوق', style: TextStyles.font23BlackBold),
      subTitle:
          'نقدم لك أفضل الفواكه المختارة بعناية. اطلع على التفاصيل والصور والتقييمات لتتأكد من اختيار الفاكهة المثالية',
      isVisible: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: widget.pageController,
      itemCount: 2,
      physics: const BouncingScrollPhysics(),
      onPageChanged: (value) {},
      itemBuilder: (context, index) {
        return pageViewItems[index];
      },
    );
  }
}
