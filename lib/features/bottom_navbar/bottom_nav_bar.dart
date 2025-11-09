// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:gas_agency/features/cart/cart_screen.dart';
// import 'package:gas_agency/features/orders/myorders_screen.dart';
// import 'package:gas_agency/features/profile/profile_screen.dart';
//
// import '../ home/home_screen.dart';
//
// class BottomNavBar extends StatefulWidget {
//   const BottomNavBar({Key? key}) : super(key: key);
//
//   @override
//   State<BottomNavBar> createState() => _BottomNavBarState();
// }
//
// class _BottomNavBarState extends State<BottomNavBar> {
//   int _selectedIndex = 0;
//
//   final List<Widget> _screens = [
//     HomeScreen(),
//     MyOrdersScreen(),
//     CartScreen(),
//     const ProfileScreen(),
//   ];
//
//   void _onItemTapped(int index) {
//     setState(() => _selectedIndex = index);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: _screens[_selectedIndex],
//       bottomNavigationBar: BottomNavigationBar(
//         type: BottomNavigationBarType.fixed,
//         currentIndex: _selectedIndex,
//         onTap: _onItemTapped,
//         backgroundColor: Colors.white,
//         selectedItemColor: Colors.black,
//         unselectedItemColor: Colors.grey,
//         selectedFontSize: 12.sp,
//         unselectedFontSize: 12.sp,
//         iconSize: 22.sp,
//         items: [
//           BottomNavigationBarItem(
//             icon: Icon(Icons.home_outlined, size: 22.sp),
//             activeIcon: Icon(Icons.home, size: 22.sp),
//             label: "Home",
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.receipt_long_outlined, size: 22.sp),
//             activeIcon: Icon(Icons.receipt_long, size: 22.sp),
//             label: "My Order",
//           ),
//           // BottomNavigationBarItem(
//           //   icon: Icon(Icons.chat_bubble_outline, size: 22.sp),
//           //   activeIcon: Icon(Icons.chat_bubble, size: 22.sp),
//           //   label: "Messages",
//           // ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.shopping_cart_outlined, size: 22.sp),
//             activeIcon: Icon(Icons.shopping_cart, size: 22.sp),
//             label: "Cart",
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.person_outline, size: 22.sp),
//             activeIcon: Icon(Icons.person, size: 22.sp),
//             label: "Profile",
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_agency/features/cart/cart_screen.dart';
import 'package:gas_agency/features/orders/myorders_screen.dart';
import 'package:gas_agency/features/profile/profile_screen.dart';
import '../ home/home_screen.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({Key? key}) : super(key: key);

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar>
    with WidgetsBindingObserver {
  int _selectedIndex = 0;
  DateTime? _lastPressed;

  final List<Widget> _screens = [
    HomeScreen(),
    MyOrdersScreen(),
    CartScreen(),
    const ProfileScreen(),
  ];



  // ------------------------------
  // Lifecycle methods (onCreate, onResume, onPause)
  // ------------------------------
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    debugPrint("👉 onCreate: BottomNavBar created");
  }
  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }
  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      debugPrint("👉 onResume: App resumed");
    } else if (state == AppLifecycleState.paused) {
      debugPrint("👉 onPause: App paused");
    }
  }

  // ------------------------------
  // Back button handling
  // ------------------------------
  // Future<bool> _onWillPop() async {
  //   if (_selectedIndex != 0) {
  //     // If not on home, go back to home
  //     setState(() => _selectedIndex = 0);
  //     return false;
  //   }
  //
  //   final now = DateTime.now();
  //   if (_lastPressed == null ||
  //       now.difference(_lastPressed!) > const Duration(seconds: 2)) {
  //     _lastPressed = now;
  //
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(
  //         content: Text("Press back again to exit the app"),
  //         duration: Duration(seconds: 2),
  //       ),
  //     );
  //     return false;
  //   }
  //
  //   // Show exit confirmation
  //   final shouldExit = await showDialog<bool>(
  //     context: context,
  //     builder: (context) => AlertDialog(
  //       title: const Text("Exit App"),
  //       content: const Text("Are you sure you want to exit the app?"),
  //       actions: [
  //         TextButton(
  //           onPressed: () => Navigator.of(context).pop(false),
  //           child: const Text("No"),
  //         ),
  //         TextButton(
  //           onPressed: () => Navigator.of(context).pop(true),
  //           child: const Text("Yes"),
  //         ),
  //       ],
  //     ),
  //   );
  //
  //   return shouldExit ?? false;
  // }
  Future<bool> _onWillPop() async {
    if (_selectedIndex != 0) {
      // If not on home, go back to home
      setState(() => _selectedIndex = 0);
      return false;
    }

    final now = DateTime.now();
    if (_lastPressed == null ||
        now.difference(_lastPressed!) > const Duration(seconds: 2)) {
      _lastPressed = now;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Press back again to exit the app"),
          duration: Duration(seconds: 2),
        ),
      );
      return false;
    }

    // Show exit confirmation (modern clean design)
    final shouldExit = await showDialog<bool>(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10), // slight roundness
        ),
        backgroundColor: Colors.white,
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.exit_to_app, size: 50, color: Colors.black54),
              const SizedBox(height: 12),
              const Text(
                "Exit App?",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Are you sure you want to close the app?",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.black54, fontSize: 14),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[200],
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    onPressed: () => Navigator.of(context).pop(false),
                    child: const Text(
                      "Cancel",
                      style: TextStyle(color: Colors.black87),
                    ),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    onPressed: () => Navigator.of(context).pop(true),
                    child: const Text(
                      "Exit",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );

    return shouldExit ?? false;
  }

  // ------------------------------
  // UI Build
  // ------------------------------
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        body: _screens[_selectedIndex],
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          backgroundColor: Colors.white,
          selectedItemColor: Colors.black,
          unselectedItemColor: Colors.grey,
          selectedFontSize: 12.sp,
          unselectedFontSize: 12.sp,
          iconSize: 22.sp,
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined, size: 22.sp),
              activeIcon: Icon(Icons.home, size: 22.sp),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.receipt_long_outlined, size: 22.sp),
              activeIcon: Icon(Icons.receipt_long, size: 22.sp),
              label: "My Order",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart_outlined, size: 22.sp),
              activeIcon: Icon(Icons.shopping_cart, size: 22.sp),
              label: "Cart",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline, size: 22.sp),
              activeIcon: Icon(Icons.person, size: 22.sp),
              label: "Profile",
            ),
          ],
        ),
      ),
    );
  }
}
