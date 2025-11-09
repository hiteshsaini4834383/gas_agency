// // Order status enum
// enum OrderStatus { pending, onProcess, delivered }
//
// // Order Model
// class Order {
//   final int orderId;
//   final String orderUniqueId;
//   final int customerId;
//   final int agentId;
//   final int saveAddressId;
//   final String checkoutType;
//   final String totalAmount;
//   final String? paidAmount;
//   final String? dueAmount;
//   final String paymentStatus;
//   final String orderStatus;
//   final int? deliveryBoyId;
//   final String orderDate;
//   final String? deliveredDate;
//   final List<OrderItem> orderItems;
//   final Address address;
//
//   Order({
//     required this.orderId,
//     required this.orderUniqueId,
//     required this.customerId,
//     required this.agentId,
//     required this.saveAddressId,
//     required this.checkoutType,
//     required this.totalAmount,
//     this.paidAmount,
//     this.dueAmount,
//     required this.paymentStatus,
//     required this.orderStatus,
//     this.deliveryBoyId,
//     required this.orderDate,
//     this.deliveredDate,
//     required this.orderItems,
//     required this.address,
//   });
//
//   // Convert from JSON
//   factory Order.fromJson(Map<String, dynamic> json) {
//     return Order(
//       orderId: json['order_id'] ?? 0,
//       orderUniqueId: json['order_unique_id'] ?? '',
//       customerId: json['customer_id'] ?? 0,
//       agentId: json['agent_id'] ?? 0,
//       saveAddressId: json['save_address_id'] ?? 0,
//       checkoutType: json['checkout_type'] ?? '',
//       totalAmount: json['total_amount']?.toString() ?? '0',
//       paidAmount: json['paid_amount']?.toString(),
//       dueAmount: json['due_amount']?.toString(),
//       paymentStatus: json['payment_status'] ?? 'Pending',
//       orderStatus: json['order_status'] ?? 'Pending',
//       deliveryBoyId: json['delivery_boy_id'],
//       orderDate: json['order_date'] ?? '',
//       deliveredDate: json['delivered_date'],
//       orderItems: (json['order_items'] as List?)
//           ?.map((item) => OrderItem.fromJson(item))
//           .toList() ??
//           [],
//       address: Address.fromJson(json['address'] ?? {}),
//     );
//   }
//
//   // Get OrderStatus enum from string
//   OrderStatus get status {
//     switch (orderStatus.toLowerCase()) {
//       case 'pending':
//         return OrderStatus.pending;
//       case 'onprocess':
//       case 'on process':
//         return OrderStatus.onProcess;
//       case 'delivered':
//         return OrderStatus.delivered;
//       default:
//         return OrderStatus.pending;
//     }
//   }
//
//   // Get formatted date (e.g., "06 Nov 2025")
//   String get formattedDate {
//     try {
//       final date = DateTime.parse(orderDate);
//       final months = [
//         'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
//         'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
//       ];
//       return '${date.day.toString().padLeft(2, '0')} ${months[date.month - 1]} ${date.year}';
//     } catch (e) {
//       return orderDate;
//     }
//   }
//
//   // Get total quantity
//   int get totalQuantity {
//     return orderItems.fold(0, (sum, item) => sum + item.quantity);
//   }
//
//   // Get first product image
//   String get productImage {
//     if (orderItems.isNotEmpty &&
//         orderItems.first.product.productMedia.isNotEmpty) {
//       return orderItems.first.product.productMedia.first.mediaLink;
//     }
//     return '';
//   }
//
//   // Get product name
//   String get productName {
//     if (orderItems.isNotEmpty) {
//       return orderItems.first.product.productName;
//     }
//     return 'Unknown Product';
//   }
//
//   // Get product description
//   String get productDescription {
//     if (orderItems.isNotEmpty) {
//       return orderItems.first.product.description;
//     }
//     return '';
//   }
// }
//
// // Order Item Model
// class OrderItem {
//   final int orderItemId;
//   final int orderId;
//   final int productId;
//   final int quantity;
//   final String status;
//   final Product product;
//
//   OrderItem({
//     required this.orderItemId,
//     required this.orderId,
//     required this.productId,
//     required this.quantity,
//     required this.status,
//     required this.product,
//   });
//
//   factory OrderItem.fromJson(Map<String, dynamic> json) {
//     return OrderItem(
//       orderItemId: json['order_item_id'] ?? 0,
//       orderId: json['order_id'] ?? 0,
//       productId: json['product_id'] ?? 0,
//       quantity: json['quantity'] ?? 0,
//       status: json['status'] ?? 'Active',
//       product: Product.fromJson(json['product'] ?? {}),
//     );
//   }
// }
//
// // Product Model
// class Product {
//   final int productId;
//   final int adminId;
//   final String productName;
//   final String description;
//   final String category;
//   final String productType;
//   final String measuringUnit;
//   final int measurement;
//   final int wholesalePrice;
//   final int mrpPrice;
//   final int stockQuantity;
//   final String status;
//   final List<ProductMedia> productMedia;
//
//   Product({
//     required this.productId,
//     required this.adminId,
//     required this.productName,
//     required this.description,
//     required this.category,
//     required this.productType,
//     required this.measuringUnit,
//     required this.measurement,
//     required this.wholesalePrice,
//     required this.mrpPrice,
//     required this.stockQuantity,
//     required this.status,
//     required this.productMedia,
//   });
//
//   factory Product.fromJson(Map<String, dynamic> json) {
//     return Product(
//       productId: json['product_id'] ?? 0,
//       adminId: json['admin_id'] ?? 0,
//       productName: json['product_name'] ?? '',
//       description: json['description'] ?? '',
//       category: json['category'] ?? '',
//       productType: json['product_type'] ?? '',
//       measuringUnit: json['measuring_unit'] ?? '',
//       measurement: json['measurement'] ?? 0,
//       wholesalePrice: json['wholesale_price'] ?? 0,
//       mrpPrice: json['mrp_price'] ?? 0,
//       stockQuantity: json['stock_quantity'] ?? 0,
//       status: json['status'] ?? 'Active',
//       productMedia: (json['product_media'] as List?)
//           ?.map((media) => ProductMedia.fromJson(media))
//           .toList() ??
//           [],
//     );
//   }
// }
//
// // Product Media Model
// class ProductMedia {
//   final int productMediaId;
//   final int productId;
//   final String mediaType;
//   final String mediaLink;
//
//   ProductMedia({
//     required this.productMediaId,
//     required this.productId,
//     required this.mediaType,
//     required this.mediaLink,
//   });
//
//   factory ProductMedia.fromJson(Map<String, dynamic> json) {
//     return ProductMedia(
//       productMediaId: json['product_media_id'] ?? 0,
//       productId: json['product_id'] ?? 0,
//       mediaType: json['media_type'] ?? 'photo',
//       mediaLink: json['media_link'] ?? '',
//     );
//   }
// }
//
// // Address Model
// class Address {
//   final int saveAddressId;
//   final String houseNo;
//   final String buildingName;
//   final String area;
//   final String district;
//   final String state;
//   final String country;
//   final String pinCode;
//   final String addressType;
//
//   Address({
//     required this.saveAddressId,
//     required this.houseNo,
//     required this.buildingName,
//     required this.area,
//     required this.district,
//     required this.state,
//     required this.country,
//     required this.pinCode,
//     required this.addressType,
//   });
//
//   factory Address.fromJson(Map<String, dynamic> json) {
//     return Address(
//       saveAddressId: json['save_address_id'] ?? 0,
//       houseNo: json['house_no'] ?? '',
//       buildingName: json['building_name'] ?? '',
//       area: json['area'] ?? '',
//       district: json['district'] ?? '',
//       state: json['state'] ?? '',
//       country: json['country'] ?? '',
//       pinCode: json['pin_code'] ?? '',
//       addressType: json['address_type'] ?? 'Home',
//     );
//   }
//
//   // Get full address string
//   String get fullAddress {
//     return '$houseNo, $buildingName, $area, $district, $state, $country - $pinCode';
//   }
// }
// models/order_model.dart

