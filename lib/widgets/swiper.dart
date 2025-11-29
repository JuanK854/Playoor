import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../model/audio_item.dart';

class Swiper extends StatefulWidget {
  final PageController pageController;
  final List<AudioItem> audioList;
  final int currentIndex;
  final Function(int) onpageChange;
  final Color color;

  const Swiper({
    super.key,
    required this.pageController,
    required this.audioList,
    required this.currentIndex,
    required this.onpageChange,
    required this.color,
  });

  @override
  State<Swiper> createState() => _SwiperState();
}

class _SwiperState extends State<Swiper> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        SizedBox(
          width: double.infinity,
          height: MediaQuery.of(context).size.height * .3,
          child: PageView.builder(
            controller: widget.pageController,
            itemCount: widget.audioList.length,
            onPageChanged: widget.onpageChange,
            itemBuilder: (context, index) => AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 10),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(50),
                child: Image.asset(
                  widget.audioList[index].imagePath ?? 'assets/default.png',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey[800],
                      child: const Icon(
                        Icons.music_note,
                        size: 80,
                        color: Colors.white54,
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 15),
        SmoothPageIndicator(
          controller: widget.pageController,
          count: widget.audioList.length,
          axisDirection: Axis.horizontal,
          effect: SlideEffect(
            spacing: 8.0,
            radius: 4.0,
            dotWidth: 24.0,
            dotHeight: 16.0,
            paintStyle: PaintingStyle.stroke,
            strokeWidth: 1.5,
            dotColor: Colors.grey,
            activeDotColor: widget.color,
          ),
        ),
      ],
    );
  }
}