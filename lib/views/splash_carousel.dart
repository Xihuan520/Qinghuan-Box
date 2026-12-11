import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// 启动照片轮播：三张照片各停留约 1 秒，共约 3 秒后回调 [onFinished]。
///
/// 该页面不依赖 Provider / 本地化 / 主题，可在内核与数据初始化期间先行
/// 展示；初始化完成且轮播结束后，由 main 切换到正式 [Application]。
class SplashCarousel extends StatefulWidget {
  const SplashCarousel({
    super.key,
    required this.onFinished,
  });

  final VoidCallback onFinished;

  @override
  State<SplashCarousel> createState() => _SplashCarouselState();
}

class _SplashCarouselState extends State<SplashCarousel> {
  static const List<String> _images = <String>[
    'assets/images/splash/splash_1.jpg',
    'assets/images/splash/splash_2.jpg',
    'assets/images/splash/splash_3.jpg',
  ];

  static const Duration _slideDuration = Duration(seconds: 1);
  static const Duration _transitionDuration = Duration(milliseconds: 250);

  int _index = 0;
  Timer? _timer;
  bool _finished = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      for (final asset in _images) {
        precacheImage(AssetImage(asset), context);
      }
    });
    _timer = Timer.periodic(_slideDuration, (timer) {
      if (_index >= _images.length - 1) {
        timer.cancel();
        _finish();
        return;
      }
      setState(() => _index += 1);
    });
  }

  void _finish() {
    if (_finished) {
      return;
    }
    _finished = true;
    widget.onFinished();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light,
        child: Scaffold(
          backgroundColor: Colors.black,
          body: Stack(
            fit: StackFit.expand,
            children: <Widget>[
              AnimatedSwitcher(
                duration: _transitionDuration,
                switchInCurve: Curves.easeOut,
                switchOutCurve: Curves.easeIn,
                child: Image.asset(
                  _images[_index],
                  key: ValueKey<int>(_index),
                  fit: BoxFit.cover,
                  gaplessPlayback: true,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