enum OrderStatus { pending, onProcess, delivered }

class Order {
  final int orderId;
  final String orderUniqueId;
  final int customerId;
  final int agentId;
  final int saveAddressId;
  final String checkoutType;
  final String totalAmount;
  final String? paidAmount;
  final String? dueAmount;
  final String paymentStatus;
  final String orderStatus;
  final int? deliveryBoyId;
  final String orderDate;
  final String? deliveredDate;
  final List<OrderItem> orderItems;
  final Address address;

  Order({
    required this.orderId,
    required this.orderUniqueId,
    required this.customerId,
    required this.agentId,
    required this.saveAddressId,
    required this.checkoutType,
    required this.totalAmount,
    this.paidAmount,
    this.dueAmount,
    required this.paymentStatus,
    required this.orderStatus,
    this.deliveryBoyId,
    required this.orderDate,
    this.deliveredDate,
    required this.orderItems,
    required this.address,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      orderId: json['order_id'] ?? 0,
      orderUniqueId: json['order_unique_id'] ?? '',
      customerId: json['customer_id'] ?? 0,
      agentId: json['agent_id'] ?? 0,
      saveAddressId: json['save_address_id'] ?? 0,
      checkoutType: json['checkout_type'] ?? '',
      totalAmount: json['total_amount']?.toString() ?? '0',
      paidAmount: json['paid_amount']?.toString(),
      dueAmount: json['due_amount']?.toString(),
      paymentStatus: json['payment_status'] ?? 'Pending',
      orderStatus: json['order_status'] ?? 'Pending',
      deliveryBoyId: json['delivery_boy_id'],
      orderDate: json['order_date'] ?? '',
      deliveredDate: json['delivered_date'],
      orderItems: (json['order_items'] as List?)
          ?.map((item) => OrderItem.fromJson(item))
          .toList() ??
          [],
      address: Address.fromJson(json['address'] ?? {}),
    );
  }

