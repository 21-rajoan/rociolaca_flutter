import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OrderDetailsScreen extends StatelessWidget {
  final String productName;
  final String status;
  final String price;
  final String date;
  final String imageAsset;

  const OrderDetailsScreen({
    super.key,
    required this.productName,
    required this.status,
    required this.price,
    required this.date,
    required this.imageAsset,
  });

  @override
  Widget build(BuildContext context) {
    Color statusColor =
        status == 'Delivered' ? Colors.green : Colors.orangeAccent;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Orders Details',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Color(0xFF2E3227),
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF2E3227)),
          onPressed: () => Navigator.pop(context),
        ),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, color: Color(0xFFEBEBEB)),
        ),
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Order Info Section
              Container(
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFFE0E0E0)),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Order Info',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF2E3227),
                      ),
                    ),
                    SizedBox(height: 8.h),
                    const Divider(color: Color(0xFFE0E0E0)),
                    SizedBox(height: 8.h),
                    _buildInfoRow('Order ID:', 'Classic Cuts Barber Shop'),
                    _buildInfoRow('Order Date:', 'Jerome Bell'),
                    _buildInfoRow(
                        'Delivery Address:', '123 main rode, Mirpor, Dhaka'),
                    _buildInfoRow('Phone number:', '+8801324567890'),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 3.h),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Delivery Status:',
                              style: TextStyle(
                                  fontSize: 13.sp,
                                  color: const Color(0xFF2E3227))),
                          const Spacer(),
                          Align(
                            alignment: Alignment.centerRight,
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 8.w, vertical: 4.h),
                              decoration: BoxDecoration(
                                color: statusColor.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(6.r),
                              ),
                              child: Text(
                                status,
                                style: TextStyle(
                                  color: statusColor,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),

              SizedBox(height: 16.h),

              // 🛒 Product Item Section
              Container(
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFFE0E0E0)),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Product Items',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF2E3227),
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Row(
                      children: [
                        Container(
                          width: 70.w,
                          height: 70.w,
                          decoration: BoxDecoration(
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
                              Text(productName,
                                  style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 15.sp)),
                              SizedBox(height: 4.h),
                              Text(
                                'Stay connected and active with this stylish Smart Watch. Track fitness, monitor heart rate and sleep.',
                                style: TextStyle(
                                    fontSize: 12.sp, color: Colors.grey),
                              ),
                              SizedBox(height: 6.h),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text('Qty: 1',
                                      style: TextStyle(
                                          color: Color(0xFF43A574),
                                          fontWeight: FontWeight.w600)),
                                  Text(price,
                                      style: const TextStyle(
                                          color: Color(0xFF43A574),
                                          fontWeight: FontWeight.w600)),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: 16.h),

              // 💳 Payment Summary Section
              Container(
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFFE0E0E0)),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Payment Summary',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF2E3227),
                      ),
                    ),
                    SizedBox(height: 8.h),
                    const Divider(color: Color(0xFFE0E0E0)),
                    SizedBox(height: 8.h),
                    _buildSummaryRow('Subtotal', '\$24.00'),
                    _buildSummaryRow('VAT', '\$09.60'),
                    _buildSummaryRow('Shipping', '\$00.00'),
                    const Divider(),
                    _buildSummaryRow('Total payment amount', '\$33.60',
                        isBold: true),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 12.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: isBold ? FontWeight.w600 : FontWeight.normal,
              )),
          Text(value,
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: isBold ? FontWeight.w600 : FontWeight.normal,
              )),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 12.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style:
                  TextStyle(fontSize: 13.sp, color: const Color(0xFF2E3227))),
          SizedBox(width: 16.w),
          Expanded(
            child: Text(value,
                textAlign: TextAlign.right,
                style: TextStyle(fontSize: 13.sp, color: Colors.black87)),
          ),
        ],
      ),
    );
  }
}
