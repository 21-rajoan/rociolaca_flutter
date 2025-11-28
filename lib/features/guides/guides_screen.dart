import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:rociolaca_app_new/assets_helper/app_icons.dart';
import 'package:rociolaca_app_new/common_widget/custom_app_bar.dart';
import 'package:rxdart/subjects.dart';
import 'data/all_get/get_rx.dart';
import 'model/get_guides_data_model.dart';
import '../../networks/dio/dio.dart';

class Guide {
  final String image;
  final String title;
  final String subtitle;
  final String details;

  const Guide({
    required this.image,
    required this.title,
    required this.subtitle,
    required this.details,
  });
}

class GuidesScreen extends StatefulWidget {
  const GuidesScreen({super.key});

  @override
  State<GuidesScreen> createState() => _GuidesScreenState();
}

class _GuidesScreenState extends State<GuidesScreen> {
  late final BehaviorSubject<GetGuidesDataModel> _dataFetcher;
  late final GetAllGuidesApiRx _apiRx;

  final GetGuidesDataModel _empty = GetGuidesDataModel(success: false, message: '', data: [], code: 0);

  @override
  void initState() {
    super.initState();
    print('GuidesScreen.initState - entered');

    _dataFetcher = BehaviorSubject<GetGuidesDataModel>.seeded(_empty);
    _apiRx = GetAllGuidesApiRx(empty: _empty, dataFetcher: _dataFetcher);
    print('GuidesScreen.initState - calling _apiRx.getAllGuides()');

    // Log Dio base URL and headers to ensure network client is initialized
    try {
      print('Dio baseUrl: ${DioSingleton.instance.dio.options.baseUrl}');
      print('Dio headers: ${DioSingleton.instance.dio.options.headers}');
    } catch (e) {
      print('Dio not initialized or error reading options: $e');
    }

    _apiRx.getAllGuides().then((res) {
      print('GetAllGuidesApi.then -> res == null? ${res == null}');
      if (res != null) {
        // Provide a clear success log so you can spot it in console
        print('🎉 GUIDES API SUCCESS — message: ${res.message} | success: ${res.success} | code: ${res.code}');
      } else {
        print('⚠️ GUIDES API call returned null result');
      }
    }).catchError((err) {
      print('GetAllGuidesApi error: $err');
    });

    _dataFetcher.stream.listen((event) {
      print('dataFetcher.stream event -> success=${event.success} message=${event.message}');
    }, onError: (e) {
      print('Stream error: $e');
    });
  }

  @override
  void dispose() {
    _dataFetcher.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<Guide> guides = [
      const Guide(
          image: "assets/images/guides1.png",
          title: "Creating a Safe and Healthy Nursery",
          subtitle:
              "Ensure your baby’s room is free from harmful chemicals and hazards.",
          details:
              "Designing a nursery is exciting, but safety comes first. Choose low-VOC paints, avoid furniture with sharp edges, and ensure proper ventilation. Opt for natural fabrics for bedding and curtains to minimize allergens.\n\nKey Takeaways:\n• Avoid toxic materials like lead-based paints.\n• Use organic fabrics for bedding.\n• Keep the nursery well-ventilated to improve air quality.\n\nA safe and healthy nursery helps your baby thrive and ensures peace of mind for parents."),
      const Guide(
          image: "assets/images/guides2.png",
          title:
              "Choosing between organic purees and baby-led weaning methods.",
          subtitle:
              "Important things parents should always know before introducing solids.",
          details:
              "When it’s time to introduce solids, parents often wonder whether to choose purees or baby-led weaning. Each has its benefits. Organic purees allow you to control ingredients, while baby-led weaning promotes independence and motor skills.\n\nKey Takeaways:\n• Always introduce one new food at a time.\n• Watch for allergies and reactions.\n• Encourage exploration and self-feeding when possible.\n\nBoth methods can work beautifully — the key is following your baby’s readiness cues and ensuring balanced nutrition."),
      const Guide(
          image: "assets/images/guides3.png",
          title: "10 Sustainable Baby Products Every Parent Should Know",
          subtitle:
              "Learn how to choose safe, certified, and planet-friendly baby products.",
          details:
              "From organic cotton swaddles to refillable baby wash, these choices reduce waste without sacrificing comfort. Look for certifications like GOTS and OEKO-TEX to ensure materials meet strict safety and sustainability standards.\n\nKey Takeaways:\n• Choose materials with GOTS/OEKO-TEX certifications.\n• Favor reusable or refillable items to cut waste.\n• Pick modular gear that grows with your child.\n\nConsider durable, modular gear that grows with your child, borrow or buy secondhand when possible, and prioritize local brands to minimize shipping emissions. Small swaps make a big difference over time.\n\nReady to build your eco-friendly toolkit? Explore curated registry picks and more planet-positive parenting ideas."),
    ];

    return Scaffold(
      appBar: const CustomAppBar(
        title: Text(
          "Guides",
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        backgroundColor: Colors.white,
      ),
      backgroundColor: Colors.grey[100],
      body: Padding(
        padding: EdgeInsets.all(12.w),
        child: StreamBuilder<GetGuidesDataModel>(
          stream: _dataFetcher.stream,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            }

            if (!snapshot.hasData) {
              // still waiting for api
              return ListView.builder(
                itemCount: guides.length,
                itemBuilder: (context, index) => _GuideCard(guide: guides[index]),
              );
            }

            final data = snapshot.data!;
            // Log the success message when data arrives
            if (data.message != null && data.message!.isNotEmpty) {
              // ignore: avoid_print
              print('API response message: ${data.message}');
            }

            // For now we still show the static guides list; you can adapt to use `data.data`.
            return ListView.builder(
              itemCount: guides.length,
              itemBuilder: (context, index) => _GuideCard(guide: guides[index]),
            );
          },
        ),
      ),
    );
  }
}

class _GuideCard extends StatelessWidget {
  final Guide guide;
  const _GuideCard({required this.guide});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(12.r)),
            child: Image.asset(
              guide.image,
              height: 160.h,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  guide.title,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  guide.subtitle,
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: Colors.grey[600],
                  ),
                ),
                SizedBox(height: 8.h),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => GuideDetailsScreen(
                          guide: guide,
                        ),
                      ),
                    );
                  },
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    "Read more",
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.teal,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class GuideDetailsScreen extends StatelessWidget {
  final Guide guide;

  const GuideDetailsScreen({
    super.key,
    required this.guide,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.black),
        backgroundColor: Colors.white,
        leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Color(0xFF2E3227)),
            onPressed: () => Navigator.pop(context)),
        title: const Text(
          "Guide Details",
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        elevation: 0,
        centerTitle: false,
        actions: [
          IconButton(
            icon: SvgPicture.asset(
              AppIcons.shareIcon,
              colorFilter: const ColorFilter.mode(
                  Color(0xFF2E3227), BlendMode.srcIn),
              width: 22.w,
            ),
            onPressed: () {
              // TODO: implement share action
            },
          ),
        ],
      ),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              guide.image,
              width: double.infinity,
              height: 200.h,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    guide.details,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.grey[700],
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
