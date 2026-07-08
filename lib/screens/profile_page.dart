import 'package:flutter/material.dart';
import 'package:ad/theme/app_theme.dart';
import 'package:ad/models/store_model.dart';
import 'package:ad/screens/store_detail_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final int _points = 1250;
  String _address = '123/45 ถนนพหลโยธิน แขวงจตุจักร เขตจตุจักร กรุงเทพฯ 10900';
  bool _notificationsEnabled = true;
  bool _privateModeEnabled = false;

  // Mock list of orders
  final List<Map<String, dynamic>> _mockOrders = [
    {
      'id': 'ORD-98472',
      'store': 'สวนผลไม้คุณยาย',
      'date': '07 ก.ค. 2026',
      'items': 'มะม่วงน้ำดอกไม้ 2 กก.',
      'total': 240.0,
      'status': 'จัดส่งสำเร็จ 🟢',
    },
    {
      'id': 'ORD-98211',
      'store': 'Tropical Paradise',
      'date': '05 ก.ค. 2026',
      'items': 'องุ่นเขียว 1 กก.',
      'total': 180.0,
      'status': 'จัดส่งสำเร็จ 🟢',
    },
    {
      'id': 'ORD-97812',
      'store': 'King Durian Premium',
      'date': '28 มิ.ย. 2026',
      'items': 'ทุเรียนหมอนทอง 1 ลูก',
      'total': 450.0,
      'status': 'จัดส่งสำเร็จ 🟢',
    },
  ];

  // Mock list of user coupons
  final List<Map<String, dynamic>> _mockCoupons = [
    {
      'code': 'DISC50',
      'title': 'ส่วนลด 50 บาท',
      'desc': 'เมื่อซื้อผลไม้ขั้นต่ำ 300 บาท',
      'validUntil': '31 ธ.ค. 2026',
      'isUsed': false,
    },
    {
      'code': 'FREESHIP',
      'title': 'ส่งฟรีทั่วกรุงเทพฯ',
      'desc': 'ไม่มีขั้นต่ำการสั่งซื้อ',
      'validUntil': '31 ส.ค. 2026',
      'isUsed': false,
    },
    {
      'code': 'WELCOME10',
      'title': 'ลด 10% สำหรับสมาชิกใหม่',
      'desc': 'ลดสูงสุด 50 บาท',
      'validUntil': '31 ก.ค. 2026',
      'isUsed': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    // Get favorite stores count from sample data
    final favoriteStores = sampleStores.where((s) => s.isFavorite).toList();

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // === Profile Header ===
            SliverToBoxAdapter(
              child: Container(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
                child: Column(
                  children: [
                    // Avatar
                    GestureDetector(
                      onTap: _showAvatarEditSheet,
                      child: Stack(
                        children: [
                          Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [AppTheme.primaryGreen, AppTheme.lightGreen],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(24),
                              boxShadow: [
                                BoxShadow(
                                  color: AppTheme.primaryGreen.withValues(alpha: 0.3),
                                  blurRadius: 16,
                                  offset: const Offset(0, 6),
                                ),
                              ],
                            ),
                            child: const Center(
                              child: Text('🧑', style: TextStyle(fontSize: 42)),
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black12,
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                              child: const Icon(
                                Icons.camera_alt_rounded,
                                size: 14,
                                color: AppTheme.primaryGreen,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'คุณณัฐพล',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.darkText,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 5),
                      decoration: BoxDecoration(
                        color: AppTheme.softGreen,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.eco_rounded,
                              size: 14, color: AppTheme.primaryGreen),
                          SizedBox(width: 6),
                          Text(
                            'สมาชิก FruitPoint Gold',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.primaryGreen,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // === Stats Card ===
            SliverToBoxAdapter(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.primaryGreen.withValues(alpha: 0.06),
                      blurRadius: 16,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    _buildProfileStat('$_points', 'Green Points', _showPointsSummary),
                    _vertDivider(),
                    _buildProfileStat('${favoriteStores.length}', 'ร้านโปรด', () => _showFavoritesDialog(favoriteStores)),
                    _vertDivider(),
                    _buildProfileStat('${_mockOrders.length}', 'รายการสั่ง', _showOrdersHistory),
                  ],
                ),
              ),
            ),

            // === Menu Items ===
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 8),
                child: Column(
                  children: [
                    _buildMenuItem(
                      Icons.history_rounded,
                      'ประวัติการสั่งซื้อ',
                      AppTheme.primaryGreen,
                      _showOrdersHistory,
                    ),
                    _buildMenuItem(
                      Icons.favorite_rounded,
                      'ร้านโปรด',
                      AppTheme.coral,
                      () => _showFavoritesDialog(favoriteStores),
                    ),
                    _buildMenuItem(
                      Icons.card_giftcard_rounded,
                      'คูปองของฉัน',
                      AppTheme.emerald,
                      _showCouponsDialog,
                    ),
                    _buildMenuItem(
                      Icons.location_on_rounded,
                      'ที่อยู่จัดส่ง',
                      AppTheme.limeAccent,
                      _showAddressDialog,
                    ),
                    _buildMenuItem(
                      Icons.settings_rounded,
                      'ตั้งค่า',
                      AppTheme.lightText,
                      _showSettingsDialog,
                    ),
                    _buildMenuItem(
                      Icons.help_outline_rounded,
                      'ช่วยเหลือ',
                      AppTheme.lightText,
                      _showHelpDialog,
                    ),
                  ],
                ),
              ),
            ),

            // === Logout ===
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
                child: GestureDetector(
                  onTap: _showLogoutDialog,
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: AppTheme.coral.withValues(alpha: 0.3),
                        width: 1,
                      ),
                    ),
                    child: const Center(
                      child: Text(
                        'ออกจากระบบ',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.coral,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileStat(String value, String label, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: AppTheme.primaryGreen,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(
                fontSize: 11,
                color: AppTheme.lightText,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _vertDivider() {
    return Container(
      width: 1,
      height: 36,
      color: AppTheme.divider,
    );
  }

  Widget _buildMenuItem(IconData icon, String label, Color iconColor, VoidCallback onTap) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: iconColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: iconColor, size: 20),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    label,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppTheme.darkText,
                    ),
                  ),
                ),
                const Icon(
                  Icons.chevron_right_rounded,
                  color: AppTheme.lightText,
                  size: 22,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showAvatarEditSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 12),
              const Text(
                'เปลี่ยนรูปโปรไฟล์',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppTheme.darkText),
              ),
              const SizedBox(height: 8),
              ListTile(
                leading: const Icon(Icons.camera_alt_rounded, color: AppTheme.primaryGreen),
                title: const Text('ถ่ายรูปด้วยกล้อง'),
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('กำลังเปิดกล้องถ่ายรูป...'), behavior: SnackBarBehavior.floating),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library_rounded, color: AppTheme.emerald),
                title: const Text('เลือกจากแกลเลอรี'),
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('กำลังเปิดแกลเลอรีรูปภาพ...'), behavior: SnackBarBehavior.floating),
                  );
                },
              ),
              const SizedBox(height: 12),
            ],
          ),
        );
      },
    );
  }

  void _showPointsSummary() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.eco_rounded, color: AppTheme.primaryGreen),
            SizedBox(width: 8),
            Text('FruitPoint GP 🍃', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('ยอดคงเหลือปัจจุบัน: $_points GP'),
            const SizedBox(height: 12),
            const Text(
              'แต้มมีอายุถึงวันที่ 31 ธ.ค. 2026\n'
              'สะสมจากการสแกนคิวอาร์โค้ดหลังจากซื้อผลไม้จากร้านค้าที่เข้าร่วมรายการ (10 บาท = 1 GP)',
              style: TextStyle(fontSize: 12, color: AppTheme.lightText, height: 1.4),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('ตกลง'),
          ),
        ],
      ),
    );
  }

  void _showFavoritesDialog(List<FruitStore> favorites) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.favorite_rounded, color: AppTheme.coral),
            SizedBox(width: 8),
            Text('ร้านโปรดของคุณ', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        content: favorites.isEmpty
            ? const Text('ไม่มีร้านผลไม้ที่คุณกดชื่นชอบไว้')
            : SizedBox(
                width: double.maxFinite,
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: favorites.length,
                  itemBuilder: (context, index) {
                    final store = favorites[index];
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Text(
                        store.imageEmoji ?? '🍏',
                        style: const TextStyle(fontSize: 24),
                      ),
                      title: Text(
                        store.name,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text('${store.rating} ⭐ · ${store.distanceKm} km'),
                      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => StoreDetailPage(store: store),
                          ),
                        );
                      },
                    );
                  },
                ),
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

  void _showOrdersHistory() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.history_rounded, color: AppTheme.primaryGreen),
            SizedBox(width: 8),
            Text('ประวัติการสั่งซื้อ', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: _mockOrders.length,
            itemBuilder: (context, index) {
              final order = _mockOrders[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppTheme.softGreen.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(order['store'], style: const TextStyle(fontWeight: FontWeight.bold)),
                        Text(order['status'], style: const TextStyle(fontSize: 12)),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(order['items'], style: const TextStyle(fontSize: 13)),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(order['date'], style: const TextStyle(fontSize: 11, color: AppTheme.lightText)),
                        Text('฿${order['total']}', style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.primaryGreen)),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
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

  void _showCouponsDialog() {
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setStateDialog) {
          return AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: const Row(
              children: [
                Icon(Icons.card_giftcard_rounded, color: AppTheme.emerald),
                SizedBox(width: 8),
                Text('คูปองส่วนลดของฉัน', style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            content: SizedBox(
              width: double.maxFinite,
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: _mockCoupons.length,
                itemBuilder: (context, index) {
                  final coupon = _mockCoupons[index];
                  final isUsed = coupon['isUsed'] as bool;
                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: isUsed ? Colors.grey[300]! : AppTheme.mintGreen,
                        width: 1,
                      ),
                      borderRadius: BorderRadius.circular(12),
                      color: isUsed ? Colors.grey[50] : Colors.white,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                coupon['title'],
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: isUsed ? Colors.grey : AppTheme.darkText,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                coupon['desc'],
                                style: TextStyle(fontSize: 11, color: isUsed ? Colors.grey[400] : AppTheme.lightText),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'หมดอายุ: ${coupon['validUntil']}',
                                style: TextStyle(fontSize: 10, color: isUsed ? Colors.grey[400] : Colors.grey),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        GestureDetector(
                          onTap: isUsed
                              ? null
                              : () {
                                  setState(() {
                                    _mockCoupons[index]['isUsed'] = true;
                                  });
                                  setStateDialog(() {
                                    _mockCoupons[index]['isUsed'] = true;
                                  });
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('คัดลอกรหัสคูปอง "${coupon['code']}" สำเร็จ!'),
                                      behavior: SnackBarBehavior.floating,
                                    ),
                                  );
                                },
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: isUsed ? Colors.grey[300] : AppTheme.primaryGreen,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              isUsed ? 'ใช้แล้ว' : 'คัดลอกโค้ด',
                              style: const TextStyle(fontSize: 11, color: Colors.white, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('ปิด'),
              ),
            ],
          );
        },
      ),
    );
  }

  void _showAddressDialog() {
    final controller = TextEditingController(text: _address);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.location_on_rounded, color: AppTheme.limeAccent),
            SizedBox(width: 8),
            Text('ที่อยู่จัดส่ง', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: controller,
              maxLines: 3,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'ป้อนที่อยู่จัดส่งของคุณ...',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('ยกเลิก'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _address = controller.text;
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('บันทึกที่อยู่จัดส่งสำเร็จ!'), behavior: SnackBarBehavior.floating),
              );
            },
            child: const Text('บันทึก'),
          ),
        ],
      ),
    );
  }

  void _showSettingsDialog() {
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setStateDialog) {
          return AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: const Row(
              children: [
                Icon(Icons.settings_rounded, color: AppTheme.lightText),
                SizedBox(width: 8),
                Text('ตั้งค่าแอปพลิเคชัน', style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SwitchListTile(
                  title: const Text('เปิดการแจ้งเตือน', style: TextStyle(fontSize: 14)),
                  activeTrackColor: AppTheme.primaryGreen,
                  value: _notificationsEnabled,
                  onChanged: (val) {
                    setState(() {
                      _notificationsEnabled = val;
                    });
                    setStateDialog(() {
                      _notificationsEnabled = val;
                    });
                  },
                ),
                SwitchListTile(
                  title: const Text('โหมดส่วนตัว (ไม่เผยแพร่โปรไฟล์)', style: TextStyle(fontSize: 14)),
                  activeTrackColor: AppTheme.primaryGreen,
                  value: _privateModeEnabled,
                  onChanged: (val) {
                    setState(() {
                      _privateModeEnabled = val;
                    });
                    setStateDialog(() {
                      _privateModeEnabled = val;
                    });
                  },
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('ปิด'),
              ),
            ],
          );
        },
      ),
    );
  }

  void _showHelpDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.help_outline_rounded, color: AppTheme.lightText),
            SizedBox(width: 8),
            Text('ช่วยเหลือและศูนย์ติดต่อ', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('พบปัญหาการใช้งานหรือต้องการความช่วยเหลือ?'),
            SizedBox(height: 16),
            Row(
              children: [
                Icon(Icons.phone_in_talk_rounded, color: AppTheme.primaryGreen, size: 20),
                SizedBox(width: 8),
                Text('Call Center: 02-123-4567', style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.email_rounded, color: AppTheme.primaryGreen, size: 20),
                SizedBox(width: 8),
                Text('Email: support@fruitpoint.com', style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ],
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

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('ออกจากระบบ', style: TextStyle(fontWeight: FontWeight.bold)),
        content: const Text('คุณต้องการออกจากระบบจากแอปพลิเคชันใช่หรือไม่?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('ยกเลิก'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('ออกจากระบบสำเร็จ!'), behavior: SnackBarBehavior.floating),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.coral,
              foregroundColor: Colors.white,
            ),
            child: const Text('ตกลง'),
          ),
        ],
      ),
    );
  }
}
