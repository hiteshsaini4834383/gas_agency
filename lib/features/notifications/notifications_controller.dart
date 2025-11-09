import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NotificationController extends GetxController {
  // Observable list of notifications
  var notifications = <NotificationModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadNotifications();
  }

  // Load initial notifications
  void loadNotifications() {
    notifications.value = [
      NotificationModel(
        id: '1',
        title: 'Kathryn Sent You a Message',
        subtitle: 'Tap to see the message',
        time: '2 m ago',
        icon: Icons.chat_bubble_outline,
        isRead: false,
      ),
      NotificationModel(
        id: '2',
        title: 'Your Shipping Already Delivered',
        subtitle: 'Tap to see the detail shipping',
        time: '2 m ago',
        icon: Icons.inventory_2_outlined,
        isRead: false,
      ),
      NotificationModel(
        id: '3',
        title: 'Try The Latest Service From Tracky!',
        subtitle: 'Let\'s try the feature we provide',
        time: '2 m ago',
        icon: Icons.chat_bubble_outline,
        isRead: false,
      ),
      NotificationModel(
        id: '4',
        title: 'Get 20% Discount for First Transaction!',
        subtitle: 'For all transaction without requirements',
        time: '10 m ago',
        icon: Icons.local_offer_outlined,
        isRead: false,
      ),
    ];
  }

  // Clear all notifications
  void clearAllNotifications() {
    Get.dialog(
      AlertDialog(
        title: Text('Clear All Notifications'),
        content: Text('Are you sure you want to clear all notifications?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              notifications.clear();
              Get.back();
              Get.snackbar(
                'Success',
                'All notifications cleared',
                snackPosition: SnackPosition.BOTTOM,
              );
            },
            child: Text('Clear All'),
          ),
        ],
      ),
    );
  }

  // Handle notification tap
  void onNotificationTap(NotificationModel notification) {
    // Mark as read
    notification.isRead = true;
    notifications.refresh();

    // Handle different notification types
    switch (notification.id) {
      case '1':
      // Navigate to chat screen
        Get.snackbar('Navigation', 'Opening message from Kathryn');
        break;
      case '2':
      // Navigate to shipping details
        Get.snackbar('Navigation', 'Opening shipping details');
        break;
      case '3':
      // Navigate to new features
        Get.snackbar('Navigation', 'Opening Tracky features');
        break;
      case '4':
      // Navigate to discount offer
        Get.snackbar('Navigation', 'Opening discount offer');
        break;
      default:
        Get.snackbar('Info', 'Notification tapped');
    }
  }

  // Add new notification
  void addNotification(NotificationModel notification) {
    notifications.insert(0, notification);
  }

  // Remove specific notification
  void removeNotification(String id) {
    notifications.removeWhere((notification) => notification.id == id);
  }

  // Mark notification as read
  void markAsRead(String id) {
    final index = notifications.indexWhere((notification) => notification.id == id);
    if (index != -1) {
      notifications[index].isRead = true;
      notifications.refresh();
    }
  }

  // Get unread count
  int get unreadCount => notifications.where((notification) => !notification.isRead).length;
}

// Notification model class
class NotificationModel {
  final String id;
  final String title;
  final String subtitle;
  final String time;
  final IconData icon;
  bool isRead;
  final DateTime? createdAt;

  NotificationModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.time,
    required this.icon,
    this.isRead = false,
    this.createdAt,
  });

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'subtitle': subtitle,
      'time': time,
      'isRead': isRead,
      'createdAt': createdAt?.millisecondsSinceEpoch,
    };
  }

  // Create from JSON
  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'],
      title: json['title'],
      subtitle: json['subtitle'],
      time: json['time'],
      icon: Icons.notifications, // Default icon
      isRead: json['isRead'] ?? false,
      createdAt: json['createdAt'] != null
          ? DateTime.fromMillisecondsSinceEpoch(json['createdAt'])
          : null,
    );
  }
}