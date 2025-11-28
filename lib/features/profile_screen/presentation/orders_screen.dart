import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rociolaca_app_new/features/profile_screen/presentation/order_details_screen.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  String selectedTab = 'All';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Orders',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Color(0xFF2E3227),
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        titleSpacing: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF2E3227)),
          onPressed: () => Navigator.of(context).pop(),
        ),
        bottom: const PreferredSize(
            preferredSize: Size.fromHeight(1), child: Divider(height: 1)),
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Track Your Orders history',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16.sp,
                color: const Color(0xFF2E3227),
              ),
            ),
            SizedBox(height: 6.h),
            Text(
              'View all your current and past orders, check details, and stay updated on delivery status.',
              style: TextStyle(
                  fontSize: 13.sp, color: const Color(0xFF919EAB)),
            ),
            SizedBox(height: 16.h),

            // Tabs
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: ['All', 'Delivered', 'Pending'].map((tab) {
                bool isActive = selectedTab == tab;
                return Padding(
                  padding: EdgeInsets.only(right: 8.w),
                  child: ChoiceChip(
                    label: Text(tab),
                    selected: isActive,
                    onSelected: (_) {
                      setState(() => selectedTab = tab);
                    },
                    selectedColor: const Color(0xFF43A574),
                    backgroundColor: const Color(0xFFF5F5F5),
                    labelStyle: TextStyle(
                      color: isActive ? Colors.white : Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              }).toList(),
            ),
            SizedBox(height: 16.h),

            // Orders List
            Expanded(
              child: ListView(
                children: [
                  _buildOrderItem('Natural Baby Cream', 'Pending', '\$22.00',
                      '15 July 2025, 10:00 AM', 'assets/images/product2.png'),
                  _buildOrderItem('Glass baby bottle', 'Delivered', '\$26.00',
                      '14 July 2025, 08:30 PM', 'assets/images/product1.png'),
                  _buildOrderItem(
                      'Organic Cotton Onesie',
                      'Delivered',
                      '\$35.50',
                      '12 July 2025, 11:00 AM',
                      'assets/images/product3.png'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderItem(String name, String status, String price, String date,
      String imageAsset) {
    Color statusColor =
        status == 'Delivered' ? Colors.green : Colors.orangeAccent;

    return InkWell(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => OrderDetailsScreen(
              productName: name,
              status: status,
              price: price,
              date: date,
              imageAsset: imageAsset,
            ),
          ),
        );
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 12.h),
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(color: const Color(0xFFE0E0E0)),
        ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 60.w,
                  height: 60.w,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F5F5),
                    borderRadius: BorderRadius.circular(8.r),
                    image: DecorationImage(
                      image: AssetImage(imageAsset),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        Expanded(
                          child: Text(
                            name,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                                fontWeight: FontWeight.w600, fontSize: 15.sp),
                          ),
                        ),
                        _buildStatusBadge(status, statusColor),
                      ]),
                      SizedBox(height: 4.h),
                      Text(price,
                          style: const TextStyle(
                              color: Color(0xFF43A574),
                              fontWeight: FontWeight.w600)),
                    ],
                  ),
                )
              ],
            ),
            SizedBox(height: 8.h),
            const Divider(color: Color(0xFFE0E0E0)),
            SizedBox(height: 8.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Order Date:',
                    style: TextStyle(
                        fontSize: 11.sp, color: const Color(0xFF2E3227))),
                Text(date,
                    style: TextStyle(
                        fontSize: 11.sp, color: const Color(0xFF2E3227))),
              ],
            ),
            SizedBox(height: 2.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Order ID:',
                    style: TextStyle(
                        fontSize: 11.sp, color: const Color(0xFF2E3227))),
                Text('#BOK 782 085',
                    style: TextStyle(
                        fontSize: 11.sp, color: const Color(0xFF2E3227))),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusBadge(String status, Color statusColor) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
      decoration: BoxDecoration(
        color: statusColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: statusColor,
          fontWeight: FontWeight.w500,
          fontSize: 12.sp,
        ),
      ),
    );
  }
}
              

  Widget _buildStatusBadge(String status, Color statusColor) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
      decoration: BoxDecoration(
        color: statusColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: statusColor,
          fontWeight: FontWeight.w500,
          fontSize: 12.sp,
        ),
      ),
    );
  }
