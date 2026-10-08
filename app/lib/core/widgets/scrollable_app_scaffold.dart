import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:expense_simplified/core/constants/dimensions.dart';
import 'package:expense_simplified/core/theme/app_colors.dart';
import 'package:expense_simplified/core/utils/ui_utils.dart';
import 'package:expense_simplified/core/widgets/app_scaffold.dart';

/// Scrollable App Scaffold with centralized property handler
/// and automatic AppBar + BottomNavigationBar hide/unhide on scroll.
class ScrollableAppScaffold extends StatefulWidget {
  final String? title;
  final Widget? body;
  final Color? backgroundColor;
  final Widget? floatingActionButton;
  final FloatingActionButtonLocation? floatingActionButtonLocation;
  final Widget? drawer;
  final Widget? bottomNavigationBar;
  final List<Widget>? actions;
  final PreferredSizeWidget? appBar;
  final bool isScreenLoading;
  final bool isCircleBlur1;
  final bool? isCircleBlur2;
  final bool isCircleBlurCentered;
  final bool isBlurIntensityHigh;
  final bool extendBodyBehindAppBar;
  final double circleBlurRadius;
  final bool isAppBarAnimation;
  final bool isBottomBarAnimation;
  final ScrollPhysics? physics;

  const ScrollableAppScaffold({
    super.key,
    this.title,
    this.body,
    this.backgroundColor,
    this.floatingActionButton,
    this.floatingActionButtonLocation,
    this.drawer,
    this.bottomNavigationBar,
    this.actions,
    this.appBar,
    this.isScreenLoading = false,
    this.isCircleBlur1 = true,
    this.isCircleBlur2,
    this.isCircleBlurCentered = false,
    this.isBlurIntensityHigh = false,
    this.extendBodyBehindAppBar = false,
    this.circleBlurRadius = 250,
    this.isAppBarAnimation = true,
    this.isBottomBarAnimation = true,
    this.physics,
  });

  @override
  State<ScrollableAppScaffold> createState() => _ScrollableAppScaffoldState();
}

class _ScrollableAppScaffoldState extends State<ScrollableAppScaffold> {
  final ScrollController _scrollController = ScrollController();
  bool _isAppBarVisible = true;
  bool _isBottomBarVisible = true;
  GlobalKey<NestedScrollViewState> scrollViewKey = GlobalKey<NestedScrollViewState>();

  @override
  void initState() {
    super.initState();
    UiUtils.callAfterFrame(() {
      final outerScrollController = scrollViewKey.currentState?.outerController;
      outerScrollController?.addListener(() {
        if (outerScrollController.position.userScrollDirection == ScrollDirection.reverse) {
          if (_isAppBarVisible) setState(() => _isAppBarVisible = false);
        } else if (outerScrollController.position.userScrollDirection == ScrollDirection.forward) {
          if (!_isAppBarVisible) setState(() => _isAppBarVisible = true);
        }
      });
      final innerScrollController = scrollViewKey.currentState?.innerController;
      innerScrollController?.addListener(() {
        if (innerScrollController.position.userScrollDirection == ScrollDirection.reverse) {
          if (_isBottomBarVisible) setState(() => _isBottomBarVisible = false);
        } else if (innerScrollController.position.userScrollDirection == ScrollDirection.forward) {
          if (!_isBottomBarVisible) setState(() => _isBottomBarVisible = true);
        }
      });
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final animationDuration = const Duration(milliseconds: 600);

    return Scaffold(
      extendBodyBehindAppBar: widget.extendBodyBehindAppBar,
      backgroundColor: widget.backgroundColor ?? theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: NestedScrollView(
          // controller: _scrollController,
          physics: widget.physics,
          key: scrollViewKey,
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            SliverAppBar(
              backgroundColor: AppColors.transparent,
              surfaceTintColor: AppColors.transparent,
              automaticallyImplyLeading: false,
              flexibleSpace: AnimatedContainer(
                height: !widget.isAppBarAnimation || _isAppBarVisible ? 100 : 0,
                duration: animationDuration,
                child:
                    (widget.appBar ??
                    (widget.title != null
                        ? AppBar(title: Text(widget.title!), actions: widget.actions, backgroundColor: Colors.transparent, elevation: 0)
                        : null)),
              ),
              expandedHeight: kToolbarHeight, // keep space consistent
              floating: true,
              snap: true,
              pinned: true,
            ),
          ],
          body: AppScaffoldBody(
            isScreenLoading: widget.isScreenLoading,
            body: widget.body,
          ),
        ),
      ),

      floatingActionButtonLocation: widget.floatingActionButtonLocation,
      floatingActionButton: AnimatedContainer(
        height: !widget.isBottomBarAnimation || _isBottomBarVisible ? 110.h : 0,
        duration: animationDuration,
        child: widget.floatingActionButton!,
      ),
      drawer: widget.drawer,
      bottomNavigationBar: widget.bottomNavigationBar != null
          ? AnimatedContainer(
              duration: animationDuration,
              height: !widget.isBottomBarAnimation || _isBottomBarVisible ? kBottomNavigationBarHeight : 0,
              child: Wrap(children: [widget.bottomNavigationBar!]),
            )
          : null,
    );
  }
}
