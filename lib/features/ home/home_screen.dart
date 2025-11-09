
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../widgets/category_card_widget.dart';
import '../../widgets/product_item_widget.dart';
import '../notifications/notifications_screen.dart';
import 'home_controller.dart';
import 'package:flutter/services.dart';
import 'package:cached_network_image/cached_network_image.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late HomeController _controller;

  @override
  void initState() {
    super.initState();
    _controller = HomeController();
    _fetchData();
  }

  Future<void> _fetchData() async {
    await _controller.fetchHomePageData();
    setState(() {}); // Refresh UI after data fetch
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: const Color(0xFF2D3748),
        body: SafeArea(
          child: _controller.isLoading
              ? Center(
            child: CircularProgressIndicator(
              color: Color(0xFFFF6B35),
            ),
          )
              : _controller.errorMessage.isNotEmpty
              ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error_outline,
                    size: 48.sp, color: Colors.red),
                SizedBox(height: 16.h),
                Text(
                  'Error loading data',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  _controller.errorMessage,
                  style: TextStyle(fontSize: 14.sp, color: Colors.white70),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 16.h),
                ElevatedButton(
                  onPressed: _fetchData,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFFF6B35),
                  ),
                  child: Text('Retry'),
                ),
              ],
            ),
          )
              : RefreshIndicator(
            onRefresh: _fetchData,
            child: SingleChildScrollView(
              physics: AlwaysScrollableScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Background container with gradient
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0xFF2D3748),
                          Color(0xFF4A5568),
                        ],
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: 16.w, vertical: 10.h),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildTopBar(),
                          SizedBox(height: 20.h),
                          _buildSearchBar(),
                          SizedBox(height: 20.h),
                        ],
                      ),
                    ),
                  ),

                  // White content area
                  Transform.translate(
                    offset: Offset(0, -6.h),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(20.r),
                          topRight: Radius.circular(20.r),
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 16.w, vertical: 20.h),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildBannerSection(),
                            SizedBox(height: 30.h),

                            // LPG Section
                            if (_controller.lpgItems.isNotEmpty) ...[
                              _buildSectionTitle("LPG"),
                              SizedBox(height: 15.h),
                              _buildLPGSection(),
                              SizedBox(height: 30.h),
                            ],

                            // Water Bottle Section
                            if (_controller.waterItems.isNotEmpty) ...[
                              _buildSectionTitle("Water Bottle"),
                              SizedBox(height: 15.h),
                              _buildWaterBottleSection(),
                              SizedBox(height: 30.h),
                            ],

                            // Quiz Section
                            if (_controller.quizItems.isNotEmpty) ...[
                              _buildSectionTitle("Quiz"),
                              SizedBox(height: 15.h),
                              _buildQuizSection(),
                              SizedBox(height: 30.h),
                            ],

                            // Grocery Section
                            if (_controller.groceryProducts.isNotEmpty) ...[
                              _buildGroceryHeader(),
                              SizedBox(height: 15.h),
                              _buildGrocerySection(),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          height: 100.h,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/images/header.png"),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(8.r),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFF6B35),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Text(
                      "C",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    "Logo",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              // InkWell(
              //   onTap: () {
              //     Navigator.push(
              //       context,
              //       MaterialPageRoute(
              //         builder: (context) => NotificationScreen(),
              //       ),
              //     );
              //   },
              //   borderRadius: BorderRadius.circular(50),
              //   child: Stack(
              //     clipBehavior: Clip.none,
              //     children: [
              //       Container(
              //         padding: EdgeInsets.all(10.r),
              //         decoration: BoxDecoration(
              //           color: Colors.white.withOpacity(0.1),
              //           shape: BoxShape.circle,
              //         ),
              //         child: Icon(
              //           Icons.notifications_outlined,
              //           color: Colors.white,
              //           size: 20.sp,
              //         ),
              //       ),
              //       Positioned(
              //         right: 2,
              //         top: 2,
              //         child: Container(
              //           padding: EdgeInsets.all(4.r),
              //           decoration: BoxDecoration(
              //             color: Colors.red,
              //             shape: BoxShape.circle,
              //           ),
              //           constraints: BoxConstraints(
              //             minWidth: 16.w,
              //             minHeight: 16.h,
              //           ),
              //           child: Center(
              //             child: Text(
              //               '3',
              //               style: TextStyle(
              //                 color: Colors.white,
              //                 fontSize: 10.sp,
              //                 fontWeight: FontWeight.bold,
              //               ),
              //             ),
              //           ),
              //         ),
              //       ),
              //     ],
              //   ),
              // ),
              InkWell(
                onTap: () {
                  _controller.onNotificationTap(context);
                },
                borderRadius: BorderRadius.circular(50),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      padding: EdgeInsets.all(10.r),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.notifications_outlined,
                        color: Colors.white,
                        size: 22.sp,
                      ),
                    ),

                    // ✅ Show badge only if count > 0
                    if (_controller.notificationCount > 0)
                      Positioned(
                        right: 2,
                        top: 2,
                        child: Container(
                          padding: EdgeInsets.all(4.r),
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                          constraints: BoxConstraints(
                            minWidth: 16.w,
                            minHeight: 16.h,
                          ),
                          child: Center(
                            child: Text(
                              '${_controller.notificationCount}',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),

            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: const Color(0xFFFF6B35),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        children: [
          Icon(Icons.search, color: Colors.white, size: 20.sp),
          SizedBox(width: 12.w),
          Expanded(
            child: TextField(
              controller: _controller.searchController,
              style: TextStyle(color: Colors.white, fontSize: 14.sp),
              decoration: InputDecoration(
                hintText: "Search Product",
                hintStyle: TextStyle(
                  color: Colors.white.withOpacity(0.7),
                  fontSize: 14.sp,
                ),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget _buildBannerSection() {
  //   return Container(
  //     height: 180.h,
  //     width: double.infinity,
  //     decoration: BoxDecoration(
  //       borderRadius: BorderRadius.circular(12.r),
  //       image: const DecorationImage(
  //         image: AssetImage('assets/images/banner_bg.png'),
  //         fit: BoxFit.contain,
  //       ),
  //     ),
  //   );
  // }
  Widget _buildBannerSection() {
    if (_controller.bannerItems.isEmpty) {
      return const SizedBox.shrink(); // Hide if no banners
    }

    final PageController _pageController = PageController(viewportFraction: 0.9);
    int _currentPage = 0;

    // Auto-scroll setup
    Future.delayed(const Duration(milliseconds: 500), () {
      if (_controller.bannerItems.isNotEmpty) {
        Future.doWhile(() async {
          await Future.delayed(const Duration(seconds: 3));
          if (_pageController.hasClients && _controller.bannerItems.isNotEmpty) {
            _currentPage++;
            if (_currentPage >= _controller.bannerItems.length) _currentPage = 0;
            _pageController.animateToPage(
              _currentPage,
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeInOut,
            );
            return true;
          }
          return false;
        });
      }
    });

    return Column(
      children: [
        SizedBox(
          height: 140.h, // 🔹 Reduced height for smaller look
          child: PageView.builder(
            itemCount: _controller.bannerItems.length,
            controller: _pageController,
            itemBuilder: (context, index) {
              final banner = _controller.bannerItems[index];
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 5.w),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12.r),
                  child: CachedNetworkImage(
                    imageUrl: banner['icon_url'] ?? '',
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
                      color: Colors.grey.shade200,
                      child: const Center(
                        child: CircularProgressIndicator(color: Color(0xFFFF6B35)),
                      ),
                    ),
                    errorWidget: (context, url, error) => Container(
                      color: Colors.grey.shade300,
                      child: const Icon(Icons.broken_image, color: Colors.grey),
                    ),
                  ),
                ),
              );
            },
          ),
        ),

        // 🔹 Page indicator dots
        SizedBox(height: 8.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(_controller.bannerItems.length, (index) {
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: EdgeInsets.symmetric(horizontal: 3.w),
              height: 6.h,
              width: _currentPage == index ? 16.w : 6.w,
              decoration: BoxDecoration(
                color: _currentPage == index
                    ? const Color(0xFFFF6B35)
                    : Colors.grey.shade400,
                borderRadius: BorderRadius.circular(12.r),
              ),
            );
          }),
        ),
      ],
    );
  }


  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 18.sp,
        fontWeight: FontWeight.w600,
        color: Colors.black87,
      ),
    );
  }

  Widget _buildLPGSection() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final orientation = MediaQuery.of(context).orientation;
        final crossAxisCount = orientation == Orientation.portrait ? 2 : 4;
        final mainAxisSpacing = orientation == Orientation.portrait ? 10.h : 8.h;
        final childAspectRatio = orientation == Orientation.portrait ? 1.3 : 1.1;

        return GridView.builder(
          itemCount: _controller.lpgItems.length,
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 15.w,
            mainAxisSpacing: mainAxisSpacing,
            childAspectRatio: childAspectRatio,
          ),
          itemBuilder: (context, index) {
            final item = _controller.lpgItems[index];
            return CategoryCardWidget(
              title: item["title"] as String,
              imageUrl: item["icon_url"] as String, // 👈 Use icon_url from API
              onTap: () => _controller.onLPGCategoryTap(
                context,
                item["title"] as String,
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildWaterBottleSection() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final orientation = MediaQuery.of(context).orientation;
        final crossAxisCount = orientation == Orientation.portrait ? 2 : 4;
        final mainAxisSpacing = orientation == Orientation.portrait ? 10.h : 8.h;
        final childAspectRatio = orientation == Orientation.portrait ? 1.3 : 1.1;

        return GridView.builder(
          itemCount: _controller.waterItems.length,
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 15.w,
            mainAxisSpacing: mainAxisSpacing,
            childAspectRatio: childAspectRatio,
          ),
          itemBuilder: (context, index) {
            final item = _controller.waterItems[index];
            return CategoryCardWidget(
              title: item["title"] as String,
              imageUrl: item["icon_url"] as String, // 👈 Use icon_url from API
              onTap: () => _controller.onWaterCategoryTap(
                context,
                item["title"] as String,
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildQuizSection() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final orientation = MediaQuery.of(context).orientation;
        final crossAxisCount = orientation == Orientation.portrait ? 2 : 4;
        final mainAxisSpacing = orientation == Orientation.portrait ? 10.h : 8.h;
        final childAspectRatio = orientation == Orientation.portrait ? 1.3 : 1.1;

        return GridView.builder(
          itemCount: _controller.quizItems.length,
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 15.w,
            mainAxisSpacing: mainAxisSpacing,
            childAspectRatio: childAspectRatio,
          ),
          itemBuilder: (context, index) {
            final item = _controller.quizItems[index];
            return CategoryCardWidget(
              title: item["title"] as String,
              imageUrl: item["icon_url"] as String, // 👈 Use icon_url from API
              onTap: () => _controller.onQuizCategoryTap(
                context,
                item["title"] as String,
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildGroceryHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Grocery",
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        GestureDetector(
          // onTap: _controller.onSeeMoreTap,
          onTap: () => _controller.onSeeMoreTap(context, "grocery"),
          child: Text(
            "See More >",
            style: TextStyle(
              fontSize: 12.sp,
              color: const Color(0xFFFF6B35),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGrocerySection() {
    final colors = [
      [Colors.green.shade100, Colors.green.shade50],
      [Colors.orange.shade100, Colors.orange.shade50],
      [Colors.blue.shade100, Colors.blue.shade50],
      [Colors.purple.shade100, Colors.purple.shade50],
      [Colors.teal.shade100, Colors.teal.shade50],
      [Colors.pink.shade100, Colors.pink.shade50],
    ];

    return Column(
      children: _controller.groceryProducts.asMap().entries.map((entry) {
        final index = entry.key;
        final item = entry.value;
        final colorPair = colors[index % colors.length];

        return Container(
          margin: EdgeInsets.only(bottom: 12.h),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: colorPair,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 4,
                offset: const Offset(2, 3),
              ),
            ],
          ),
          child:
          ProductItemWidget(
            name: item['product_name'] as String,
            price: '₹${item['mrp_price']}/  ${item['measuring_unit']}',
            imageUrl: '', // Add image handling if available
            category: '(${item['category']})',
            description: item['description'] as String,
            onTap: () => _controller.onProductTap(item),
          ),
        );
      }).toList(),
    );
  }
}