class FruitStore {
  final String id;
  final String name;
  final double rating;
  final int reviewCount;
  final String category;
  final double distanceKm;
  final int greenPoints;
  final List<String> tags;
  final String? imageEmoji;
  final bool isVerified;
  final bool isFavorite;
  final String? description;

  const FruitStore({
    required this.id,
    required this.name,
    required this.rating,
    required this.reviewCount,
    required this.category,
    required this.distanceKm,
    this.greenPoints = 0,
    this.tags = const [],
    this.imageEmoji,
    this.isVerified = false,
    this.isFavorite = false,
    this.description,
  });
}

class FruitProduct {
  final String name;
  final String emoji;
  final double pricePerKg;
  final String origin;
  final bool isOrganic;
  final bool isSeasonal;

  const FruitProduct({
    required this.name,
    required this.emoji,
    required this.pricePerKg,
    required this.origin,
    this.isOrganic = false,
    this.isSeasonal = false,
  });
}

// === Sample Data ===

final List<FruitStore> sampleStores = [
  const FruitStore(
    id: '1',
    name: 'สวนผลไม้คุณยาย',
    rating: 4.9,
    reviewCount: 256,
    category: 'ผลไม้สด',
    distanceKm: 2.3,
    greenPoints: 150,
    tags: ['ออร์แกนิค', 'ผลไม้ฤดูกาล', 'ส่งถึงบ้าน'],
    imageEmoji: '🍎',
    isVerified: true,
    isFavorite: true,
    description: 'ผลไม้สดใหม่จากสวน คัดคุณภาพทุกลูก',
  ),
  const FruitStore(
    id: '2',
    name: 'Tropical Paradise',
    rating: 4.7,
    reviewCount: 189,
    category: 'ผลไม้นำเข้า',
    distanceKm: 5.1,
    greenPoints: 80,
    tags: ['นำเข้า', 'พรีเมียม', 'แพ็คเกจสวย'],
    imageEmoji: '🍇',
    isVerified: true,
    isFavorite: false,
    description: 'ผลไม้นำเข้าคุณภาพสูงจากทั่วโลก',
  ),
  const FruitStore(
    id: '3',
    name: 'Green Farm สดจากไร่',
    rating: 4.5,
    reviewCount: 142,
    category: 'ผลไม้สด',
    distanceKm: 8.7,
    greenPoints: 200,
    tags: ['รักษ์โลก', 'Eco-Friendly', 'ไร้สารพิษ'],
    imageEmoji: '🥭',
    isVerified: true,
    isFavorite: false,
    description: 'ผลไม้ปลอดสารพิษ 100% จากไร่ของเรา',
  ),
  const FruitStore(
    id: '4',
    name: 'ผลไม้อาม่า',
    rating: 4.3,
    reviewCount: 98,
    category: 'ผลไม้แปรรูป',
    distanceKm: 3.2,
    greenPoints: 50,
    tags: ['ผลไม้อบแห้ง', 'แยมผลไม้', 'น้ำผลไม้'],
    imageEmoji: '🍊',
    isVerified: false,
    isFavorite: false,
    description: 'ผลไม้แปรรูปสูตรโบราณ รสชาติดั้งเดิม',
  ),
  const FruitStore(
    id: '5',
    name: 'King Durian Premium',
    rating: 4.8,
    reviewCount: 312,
    category: 'ทุเรียน',
    distanceKm: 12.5,
    greenPoints: 300,
    tags: ['ทุเรียน', 'หมอนทอง', 'ชะนี'],
    imageEmoji: '🍈',
    isVerified: true,
    isFavorite: true,
    description: 'ทุเรียนคัดเกรดพรีเมียม หมอนทองแท้จากจันทบุรี',
  ),
  const FruitStore(
    id: '6',
    name: 'Berry Good Shop',
    rating: 4.6,
    reviewCount: 75,
    category: 'เบอร์รี่',
    distanceKm: 6.8,
    greenPoints: 120,
    tags: ['สตรอว์เบอร์รี่', 'บลูเบอร์รี่', 'ราสเบอร์รี่'],
    imageEmoji: '🍓',
    isVerified: true,
    isFavorite: false,
    description: 'เบอร์รี่สดใหม่จากเชียงใหม่ ส่งตรงถึงมือคุณ',
  ),
];

final List<FruitProduct> sampleProducts = [
  const FruitProduct(
    name: 'มะม่วงน้ำดอกไม้',
    emoji: '🥭',
    pricePerKg: 120,
    origin: 'ฉะเชิงเทรา',
    isOrganic: true,
    isSeasonal: true,
  ),
  const FruitProduct(
    name: 'ทุเรียนหมอนทอง',
    emoji: '🍈',
    pricePerKg: 350,
    origin: 'จันทบุรี',
    isOrganic: false,
    isSeasonal: true,
  ),
  const FruitProduct(
    name: 'สตรอว์เบอร์รี่',
    emoji: '🍓',
    pricePerKg: 280,
    origin: 'เชียงใหม่',
    isOrganic: true,
    isSeasonal: true,
  ),
  const FruitProduct(
    name: 'องุ่นเขียว',
    emoji: '🍇',
    pricePerKg: 180,
    origin: 'นำเข้า',
    isOrganic: false,
    isSeasonal: false,
  ),
];