  OrderStatus get status {
    switch (orderStatus.toLowerCase()) {
      case 'pending':
        return OrderStatus.pending;
      case 'onprocess':
      case 'on process':
        return OrderStatus.onProcess;
      case 'delivered':
        return OrderStatus.delivered;
      default:
        return OrderStatus.pending;
    }
  }

  String get formattedDate {
    try {
      final date = DateTime.parse(orderDate);
      final months = [
        'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
      ];
      return '${date.day.toString().padLeft(2, '0')} ${months[date.month - 1]} ${date.year}';
    } catch (e) {
      return orderDate;
    }
  }

  int get totalQuantity => orderItems.fold(0, (sum, item) => sum + item.quantity);

  String get productImage =>
      orderItems.isNotEmpty && orderItems.first.product.productMedia.isNotEmpty
          ? orderItems.first.product.productMedia.first.mediaLink
          : '';

  String get productName =>
      orderItems.isNotEmpty ? orderItems.first.product.productName : 'Unknown Product';

  String get productDescription =>
      orderItems.isNotEmpty ? orderItems.first.product.description : '';
}

class OrderItem {
  final int orderItemId;
  final int orderId;
  final int productId;
  final int quantity;
  final String status;
  final Product product;

  OrderItem({
    required this.orderItemId,
    required this.orderId,
    required this.productId,
    required this.quantity,
    required this.status,
    required this.product,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      orderItemId: json['order_item_id'] ?? 0,
      orderId: json['order_id'] ?? 0,
      productId: json['product_id'] ?? 0,
      quantity: json['quantity'] ?? 0,
      status: json['status'] ?? 'Active',
      product: Product.fromJson(json['product'] ?? {}),
    );
  }
}

class Product {
  final int productId;
  final int adminId;
  final String productName;
  final String description;
  final String category;
  final String productType;
  final String measuringUnit;
  final double measurement;
  final int wholesalePrice;
  final int mrpPrice;
  final int stockQuantity;
  final String status;
  final List<ProductMedia> productMedia;

  Product({
    required this.productId,
    required this.adminId,
    required this.productName,
    required this.description,
    required this.category,
    required this.productType,
    required this.measuringUnit,
    required this.measurement,
    required this.wholesalePrice,
    required this.mrpPrice,
    required this.stockQuantity,
    required this.status,
    required this.productMedia,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      productId: json['product_id'] ?? 0,
      adminId: json['admin_id'] ?? 0,
      productName: json['product_name'] ?? '',
      description: json['description'] ?? '',
      category: json['category'] ?? '',
      productType: json['product_type'] ?? '',
      measuringUnit: json['measuring_unit'] ?? '',
      measurement: (json['measurement'] ?? 0).toDouble(),
      wholesalePrice: json['wholesale_price'] ?? 0,
      mrpPrice: json['mrp_price'] ?? 0,
      stockQuantity: json['stock_quantity'] ?? 0,
      status: json['status'] ?? 'Active',
      productMedia: (json['product_media'] as List?)
          ?.map((media) => ProductMedia.fromJson(media))
          .toList() ??
          [],
    );
  }
}

class ProductMedia {
  final int productMediaId;
  final int productId;
  final String mediaType;
  final String mediaLink;

  ProductMedia({
    required this.productMediaId,
    required this.productId,
    required this.mediaType,
    required this.mediaLink,
  });

  factory ProductMedia.fromJson(Map<String, dynamic> json) {
    return ProductMedia(
      productMediaId: json['product_media_id'] ?? 0,
      productId: json['product_id'] ?? 0,
      mediaType: json['media_type'] ?? 'photo',
      mediaLink: json['media_link'] ?? '',
    );
  }
}

class Address {
  final int saveAddressId;
  final String houseNo;
  final String buildingName;
  final String area;
  final String district;
  final String state;
  final String country;
  final String pinCode;
  final String addressType;

  Address({
    required this.saveAddressId,
    required this.houseNo,
    required this.buildingName,
    required this.area,
    required this.district,
    required this.state,
    required this.country,
    required this.pinCode,
    required this.addressType,
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      saveAddressId: json['save_address_id'] ?? 0,
      houseNo: json['house_no'] ?? '',
      buildingName: json['building_name'] ?? '',
      area: json['area'] ?? '',
      district: json['district'] ?? '',
      state: json['state'] ?? '',
      country: json['country'] ?? '',
      pinCode: json['pin_code'] ?? '',
      addressType: json['address_type'] ?? 'Home',
    );
  }

  String get fullAddress =>
      '$houseNo, $buildingName, $area, $district, $state, $country - $pinCode';
}
