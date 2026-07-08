import 'package:flutter/material.dart';
import 'package:ad/theme/app_theme.dart';
import 'package:ad/models/store_model.dart';
import 'package:ad/widgets/search_bar_widget.dart';
import 'package:ad/widgets/category_chips.dart';
import 'package:ad/widgets/featured_store_card.dart';
import 'package:ad/widgets/store_list_item.dart';
import 'package:ad/screens/store_detail_page.dart';

class PartnerStorePage extends StatefulWidget {
  const PartnerStorePage({super.key});

  @override
  State<PartnerStorePage> createState() => _PartnerStorePageState();
}

class _PartnerStorePageState extends State<PartnerStorePage>
    with SingleTickerProviderStateMixin {
  int _selectedTabIndex = 0; // 0 = รายชื่อร้าน, 1 = แผนที่
  String _selectedCategory = 'ทั้งหมด';
  String _sortBy = 'ใกล้สุด';
  late AnimationController _animController;
  late Animation<double> _fadeAnimation;

  final List<String> _categories = [
    'ทั้งหมด',
    '🍎 ผลไม้สด',
    '🍇 นำเข้า',
    '🥭 ฤดูกาล',
    '🍊 แปรรูป',
    '🍓 เบอร์รี่',
  ];

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animController,
      curve: Curves.easeOut,
    );
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              // === Header ===
              SliverToBoxAdapter(child: _buildHeader()),

              // === Search Bar ===
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(16, 0, 16, 12),
                  child: SearchBarWidget(),
                ),
              ),

              // === Category Chips ===
              SliverToBoxAdapter(
                child: CategoryChips(
                  categories: _categories,
                  selectedCategory: _selectedCategory,
                  onSelected: (cat) =>
                      setState(() => _selectedCategory = cat),
                ),
              ),

              // === Tab Bar (รายชื่อร้าน / แผนที่) ===
              SliverToBoxAdapter(child: _buildTabBar()),

              // === Featured Store Card ===
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                  child: _buildFeaturedSection(),
                ),
              ),

              // === Store List Header ===
              SliverToBoxAdapter(child: _buildStoreListHeader()),

              // === Store List ===
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final store = sampleStores[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: StoreListItem(
                          store: store,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    StoreDetailPage(store: store),
                              ),
                            );
                          },
                        ),
                      );
                    },
                    childCount: sampleStores.length,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
      child: Row(
        children: [
          // Logo
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppTheme.primaryGreen, AppTheme.lightGreen],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primaryGreen.withValues(alpha: 0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: const Center(
              child: Text(
                '🍀',
                style: TextStyle(fontSize: 22),
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Title
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'FruitPoint',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.darkGreen,
                    letterSpacing: -0.5,
                  ),
                ),
                Text(
                  'ผลไม้คุณภาพสูง สดใหม่ทุกวัน',
                  style: TextStyle(
                    fontSize: 11,
                    color: AppTheme.lightText,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          // Notification Bell
          Stack(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: AppTheme.softGreen,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.notifications_outlined,
                  color: AppTheme.primaryGreen,
                  size: 22,
                ),
              ),
              Positioned(
                top: 6,
                right: 6,
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: AppTheme.coral,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 1.5),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
      child: Row(
        children: [
          _buildTab('รายชื่อร้าน', 0),
          const SizedBox(width: 24),
          _buildTab('แผนที่', 1),
        ],
      ),
    );
  }

  Widget _buildTab(String title, int index) {
    final isSelected = _selectedTabIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedTabIndex = index),
      child: Column(
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 15,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
              color: isSelected ? AppTheme.darkGreen : AppTheme.lightText,
            ),
          ),
          const SizedBox(height: 6),
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            width: isSelected ? 60 : 0,
            height: 3,
            decoration: BoxDecoration(
              color: AppTheme.primaryGreen,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturedSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Label
        Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppTheme.softGreen,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.emoji_events_rounded,
                size: 16,
                color: AppTheme.primaryGreen.withValues(alpha: 0.8),
              ),
              const SizedBox(width: 6),
              const Text(
                'ร้านที่คุณสนับสนุนมากที่สุด',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.primaryGreen,
                ),
              ),
            ],
          ),
        ),
        // Featured Card
        FeaturedStoreCard(
          store: sampleStores[0],
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => StoreDetailPage(store: sampleStores[0]),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildStoreListHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Row(
        children: [
          Icon(
            Icons.groups_rounded,
            size: 20,
            color: AppTheme.primaryGreen.withValues(alpha: 0.8),
          ),
          const SizedBox(width: 8),
          const Expanded(
            child: Text(
              'ร้านผลไม้ร่วมโครงการ FruitPoint',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: AppTheme.darkText,
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              _showSortSheet();
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: AppTheme.softGreen,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppTheme.mintGreen,
                  width: 1,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'เรียงตาม: $_sortBy',
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: AppTheme.primaryGreen,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(
                    Icons.keyboard_arrow_down_rounded,
                    size: 16,
                    color: AppTheme.primaryGreen,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showSortSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'เรียงตาม',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.darkText,
                ),
              ),
              const SizedBox(height: 16),
              ...['ใกล้สุด', 'คะแนนสูงสุด', 'รีวิวเยอะสุด', 'Green Points'].map(
                (option) => ListTile(
                  onTap: () {
                    setState(() => _sortBy = option);
                    Navigator.pop(context);
                  },
                  leading: Icon(
                    _sortBy == option
                        ? Icons.radio_button_checked
                        : Icons.radio_button_off,
                    color: _sortBy == option
                        ? AppTheme.primaryGreen
                        : AppTheme.lightText,
                  ),
                  title: Text(
                    option,
                    style: TextStyle(
                      fontWeight: _sortBy == option
                          ? FontWeight.w600
                          : FontWeight.w400,
                      color: _sortBy == option
                          ? AppTheme.primaryGreen
                          : AppTheme.darkText,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }
}
