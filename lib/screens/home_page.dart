import 'package:flutter/material.dart';
import 'package:ad/theme/app_theme.dart';
import 'package:ad/models/store_model.dart';
import 'package:ad/screens/store_detail_page.dart';

class HomePage extends StatelessWidget {
  final Function(int)? onTabChange;
  const HomePage({super.key, this.onTabChange});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // === Header ===
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'สวัสดีครับ 👋',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: AppTheme.lightText,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                'วันนี้อยากกินผลไม้อะไร?',
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w800,
                                  color: AppTheme.darkText,
                                ),
                              ),
                            ],
                          ),
                        ),
                        GestureDetector(
                          onTap: () => onTabChange?.call(3),
                          child: CircleAvatar(
                            radius: 24,
                            backgroundColor: AppTheme.mintGreen,
                            child: const Text(
                              '🧑',
                              style: TextStyle(fontSize: 28),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // === Green Points Summary Card ===
            SliverToBoxAdapter(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      AppTheme.darkGreen,
                      AppTheme.primaryGreen,
                      AppTheme.mediumGreen,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.primaryGreen.withValues(alpha: 0.35),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Stack(
                  children: [
                    Positioned(
                      right: -10,
                      top: -10,
                      child: Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withValues(alpha: 0.08),
                        ),
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.eco_rounded,
                                color: Colors.white, size: 20),
                            const SizedBox(width: 8),
                            Text(
                              'FruitPoint ของคุณ',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.white.withValues(alpha: 0.8),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        const Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              '1,250',
                              style: TextStyle(
                                fontSize: 36,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                                letterSpacing: -1,
                              ),
                            ),
                            SizedBox(width: 6),
                            Padding(
                              padding: EdgeInsets.only(bottom: 6),
                              child: Text(
                                'GP',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white70,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            '🍃 สะสมแต้มเพิ่มเพื่อรับส่วนลดพิเศษ',
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // === Quick Actions ===
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildQuickAction(context, Icons.storefront_rounded, 'ร้านใกล้ฉัน',
                        AppTheme.primaryGreen, () {
                      onTabChange?.call(1);
                    }),
                    _buildQuickAction(context, Icons.local_offer_rounded, 'โปรโมชัน',
                        AppTheme.emerald, () {
                      _showPromotionDialog(context);
                    }),
                    _buildQuickAction(context, Icons.history_rounded, 'ประวัติ',
                        AppTheme.oliveGreen, () {
                      _showHistoryDialog(context);
                    }),
                    _buildQuickAction(context, Icons.card_giftcard_rounded, 'แลกรางวัล',
                        AppTheme.limeAccent, () {
                      _showRedeemDialog(context);
                    }),
                  ],
                ),
              ),
            ),

            // === Seasonal Fruits Section ===
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(20, 20, 20, 12),
                child: Text(
                  '🌿 ผลไม้ตามฤดูกาล',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.darkText,
                  ),
                ),
              ),
            ),

            SliverToBoxAdapter(
              child: SizedBox(
                height: 130,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  physics: const BouncingScrollPhysics(),
                  children: [
                    _buildSeasonalCard(context, '🥭', 'มะม่วง', 'ฤดูร้อน', AppTheme.softGreen),
                    _buildSeasonalCard(
                        context, '🍈', 'ทุเรียน', 'พฤษภา-สิงหา', AppTheme.softGreen),
                    _buildSeasonalCard(context, '🍓', 'สตรอว์เบอร์รี่', 'ธันวา-กุมภา',
                        AppTheme.softGreen),
                    _buildSeasonalCard(context, '🍍', 'สับปะรด', 'ตลอดปี', AppTheme.softGreen),
                  ],
                ),
              ),
            ),

            // === Recommended Stores ===
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(20, 20, 20, 12),
                child: Text(
                  '⭐ ร้านแนะนำ',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.darkText,
                  ),
                ),
              ),
            ),

            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final store = sampleStores[index];
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => StoreDetailPage(store: store),
                          ),
                        );
                      },
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color:
                                  AppTheme.primaryGreen.withValues(alpha: 0.05),
                              blurRadius: 10,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 52,
                              height: 52,
                              decoration: BoxDecoration(
                                color: AppTheme.softGreen,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Center(
                                child: Text(
                                  store.imageEmoji ?? '🍏',
                                  style: const TextStyle(fontSize: 28),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    store.name,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                      color: AppTheme.darkText,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      const Icon(Icons.star_rounded,
                                          size: 14, color: AppTheme.gold),
                                      const SizedBox(width: 3),
                                      Text(
                                        '${store.rating} · ${store.category} · ${store.distanceKm} km',
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: AppTheme.lightText,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            const Icon(
                              Icons.chevron_right_rounded,
                              color: AppTheme.lightText,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                  childCount: 3,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _buildQuickAction(
      BuildContext context, IconData icon, String label, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: color, size: 26),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: AppTheme.mediumText,
            ),
          ),
        ],
      ),
    );
  }

  static Widget _buildSeasonalCard(
      BuildContext context, String emoji, String name, String season, Color bgColor) {
    return GestureDetector(
      onTap: () {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: Row(
              children: [
                Text(emoji, style: const TextStyle(fontSize: 28)),
                const SizedBox(width: 8),
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            content: Text(
              'ช่วงฤดูกาลจำหน่ายหลัก: $season\n\n'
              'ผลไม้ชนิดนี้กำลังได้รับความนิยมเป็นพิเศษ สนใจสั่งซื้อสามารถค้นหาและตรวจสอบร้านที่มีจำหน่ายได้ทันที!',
              style: const TextStyle(fontSize: 14, height: 1.5),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('ตกลง'),
              ),
            ],
          ),
        );
      },
      child: Container(
        width: 110,
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.mintGreen, width: 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(emoji, style: const TextStyle(fontSize: 24)),
              ),
            ),
            const Spacer(),
            Text(
              name,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppTheme.darkText,
              ),
            ),
            Text(
              season,
              style: const TextStyle(
                fontSize: 10,
                color: AppTheme.lightText,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showPromotionDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.local_offer_rounded, color: AppTheme.emerald),
            SizedBox(width: 8),
            Text('โปรโมชันพิเศษ 🏷️', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        content: const Text(
          '🔥 โค้ดส่วนลดแนะนำ:\n'
          '• FRUIT10: ลดทันที 10% เมื่อซื้อขั้นต่ำ 300.-\n'
          '• ECOGREEN: ฟรีค่าส่งเมื่อใช้ 50 GP\n\n'
          'ใช้โค้ดเหล่านี้ได้ที่หน้าชำระเงินของร้านค้าที่คุณเลือกซื้อครับ',
          style: TextStyle(fontSize: 14, height: 1.5),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('ปิด'),
          ),
        ],
      ),
    );
  }

  void _showHistoryDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.history_rounded, color: AppTheme.oliveGreen),
            SizedBox(width: 8),
            Text('ประวัติการสะสม 🍃', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        content: const Text(
          'รายการสะสมแต้มล่าสุดของคุณ:\n'
          '• +50 GP - สวนผลไม้คุณยาย (07 ก.ค.)\n'
          '• +30 GP - Tropical Paradise (05 ก.ค.)\n'
          '• -50 GP - แลกส่วนลดเครื่องดื่ม (01 ก.ค.)',
          style: TextStyle(fontSize: 14, height: 1.5),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('ปิด'),
          ),
        ],
      ),
    );
  }

  void _showRedeemDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.card_giftcard_rounded, color: AppTheme.limeAccent),
            SizedBox(width: 8),
            Text('แลกของรางวัล 🎁', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        content: const Text(
          'ใช้ FruitPoint แลกรับรางวัลสุดคุ้ม:\n'
          '• 100 GP -> ส่วนลด 20.-\n'
          '• 200 GP -> กระเป๋าผ้าลดโลกร้อน 🛍️\n'
          '• 500 GP -> ผลไม้ฟรี 1 กิโลกรัม 🍎\n\n'
          '(คุณมี 1,250 GP เพียงพอสำหรับทุกรายการ!)',
          style: TextStyle(fontSize: 14, height: 1.5),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('ปิด'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('แลกรับรางวัลสำเร็จ! รหัสคูปองจะส่งไปที่อีเมลของคุณ'),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            child: const Text('แลกเลย'),
          ),
        ],
      ),
    );
  }
}
