import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(const KCollectApp());

class KCollectApp extends StatelessWidget {
  const KCollectApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'K-Collect',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFFAFAFC),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7C3AED),
          surface: const Color(0xFFFAFAFC),
        ),
      ),
      // Centered mobile viewport wrapper so it looks like a phone even on Chrome
builder: (context, child) {
     return Container(
       color: const Color(0xFFF1F5F9),
       alignment: Alignment.center,
       child: ConstrainedBox(
         constraints: const BoxConstraints(maxWidth: 412, maxHeight: 880),
         child: child!,
       ),
     );
      },
      home: const AuthScreen(),
    );
  }
}

// =========================================================
// DATA MODEL & STATE
// =========================================================
class Product {
  final String id;
  String title;
  String category;
  String group;
  int price;
  String condition;
  String status;
  bool isFeatured;
  String ownerId;
  String sellerName;
  String sellerHandle;
  String sellerX;
  String sellerFb;
  String sellerRating;
  String badgeText;
  String artCode;
  String artSub;
  List<Color> colors;
  IconData icon;
  List<String> inclusions;
  String description;

  Product({
    required this.id,
    required this.title,
    required this.category,
    required this.group,
    required this.price,
    required this.condition,
    required this.status,
    this.isFeatured = false,
    required this.ownerId,
    required this.sellerName,
    required this.sellerHandle,
    required this.sellerX,
    required this.sellerFb,
    required this.sellerRating,
    required this.badgeText,
    required this.artCode,
    required this.artSub,
    required this.colors,
    required this.icon,
    required this.inclusions,
    required this.description,
  });
}

class AppState extends ChangeNotifier {
  static final AppState instance = AppState._internal();
  AppState._internal();

  String userName = 'Mina Cruz';
  String userHandle = '@minacollects_ph';
  String userBio =
      'OT5 NewJeans & Seventeen Carat 💎 Selling extra album pulls & official lightsticks. QC / Manila meetup or Lalamove!';
  String userLocation = 'Quezon City, Metro Manila';
  String userX = '@minacollects_ph';
  String userFb = 'fb.com/mina.kpoptrades';

  final Set<String> wishlistIds = {'1', '3', '5'};

  final List<Product> products = [
    Product(
      id: '1',
      title: 'NewJeans "Get Up" Bunny Beach Bag Ver. + Hanni Holo POB',
      category: 'Photocards',
      group: 'NewJeans',
      price: 850,
      condition: 'Mint • Sleeved & Toploaded',
      status: 'Available',
      isFeatured: true,
      ownerId: 'u_seller1',
      sellerName: 'Hanabi Collects',
      sellerHandle: '@hanabi_collects',
      sellerX: '@hanabi_collects',
      sellerFb: 'm.me/hanabicollectsph',
      sellerRating: '5.0 (42)',
      badgeText: 'Rare Holo PC',
      artCode: 'NJ • GET UP',
      artSub: 'OFFICIAL PC',
      colors: const [Color(0xFF38BDF8), Color(0xFF3B82F6), Color(0xFF6366F1)],
      icon: Icons.cruelty_free_rounded,
      inclusions: ['Official Weverse POB PC', 'Holographic Sleeve', 'Hard Toploader + Freebies'],
      description: '100% official Weverse Shop POB photocard of Hanni. Kept in PVC-free sleeve.',
    ),
    Product(
      id: '2',
      title: 'SEVENTEEN Official Lightstick Ver. 3 (Carat Bong)',
      category: 'Merchandise',
      group: 'SEVENTEEN',
      price: 2450,
      condition: 'Used Once (Concert)',
      status: 'Available',
      isFeatured: true,
      ownerId: 'u_current',
      sellerName: 'Mina Cruz',
      sellerHandle: '@minacollects_ph',
      sellerX: '@minacollects_ph',
      sellerFb: 'fb.com/mina.kpoptrades',
      sellerRating: '4.9 (28)',
      badgeText: 'Official Merch',
      artCode: 'SVT • VER.3',
      artSub: 'CARAT BONG',
      colors: const [Color(0xFFF472B6), Color(0xFFC084FC), Color(0xFF38BDF8)],
      icon: Icons.auto_awesome,
      inclusions: ['Carat Bong Ver. 3', 'Original Outbox', 'Strap & Dust Bag'],
      description: 'Used once during Follow Tour. Bluetooth app pairing tested and working smoothly.',
    ),
    Product(
      id: '3',
      title: 'aespa "Armageddon" CDP / Zine Ver. Sealed Album',
      category: 'Albums',
      group: 'aespa',
      price: 980,
      condition: 'Brand New • Sealed',
      status: 'Available',
      isFeatured: true,
      ownerId: 'u_seller2',
      sellerName: 'Kwangya Vault',
      sellerHandle: '@kwangyavault_mnl',
      sellerX: '@kwangyavault_mnl',
      sellerFb: 'fb.com/kwangyavault',
      sellerRating: '4.8 (19)',
      badgeText: 'First Press',
      artCode: 'AESPA • ZINE',
      artSub: 'SEALED ALBUM',
      colors: const [Color(0xFF18181B), Color(0xFF581C87), Color(0xFF6B21A8)],
      icon: Icons.public_rounded,
      inclusions: ['Sealed Photobook', 'CD-R', 'Random Photocard', 'Folded Poster'],
      description: 'Factory sealed first-press copy straight from Korea with intact Komca sticker.',
    ),
    Product(
      id: '4',
      title: 'Stray Kids "ATE" Chk Chk Ver. + Felix & Hyunjin Unit PC',
      category: 'Albums',
      group: 'Stray Kids',
      price: 720,
      condition: 'Unsealed • Complete',
      status: 'Reserved',
      ownerId: 'u_current',
      sellerName: 'Mina Cruz',
      sellerHandle: '@minacollects_ph',
      sellerX: '@minacollects_ph',
      sellerFb: 'fb.com/mina.kpoptrades',
      sellerRating: '4.9 (28)',
      badgeText: 'With Unit PC',
      artCode: 'SKZ • ATE',
      artSub: 'CHK CHK VER',
      colors: const [Color(0xFF991B1B), Color(0xFF18181B), Color(0xFF78350F)],
      icon: Icons.bolt_rounded,
      inclusions: ['Photobook & CD', 'Unit Photocard', 'Mini Photobook', 'Sticker Pack'],
      description: 'Unsealed only to check pulls. Includes Felix & Hyunjin unit photocard.',
    ),
    Product(
      id: '5',
      title: 'IVE Wonyoung "I’VE MINE" Lucky Draw Soundwave PC',
      category: 'Photocards',
      group: 'IVE',
      price: 1150,
      condition: 'Mint • Never Displayed',
      status: 'Available',
      isFeatured: true,
      ownerId: 'u_seller3',
      sellerName: 'DIVE Archive',
      sellerHandle: '@dive_archive',
      sellerX: '@dive_archive',
      sellerFb: 'm.me/divearchiveph',
      sellerRating: '5.0 (64)',
      badgeText: 'Lucky Draw',
      artCode: 'IVE • MINE',
      artSub: 'SOUNDWAVE PC',
      colors: const [Color(0xFFEC4899), Color(0xFFD946EF), Color(0xFFA855F7)],
      icon: Icons.workspace_premium_rounded,
      inclusions: ['Soundwave Lucky Draw PVC Card', 'Magnetic Card Holder'],
      description: 'Authentic Soundwave offline lucky draw PVC photocard.',
    ),
    Product(
      id: '6',
      title: 'TWICE Candybong Infinity Official Lightstick',
      category: 'Merchandise',
      group: 'TWICE',
      price: 2300,
      condition: 'Sealed • On-hand',
      status: 'Sold',
      ownerId: 'u_seller1',
      sellerName: 'Hanabi Collects',
      sellerHandle: '@hanabi_collects',
      sellerX: '@hanabi_collects',
      sellerFb: 'm.me/hanabicollectsph',
      sellerRating: '5.0 (42)',
      badgeText: 'Sold Out',
      artCode: 'TWICE • ∞',
      artSub: 'CANDYBONG',
      colors: const [Color(0xFFF97316), Color(0xFFEC4899), Color(0xFFF43F5E)],
      icon: Icons.favorite_rounded,
      inclusions: ['Candybong Infinity', 'Outbox', 'Strap & Warranty Card'],
      description: 'On-hand JYP Shop official Candybong Infinity. Already sold to a verified buyer.',
    ),
  ];

  bool isWishlisted(String id) => wishlistIds.contains(id);

  void toggleWishlist(String id) {
    wishlistIds.contains(id) ? wishlistIds.remove(id) : wishlistIds.add(id);
    notifyListeners();
  }

  void addProduct(Product p) {
    products.insert(0, p);
    notifyListeners();
  }

  void updateProduct(Product updated) {
    final i = products.indexWhere((p) => p.id == updated.id);
    if (i != -1) {
      products[i] = updated;
      notifyListeners();
    }
  }

  void updateStatus(String id, String status) {
    final i = products.indexWhere((p) => p.id == id);
    if (i != -1) {
      products[i].status = status;
      notifyListeners();
    }
  }

  void deleteProduct(String id) {
    products.removeWhere((p) => p.id == id);
    wishlistIds.remove(id);
    notifyListeners();
  }

  void updateProfile(String name, String bio, String x, String fb) {
    userName = name;
    userBio = bio;
    userX = x;
    userFb = fb;
    notifyListeners();
  }
}

String formatPrice(int price) {
  final s = price.toString();
  if (s.length <= 3) return '₱$s';
  return '₱${s.substring(0, s.length - 3)},${s.substring(s.length - 3)}';
}

// =========================================================
// SHARED VISUAL WIDGETS (EXACT MOCKUP STYLE)
// =========================================================
class BrandLogoBox extends StatelessWidget {
  final double size;
  final double radius;
  const BrandLogoBox({super.key, this.size = 44, this.radius = 14});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFEC4899), Color(0xFF8B5CF6), Color(0xFF06B6D4)],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF8B5CF6).withValues(alpha: 0.25),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Icon(Icons.auto_awesome, color: Colors.white, size: size * 0.54),
    );
  }
}

class StatusBadge extends StatelessWidget {
  final String status;
  const StatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final bg = status == 'Available'
        ? const Color(0xFF10B981)
        : status == 'Reserved'
            ? const Color(0xFFF59E0B)
            : const Color(0xFF475569);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(20)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (status != 'Sold') ...[
            const CircleAvatar(radius: 2.5, backgroundColor: Colors.white),
            const SizedBox(width: 4),
          ],
          Text(status,
              style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class ProductArtwork extends StatelessWidget {
  final Product product;
  final double height;
  final bool isLarge;
  const ProductArtwork({super.key, required this.product, this.height = 135, this.isLarge = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
            begin: Alignment.topLeft, end: Alignment.bottomRight, colors: product.colors),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -18,
            bottom: -18,
            child: Container(
              width: isLarge ? 95 : 64,
              height: isLarge ? 95 : 64,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white.withValues(alpha: 0.18), width: 10),
              ),
            ),
          ),
          Center(
            child: Container(
              width: isLarge ? 132 : 84,
              height: isLarge ? 148 : 98,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white.withValues(alpha: 0.42)),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (!isLarge) ...[
                    Text(product.artCode,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            color: Colors.white, fontSize: 7.5, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 6),
                    Icon(product.icon, color: Colors.white, size: 28),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.28),
                          borderRadius: BorderRadius.circular(8)),
                      child: Text(product.artSub,
                          maxLines: 1,
                          style: const TextStyle(
                              color: Colors.white, fontSize: 6.5, fontWeight: FontWeight.w700)),
                    ),
                  ] else ...[
                    Text(product.artCode,
                        style: const TextStyle(
                            color: Colors.white, fontSize: 10, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 2),
                    Text(product.artSub,
                        style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.85),
                            fontSize: 8,
                            fontWeight: FontWeight.w600)),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ProductGridCard extends StatelessWidget {
  final Product product;
  final double? width;
  final bool showTagOnArt;
  const ProductGridCard({super.key, required this.product, this.width, this.showTagOnArt = true});

  @override
  Widget build(BuildContext context) {
    final state = AppState.instance;
    final isWished = state.isWishlisted(product.id);

    return GestureDetector(
      onTap: () => Navigator.push(
          context, MaterialPageRoute(builder: (_) => ProductDetailsScreen(productId: product.id))),
      child: Container(
        width: width,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFE2E8F0)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ProductArtwork(product: product, height: 132),
                Positioned(top: 8, left: 8, child: StatusBadge(status: product.status)),
                Positioned(
                  top: 8,
                  right: 8,
                  child: GestureDetector(
                    onTap: () => state.toggleWishlist(product.id),
                    child: Container(
                      width: 28,
                      height: 28,
                      decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                      child: Icon(isWished ? Icons.favorite : Icons.favorite_border,
                          size: 15,
                          color: isWished ? const Color(0xFFEC4899) : const Color(0xFF475569)),
                    ),
                  ),
                ),
                if (showTagOnArt)
                  Positioned(
                    bottom: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                          color: const Color(0xFF0F172A).withValues(alpha: 0.72),
                          borderRadius: BorderRadius.circular(8)),
                      child: Text(product.badgeText,
                          style: const TextStyle(
                              color: Colors.white, fontSize: 9, fontWeight: FontWeight.w700)),
                    ),
                  ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.group.toUpperCase(),
                      style: const TextStyle(
                          color: Color(0xFF7C3AED),
                          fontSize: 9.5,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.4)),
                  const SizedBox(height: 3),
                  Text(product.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          color: Color(0xFF0F172A),
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          height: 1.25)),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(formatPrice(product.price),
                          style: const TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF0F172A))),
                      Text(product.category,
                          style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 9.5)),
                    ],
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

// =========================================================
// FRAME 00: AUTH LOGIN / REGISTER
// =========================================================
class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});
  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool isLogin = false; // Default Create Account just like screenshot 1
  final _nameCtrl = TextEditingController(text: 'Mina Cruz');
  final _emailCtrl = TextEditingController(text: 'mina.collector@kcollect.ph');
  final _passCtrl = TextEditingController(text: 'password1234');

  void _enterApp() {
    if (!isLogin && _nameCtrl.text.trim().isNotEmpty) {
      AppState.instance.userName = _nameCtrl.text.trim();
    }
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MainNavigation()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              const BrandLogoBox(size: 56, radius: 18),
              const SizedBox(height: 18),
              const Text('K-COLLECT',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, letterSpacing: 0.3)),
              const SizedBox(height: 4),
              const Text('Your K-pop Collection, One Marketplace.',
                  style: TextStyle(
                      fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF7C3AED))),
              const SizedBox(height: 10),
              const Text(
                'Discover official albums, rare photocards, and lightsticks in one organized community marketplace.',
                style: TextStyle(fontSize: 12.5, color: Color(0xFF64748B), height: 1.4),
              ),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                    color: const Color(0xFFF1F5F9), borderRadius: BorderRadius.circular(14)),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => isLogin = true),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: isLogin ? Colors.white : Colors.transparent,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: isLogin
                                ? [
                                    BoxShadow(
                                        color: Colors.black.withValues(alpha: 0.05), blurRadius: 4)
                                  ]
                                : null,
                          ),
                          alignment: Alignment.center,
                          child: Text('Log In',
                              style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 13,
                                  color: isLogin
                                      ? const Color(0xFF0F172A)
                                      : const Color(0xFF64748B))),
                        ),
                      ),
                    ),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => isLogin = false),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: !isLogin ? Colors.white : Colors.transparent,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: !isLogin
                                ? [
                                    BoxShadow(
                                        color: Colors.black.withValues(alpha: 0.05), blurRadius: 4)
                                  ]
                                : null,
                          ),
                          alignment: Alignment.center,
                          child: Text('Create Account',
                              style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 13,
                                  color: !isLogin
                                      ? const Color(0xFF0F172A)
                                      : const Color(0xFF64748B))),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              if (!isLogin) ...[
                const Text('Collector Display Name',
                    style: TextStyle(
                        fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF334155))),
                const SizedBox(height: 6),
                TextField(
                  controller: _nameCtrl,
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
                  ),
                ),
                const SizedBox(height: 14),
              ],
              const Text('Email Address',
                  style: TextStyle(
                      fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF334155))),
              const SizedBox(height: 6),
              TextField(
                controller: _emailCtrl,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
                ),
              ),
              const SizedBox(height: 14),
              const Text('Password',
                  style: TextStyle(
                      fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF334155))),
              const SizedBox(height: 6),
              TextField(
                controller: _passCtrl,
                obscureText: true,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
                ),
              ),
              const SizedBox(height: 22),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _enterApp,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF7C3AED),
                    foregroundColor: Colors.white,
                    elevation: 2,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  child: Text(isLogin ? 'Sign In to Marketplace' : 'Register as Collector',
                      style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                ),
              ),
              const Spacer(),
              Center(
                child: TextButton(
                  onPressed: _enterApp,
                  child: const Text('Continue as Demo Collector →',
                      style: TextStyle(
                          color: Color(0xFF7C3AED), fontWeight: FontWeight.w700, fontSize: 13)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =========================================================
// CUSTOM BOTTOM NAVIGATION BAR (WITH CENTER GRADIENT + BUTTON)
// =========================================================
class KCollectBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  const KCollectBottomNav({super.key, required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final wishCount = AppState.instance.wishlistIds.length;
    return Container(
      height: 74,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFE2E8F0))),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navItem(0, Icons.home_rounded, Icons.home_outlined, 'Home'),
          _navItem(1, Icons.search_rounded, Icons.search_rounded, 'Search'),
          // Center Sell Gradient Button
          GestureDetector(
            onTap: () => onTap(2),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Transform.translate(
                  offset: const Offset(0, -10),
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFFEC4899), Color(0xFF8B5CF6), Color(0xFF06B6D4)],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF8B5CF6).withValues(alpha: 0.35),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Icon(Icons.add_rounded, color: Colors.white, size: 28),
                  ),
                ),
                Transform.translate(
                  offset: const Offset(0, -6),
                  child: Text('Sell',
                      style: TextStyle(
                          fontSize: 10,
                          fontWeight: currentIndex == 2 ? FontWeight.w800 : FontWeight.w600,
                          color: currentIndex == 2
                              ? const Color(0xFF7C3AED)
                              : const Color(0xFF64748B))),
                ),
              ],
            ),
          ),
          _navItem(3, Icons.favorite_rounded, Icons.favorite_border_rounded, 'Wishlist',
              badge: wishCount),
          _navItem(4, Icons.person_rounded, Icons.person_outline_rounded, 'Profile'),
        ],
      ),
    );
  }

  Widget _navItem(int idx, IconData activeIcon, IconData inactiveIcon, String label, {int badge = 0}) {
    final selected = currentIndex == idx;
    return GestureDetector(
      onTap: () => onTap(idx),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 58,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(selected ? activeIcon : inactiveIcon,
                    size: 23,
                    color: selected ? const Color(0xFF7C3AED) : const Color(0xFF94A3B8)),
                if (badge > 0)
                  Positioned(
                    right: -6,
                    top: -4,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 4.5, vertical: 1),
                      decoration: const BoxDecoration(
                          color: Color(0xFFEC4899), shape: BoxShape.circle),
                      child: Text('$badge',
                          style: const TextStyle(
                              color: Colors.white, fontSize: 9, fontWeight: FontWeight.w800)),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            Text(label,
                style: TextStyle(
                    fontSize: 10,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    color: selected ? const Color(0xFF7C3AED) : const Color(0xFF94A3B8))),
          ],
        ),
      ),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});
  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final state = AppState.instance;
    final pages = [
      HomeScreen(onJumpTab: (i) => setState(() => _index = i)),
      const SearchScreen(),
      const SellScreen(),
      WishlistScreen(onBrowseTap: () => setState(() => _index = 1)),
      ProfileScreen(onJumpTab: (i) => setState(() => _index = i)),
    ];

    return AnimatedBuilder(
      animation: state,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: const Color(0xFFFAFAFC),
          body: SafeArea(child: pages[_index]),
          bottomNavigationBar: KCollectBottomNav(
            currentIndex: _index,
            onTap: (i) => setState(() => _index = i),
          ),
        );
      },
    );
  }
}

// =========================================================
// FRAME 01: HOME MODULE
// =========================================================
class HomeScreen extends StatefulWidget {
  final ValueChanged<int> onJumpTab;
  const HomeScreen({super.key, required this.onJumpTab});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedCat = 'All';
  final cats = ['All', 'Albums', 'Photocards', 'Merchandise'];

  @override
  Widget build(BuildContext context) {
    final state = AppState.instance;
    final featured = state.products.where((p) => p.isFeatured).toList();
    final filtered = selectedCat == 'All'
        ? state.products
        : state.products.where((p) => p.category == selectedCat).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Row(
                  children: [
                    BrandLogoBox(size: 36, radius: 11),
                    SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('K-COLLECT',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900)),
                        Text('K-pop Marketplace',
                            style: TextStyle(fontSize: 10.5, color: Color(0xFF64748B))),
                      ],
                    ),
                  ],
                ),
                Row(
                  children: [
                    _circleIconBtn(Icons.search_rounded, () => widget.onJumpTab(1)),
                    const SizedBox(width: 8),
                    Stack(
                      children: [
                        _circleIconBtn(Icons.notifications_none_rounded, () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('No new notifications.')),
                          );
                        }),
                        const Positioned(
                          right: 8,
                          top: 8,
                          child: CircleAvatar(radius: 3.5, backgroundColor: Color(0xFFEC4899)),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Hero Gradient Banner
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFFEC4899), Color(0xFF8B5CF6), Color(0xFF06B6D4)],
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    right: -12,
                    bottom: -14,
                    child: Icon(Icons.album_rounded,
                        size: 88, color: Colors.white.withValues(alpha: 0.16)),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.22),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text('CENTRALIZED COLLECTOR HUB',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 9,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.5)),
                      ),
                      const SizedBox(height: 10),
                      const Text('Your K-pop Collection,\nOne Marketplace.',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 19,
                              fontWeight: FontWeight.w800,
                              height: 1.2)),
                      const SizedBox(height: 6),
                      const Text(
                          'Compare prices & check real-time availability on Albums, Photocards & Lightsticks.',
                          style: TextStyle(color: Colors.white, fontSize: 11.5, height: 1.35)),
                      const SizedBox(height: 14),
                      ElevatedButton(
                        onPressed: () => widget.onJumpTab(1),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: const Color(0xFF0F172A),
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                        ),
                        child: const Text('Explore Listings →',
                            style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w800)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          // Featured & Popular
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Row(
                  children: [
                    Icon(Icons.local_fire_department_rounded,
                        color: Color(0xFFEC4899), size: 18),
                    SizedBox(width: 6),
                    Text('Featured & Popular',
                        style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w800)),
                  ],
                ),
                GestureDetector(
                  onTap: () => widget.onJumpTab(1),
                  child: const Text('See all',
                      style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF7C3AED))),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 238,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: featured.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (_, i) => ProductGridCard(product: featured[i], width: 175),
            ),
          ),
          // Latest Listings
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 18, 16, 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Latest Listings',
                    style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w800)),
                Text('${filtered.length} items',
                    style: const TextStyle(fontSize: 11.5, color: Color(0xFF64748B))),
              ],
            ),
          ),
          SizedBox(
            height: 36,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: cats.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (_, i) {
                final c = cats[i];
                final active = selectedCat == c;
                return GestureDetector(
                  onTap: () => setState(() => selectedCat = c),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: active ? const Color(0xFF7C3AED) : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                          color: active ? const Color(0xFF7C3AED) : const Color(0xFFE2E8F0)),
                    ),
                    child: Text(c,
                        style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: active ? Colors.white : const Color(0xFF334155))),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: filtered.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.72,
              ),
              itemBuilder: (_, i) => ProductGridCard(product: filtered[i]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _circleIconBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: Icon(icon, size: 19, color: const Color(0xFF334155)),
      ),
    );
  }
}

// =========================================================
// FRAME 02: BROWSE & SEARCH MODULE
// =========================================================
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String query = '';
  String selectedCat = 'All';
  String selectedGroup = 'SEVENTEEN'; // Matches screenshot 3 initial highlight
  bool availableOnly = false;
  String sortBy = 'latest';

  final cats = ['All', 'Albums', 'Photocards', 'Merchandise'];
  final groups = ['All', 'NewJeans', 'SEVENTEEN', 'aespa', 'Stray Kids', 'IVE', 'TWICE'];

  @override
  Widget build(BuildContext context) {
    final state = AppState.instance;
    var results = state.products.where((p) {
      final q = query.toLowerCase().trim();
      final matchQ = q.isEmpty ||
          p.title.toLowerCase().contains(q) ||
          p.group.toLowerCase().contains(q) ||
          p.category.toLowerCase().contains(q);
      final matchC = selectedCat == 'All' || p.category == selectedCat;
      final matchG = selectedGroup == 'All' || p.group == selectedGroup;
      final matchA = !availableOnly || p.status == 'Available';
      return matchQ && matchC && matchG && matchA;
    }).toList();

    if (sortBy == 'price_asc') results.sort((a, b) => a.price.compareTo(b.price));
    if (sortBy == 'price_desc') results.sort((a, b) => b.price.compareTo(a.price));

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Browse & Search',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
          const SizedBox(height: 2),
          const Text('Find specific albums, photocards & official merch',
              style: TextStyle(fontSize: 12, color: Color(0xFF64748B))),
          const SizedBox(height: 14),
          TextField(
            onChanged: (v) => setState(() => query = v),
            decoration: InputDecoration(
              hintText: 'Search group, member, album, lightstick...',
              hintStyle: const TextStyle(fontSize: 12.5, color: Color(0xFF94A3B8)),
              prefixIcon: const Icon(Icons.search_rounded, color: Color(0xFF94A3B8)),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
              enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
            ),
          ),
          const SizedBox(height: 14),
          const Text('CATEGORY',
              style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF94A3B8),
                  letterSpacing: 0.5)),
          const SizedBox(height: 8),
          SizedBox(
            height: 34,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: cats.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (_, i) {
                final c = cats[i];
                final active = selectedCat == c;
                return GestureDetector(
                  onTap: () => setState(() => selectedCat = c),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: active ? const Color(0xFF7C3AED) : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                          color: active ? const Color(0xFF7C3AED) : const Color(0xFFE2E8F0)),
                    ),
                    child: Text(c,
                        style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: active ? Colors.white : const Color(0xFF334155))),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 14),
          const Text('ARTIST / GROUP',
              style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF94A3B8),
                  letterSpacing: 0.5)),
          const SizedBox(height: 8),
          SizedBox(
            height: 34,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: groups.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (_, i) {
                final g = groups[i];
                final active = selectedGroup == g;
                return GestureDetector(
                  onTap: () => setState(() => selectedGroup = g),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: active ? const Color(0xFFEC4899) : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                          color: active ? const Color(0xFFEC4899) : const Color(0xFFE2E8F0)),
                    ),
                    child: Text(g,
                        style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: active ? Colors.white : const Color(0xFF334155))),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    SizedBox(
                      width: 24,
                      height: 24,
                      child: Checkbox(
                        value: availableOnly,
                        activeColor: const Color(0xFF7C3AED),
                        onChanged: (v) => setState(() => availableOnly = v ?? false),
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text('Available Only',
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F5F9),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: sortBy,
                      style: const TextStyle(
                          fontSize: 11.5, fontWeight: FontWeight.w700, color: Color(0xFF0F172A)),
                      items: const [
                        DropdownMenuItem(value: 'latest', child: Text('Sort: Latest')),
                        DropdownMenuItem(value: 'price_asc', child: Text('Price: Low → High')),
                        DropdownMenuItem(value: 'price_desc', child: Text('Price: High → Low')),
                      ],
                      onChanged: (v) => setState(() => sortBy = v ?? 'latest'),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('${results.length} listing${results.length == 1 ? '' : 's'} found',
                  style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w800)),
              GestureDetector(
                onTap: () => setState(() {
                  query = '';
                  selectedCat = 'All';
                  selectedGroup = 'All';
                  availableOnly = false;
                }),
                child: const Text('Reset filters',
                    style: TextStyle(
                        fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF7C3AED))),
              ),
            ],
          ),
          const SizedBox(height: 10),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: results.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.75,
            ),
            itemBuilder: (_, i) => ProductGridCard(product: results[i], showTagOnArt: false),
          ),
        ],
      ),
    );
  }
}

// =========================================================
// FRAME 03: PRODUCT DETAILS MODULE
// =========================================================
class ProductDetailsScreen extends StatelessWidget {
  final String productId;
  const ProductDetailsScreen({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    final state = AppState.instance;
    return AnimatedBuilder(
      animation: state,
      builder: (context, _) {
        final product = state.products.firstWhere((p) => p.id == productId);
        final isWished = state.isWishlisted(product.id);
        return Scaffold(
          backgroundColor: const Color(0xFFFAFAFC),
          appBar: AppBar(
            backgroundColor: Colors.white,
            surfaceTintColor: Colors.white,
            leading: Padding(
              padding: const EdgeInsets.all(8.0),
              child: CircleAvatar(
                backgroundColor: const Color(0xFFF1F5F9),
                child: IconButton(
                  icon: const Icon(Icons.arrow_back_rounded, size: 18, color: Color(0xFF0F172A)),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
            centerTitle: true,
            title: const Text('Product Details',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800)),
            actions: [
              CircleAvatar(
                backgroundColor: const Color(0xFFF1F5F9),
                child: IconButton(
                  icon: const Icon(Icons.share_outlined, size: 18, color: Color(0xFF0F172A)),
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: '${product.title} - ${formatPrice(product.price)}'));
                    ScaffoldMessenger.of(context)
                        .showSnackBar(const SnackBar(content: Text('Listing link copied!')));
                  },
                ),
              ),
              const SizedBox(width: 8),
              CircleAvatar(
                backgroundColor: const Color(0xFFF1F5F9),
                child: IconButton(
                  icon: Icon(isWished ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                      size: 18,
                      color: isWished ? const Color(0xFFEC4899) : const Color(0xFF0F172A)),
                  onPressed: () => state.toggleWishlist(product.id),
                ),
              ),
              const SizedBox(width: 12),
            ],
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 24),
            child: Column(
              children: [
                Stack(
                  children: [
                    ProductArtwork(product: product, height: 230, isLarge: true),
                    Positioned(
                      bottom: 12,
                      left: 16,
                      child: Row(
                        children: [
                          StatusBadge(status: product.status),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                            decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.55),
                                borderRadius: BorderRadius.circular(20)),
                            child: Text(product.category,
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      // Main Info Card
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: const Color(0xFFE2E8F0)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                      color: const Color(0xFFF3E8FF),
                                      borderRadius: BorderRadius.circular(8)),
                                  child: Text(product.group.toUpperCase(),
                                      style: const TextStyle(
                                          color: Color(0xFF7C3AED),
                                          fontSize: 10.5,
                                          fontWeight: FontWeight.w800)),
                                ),
                                Text(product.condition,
                                    style: const TextStyle(
                                        fontSize: 11.5,
                                        color: Color(0xFF64748B),
                                        fontWeight: FontWeight.w600)),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Text(product.title,
                                style: const TextStyle(
                                    fontSize: 17.5, fontWeight: FontWeight.w800, height: 1.25)),
                            const SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(formatPrice(product.price),
                                    style: const TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.w900,
                                        color: Color(0xFF7C3AED))),
                                const Text('Coord. directly with seller',
                                    style: TextStyle(fontSize: 11, color: Color(0xFF94A3B8))),
                              ],
                            ),
                            const Divider(height: 24, color: Color(0xFFF1F5F9)),
                            const Text('Description',
                                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800)),
                            const SizedBox(height: 6),
                            Text(product.description,
                                style: const TextStyle(
                                    fontSize: 12.5, color: Color(0xFF475569), height: 1.4)),
                            const Divider(height: 24, color: Color(0xFFF1F5F9)),
                            const Text("What's Included",
                                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800)),
                            const SizedBox(height: 8),
                            ...product.inclusions.map((e) => Padding(
                                  padding: const EdgeInsets.only(bottom: 6),
                                  child: Row(
                                    children: [
                                      const Icon(Icons.check_circle_rounded,
                                          size: 16, color: Color(0xFF10B981)),
                                      const SizedBox(width: 8),
                                      Text(e,
                                          style: const TextStyle(
                                              fontSize: 12.5, color: Color(0xFF334155))),
                                    ],
                                  ),
                                )),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      // Seller Coordination Card
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: const Color(0xFFE2E8F0)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  backgroundColor: const Color(0xFF7C3AED),
                                  child: Text(product.sellerName[0],
                                      style: const TextStyle(
                                          color: Colors.white, fontWeight: FontWeight.w800)),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(product.sellerName,
                                          style: const TextStyle(
                                              fontWeight: FontWeight.w800, fontSize: 13.5)),
                                      Text('${product.sellerHandle} • ★ ${product.sellerRating}',
                                          style: const TextStyle(
                                              fontSize: 11.5, color: Color(0xFF64748B))),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(
                                  child: OutlinedButton.icon(
                                    onPressed: () {
                                      Clipboard.setData(ClipboardData(text: product.sellerX));
                                      ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(content: Text('Copied X: ${product.sellerX}')));
                                    },
                                    icon: const Icon(Icons.copy_rounded, size: 15),
                                    label: const Text('Copy X Handle',
                                        style: TextStyle(fontSize: 11.5)),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: ElevatedButton.icon(
                                    onPressed: () {
                                      Clipboard.setData(ClipboardData(text: product.sellerFb));
                                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                          content: Text('Copied Messenger: ${product.sellerFb}')));
                                    },
                                    style: ElevatedButton.styleFrom(
                                        backgroundColor: const Color(0xFF7C3AED),
                                        foregroundColor: Colors.white),
                                    icon: const Icon(Icons.message_outlined, size: 15),
                                    label: const Text('Message Seller',
                                        style: TextStyle(fontSize: 11.5)),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// =========================================================
// FRAME 04: SELL & MANAGE LISTINGS MODULE
// =========================================================
class SellScreen extends StatefulWidget {
  const SellScreen({super.key});
  @override
  State<SellScreen> createState() => _SellScreenState();
}

class _SellScreenState extends State<SellScreen> {
  bool showForm = false; // Segmented tab toggle
  Product? editing;
  final _titleCtrl = TextEditingController();
  final _groupCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  String _cat = 'Photocards';
  String _status = 'Available';

  void _openForm([Product? item]) {
    setState(() {
      showForm = true;
      editing = item;
      if (item != null) {
        _titleCtrl.text = item.title;
        _groupCtrl.text = item.group;
        _priceCtrl.text = item.price.toString();
        _descCtrl.text = item.description;
        _cat = item.category;
        _status = item.status;
      } else {
        _titleCtrl.clear();
        _groupCtrl.clear();
        _priceCtrl.clear();
        _descCtrl.clear();
        _cat = 'Photocards';
        _status = 'Available';
      }
    });
  }

  void _save() {
    if (_titleCtrl.text.trim().isEmpty || _groupCtrl.text.trim().isEmpty) return;
    final state = AppState.instance;
    if (editing != null) {
      editing!.title = _titleCtrl.text.trim();
      editing!.group = _groupCtrl.text.trim();
      editing!.price = int.tryParse(_priceCtrl.text.trim()) ?? 500;
      editing!.description = _descCtrl.text.trim();
      editing!.category = _cat;
      editing!.status = _status;
      state.updateProduct(editing!);
    } else {
      final grp = _groupCtrl.text.trim();
      state.addProduct(Product(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: _titleCtrl.text.trim(),
        category: _cat,
        group: grp,
        price: int.tryParse(_priceCtrl.text.trim()) ?? 500,
        condition: 'Mint • On-hand',
        status: _status,
        isFeatured: true,
        ownerId: 'u_current',
        sellerName: state.userName,
        sellerHandle: state.userHandle,
        sellerX: state.userX,
        sellerFb: state.userFb,
        sellerRating: '4.9 (28)',
        badgeText: 'New Listing',
        artCode: grp.toUpperCase(),
        artSub: _cat.toUpperCase(),
        colors: const [Color(0xFF7C3AED), Color(0xFFEC4899), Color(0xFF06B6D4)],
        icon: Icons.album_rounded,
        inclusions: ['Official Item', 'Secure Toploader'],
        description: _descCtrl.text.trim().isEmpty
            ? 'Official K-pop collectible ready for meetup or delivery.'
            : _descCtrl.text.trim(),
      ));
    }
    setState(() {
      showForm = false;
      editing = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = AppState.instance;
    final mine = state.products.where((p) => p.ownerId == 'u_current').toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Sell & Listings',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
          const SizedBox(height: 2),
          const Text('Post items or update availability status',
              style: TextStyle(fontSize: 12, color: Color(0xFF64748B))),
          const SizedBox(height: 14),
          // Segmented Toggle: My Listings (2) | + Post New Item
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
                color: const Color(0xFFE2E8F0).withValues(alpha: 0.7),
                borderRadius: BorderRadius.circular(14)),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() {
                      showForm = false;
                      editing = null;
                    }),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: !showForm ? Colors.white : Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      alignment: Alignment.center,
                      child: Text('My Listings (${mine.length})',
                          style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 12.5,
                              color: !showForm
                                  ? const Color(0xFF0F172A)
                                  : const Color(0xFF64748B))),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () => _openForm(),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: showForm ? Colors.white : Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      alignment: Alignment.center,
                      child: Text('+ Post New Item',
                          style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 12.5,
                              color: showForm
                                  ? const Color(0xFF0F172A)
                                  : const Color(0xFF64748B))),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          if (showForm) ...[
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Column(
                children: [
                  TextField(
                      controller: _titleCtrl,
                      decoration: const InputDecoration(
                          labelText: 'Product Title *', border: OutlineInputBorder())),
                  const SizedBox(height: 12),
                  TextField(
                      controller: _groupCtrl,
                      decoration: const InputDecoration(
                          labelText: 'K-pop Group *', border: OutlineInputBorder())),
                  const SizedBox(height: 12),
                  TextField(
                      controller: _priceCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                          labelText: 'Price (₱ PHP) *', border: OutlineInputBorder())),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: _cat,
                    decoration: const InputDecoration(
                        labelText: 'Category', border: OutlineInputBorder()),
                    items: const [
                      DropdownMenuItem(value: 'Photocards', child: Text('Photocards')),
                      DropdownMenuItem(value: 'Albums', child: Text('Albums')),
                      DropdownMenuItem(value: 'Merchandise', child: Text('Merchandise')),
                    ],
                    onChanged: (v) => setState(() => _cat = v ?? 'Photocards'),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: _status,
                    decoration:
                        const InputDecoration(labelText: 'Status', border: OutlineInputBorder()),
                    items: const [
                      DropdownMenuItem(value: 'Available', child: Text('Available')),
                      DropdownMenuItem(value: 'Reserved', child: Text('Reserved')),
                      DropdownMenuItem(value: 'Sold', child: Text('Sold')),
                    ],
                    onChanged: (v) => setState(() => _status = v ?? 'Available'),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                      controller: _descCtrl,
                      maxLines: 2,
                      decoration: const InputDecoration(
                          labelText: 'Description', border: OutlineInputBorder())),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _save,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF7C3AED),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: Text(editing != null ? 'Save Changes' : 'Publish Listing',
                          style: const TextStyle(fontWeight: FontWeight.w700)),
                    ),
                  ),
                ],
              ),
            ),
          ] else
            ...mine.map((item) => Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(14),
                            child: SizedBox(
                              width: 72,
                              height: 72,
                              child: ProductArtwork(product: item, height: 72),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text('${item.group} • ${item.category}',
                                        style: const TextStyle(
                                            color: Color(0xFF7C3AED),
                                            fontSize: 10.5,
                                            fontWeight: FontWeight.w700)),
                                    StatusBadge(status: item.status),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(item.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w800, fontSize: 13)),
                                const SizedBox(height: 4),
                                Text(formatPrice(item.price),
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w900, fontSize: 14)),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const Divider(height: 20, color: Color(0xFFF1F5F9)),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Text('Status: ',
                                  style: TextStyle(fontSize: 11.5, color: Color(0xFF64748B))),
                              const SizedBox(width: 4),
                              Container(
                                height: 32,
                                padding: const EdgeInsets.symmetric(horizontal: 10),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF1F5F9),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    value: item.status,
                                    style: const TextStyle(
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xFF0F172A)),
                                    items: const [
                                      DropdownMenuItem(
                                          value: 'Available', child: Text('Available')),
                                      DropdownMenuItem(value: 'Reserved', child: Text('Reserved')),
                                      DropdownMenuItem(value: 'Sold', child: Text('Sold')),
                                    ],
                                    onChanged: (v) {
                                      if (v != null) state.updateStatus(item.id, v);
                                    },
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () => _openForm(item),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF3E8FF),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: const Row(
                                    children: [
                                      Icon(Icons.edit_outlined,
                                          size: 14, color: Color(0xFF7C3AED)),
                                      SizedBox(width: 4),
                                      Text('Edit',
                                          style: TextStyle(
                                              fontSize: 11.5,
                                              fontWeight: FontWeight.w700,
                                              color: Color(0xFF7C3AED))),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              GestureDetector(
                                onTap: () => state.deleteProduct(item.id),
                                child: Container(
                                  padding: const EdgeInsets.all(7),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFEE2E2),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: const Icon(Icons.delete_outline_rounded,
                                      size: 16, color: Color(0xFFEF4444)),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                )),
        ],
      ),
    );
  }
}

// =========================================================
// FRAME 05: WISHLIST MODULE
// =========================================================
class WishlistScreen extends StatelessWidget {
  final VoidCallback onBrowseTap;
  const WishlistScreen({super.key, required this.onBrowseTap});

  @override
  Widget build(BuildContext context) {
    final state = AppState.instance;
    final saved = state.products.where((p) => state.isWishlisted(p.id)).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('My Wishlist',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                  SizedBox(height: 2),
                  Text('Track saved photocards, albums & merch',
                      style: TextStyle(fontSize: 12, color: Color(0xFF64748B))),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                decoration: BoxDecoration(
                  color: const Color(0xFFFCE7F3),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text('${saved.length} Saved',
                    style: const TextStyle(
                        color: Color(0xFFEC4899), fontSize: 11.5, fontWeight: FontWeight.w800)),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (saved.isEmpty)
            Center(
              child: Column(
                children: [
                  const SizedBox(height: 48),
                  const Text('Your wishlist is empty.'),
                  const SizedBox(height: 10),
                  ElevatedButton(onPressed: onBrowseTap, child: const Text('Browse Marketplace')),
                ],
              ),
            )
          else
            ...saved.map((item) => GestureDetector(
                  onTap: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => ProductDetailsScreen(productId: item.id))),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: SizedBox(
                            width: 72,
                            height: 76,
                            child: ProductArtwork(product: item, height: 76),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(item.group,
                                      style: const TextStyle(
                                          color: Color(0xFF7C3AED),
                                          fontSize: 11,
                                          fontWeight: FontWeight.w800)),
                                  StatusBadge(status: item.status),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(item.title,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                      fontSize: 12.5, fontWeight: FontWeight.w800, height: 1.25)),
                              const SizedBox(height: 6),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(formatPrice(item.price),
                                      style: const TextStyle(
                                          fontSize: 14, fontWeight: FontWeight.w900)),
                                  GestureDetector(
                                    onTap: () => state.toggleWishlist(item.id),
                                    child: const Row(
                                      children: [
                                        Icon(Icons.heart_broken_rounded,
                                            size: 14, color: Color(0xFFEC4899)),
                                        SizedBox(width: 4),
                                        Text('Remove',
                                            style: TextStyle(
                                                color: Color(0xFFEC4899),
                                                fontSize: 11.5,
                                                fontWeight: FontWeight.w700)),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                )),
        ],
      ),
    );
  }
}

// =========================================================
// FRAME 06: USER PROFILE MODULE
// =========================================================
class ProfileScreen extends StatefulWidget {
  final ValueChanged<int> onJumpTab;
  const ProfileScreen({super.key, required this.onJumpTab});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool editing = false;
  late TextEditingController _nameCtrl;
  late TextEditingController _bioCtrl;
  late TextEditingController _xCtrl;
  late TextEditingController _fbCtrl;

  @override
  void initState() {
    super.initState();
    final s = AppState.instance;
    _nameCtrl = TextEditingController(text: s.userName);
    _bioCtrl = TextEditingController(text: s.userBio);
    _xCtrl = TextEditingController(text: s.userX);
    _fbCtrl = TextEditingController(text: s.userFb);
  }

  @override
  Widget build(BuildContext context) {
    final s = AppState.instance;
    final myListingsCount = s.products.where((p) => p.ownerId == 'u_current').length;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Top Collector Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: const LinearGradient(
                          colors: [Color(0xFFEC4899), Color(0xFF8B5CF6), Color(0xFF06B6D4)],
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(s.userName.isNotEmpty ? s.userName[0].toUpperCase() : 'M',
                          style: const TextStyle(
                              color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900)),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(s.userName,
                                  style:
                                      const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
                              const SizedBox(width: 4),
                              const Icon(Icons.verified_rounded,
                                  size: 16, color: Color(0xFF7C3AED)),
                            ],
                          ),
                          Text(s.userHandle,
                              style: const TextStyle(fontSize: 11.5, color: Color(0xFF64748B))),
                          const SizedBox(height: 2),
                          Row(
                            children: [
                              const Icon(Icons.location_on_rounded,
                                  size: 12, color: Color(0xFFEC4899)),
                              const SizedBox(width: 3),
                              Text(s.userLocation,
                                  style: const TextStyle(fontSize: 10.5, color: Color(0xFF94A3B8))),
                            ],
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () => setState(() => editing = !editing),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF1F5F9),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(editing ? 'Close' : 'Edit',
                            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(s.userBio,
                    style: const TextStyle(
                        fontSize: 12, color: Color(0xFF475569), height: 1.4)),
                const Divider(height: 24, color: Color(0xFFF1F5F9)),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          Text('$myListingsCount',
                              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900)),
                          const Text('Listings',
                              style: TextStyle(fontSize: 11, color: Color(0xFF94A3B8))),
                        ],
                      ),
                    ),
                    Container(width: 1, height: 28, color: const Color(0xFFE2E8F0)),
                    Expanded(
                      child: Column(
                        children: [
                          Text('${s.wishlistIds.length}',
                              style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w900,
                                  color: Color(0xFFEC4899))),
                          const Text('Wishlist',
                              style: TextStyle(fontSize: 11, color: Color(0xFF94A3B8))),
                        ],
                      ),
                    ),
                    Container(width: 1, height: 28, color: const Color(0xFFE2E8F0)),
                    const Expanded(
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.star_rounded, size: 16, color: Color(0xFF10B981)),
                              SizedBox(width: 2),
                              Text('4.9',
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w900,
                                      color: Color(0xFF10B981))),
                            ],
                          ),
                          Text('28 Deals',
                              style: TextStyle(fontSize: 11, color: Color(0xFF94A3B8))),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          if (editing)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Column(
                children: [
                  TextField(
                      controller: _nameCtrl,
                      decoration:
                          const InputDecoration(labelText: 'Name', border: OutlineInputBorder())),
                  const SizedBox(height: 10),
                  TextField(
                      controller: _bioCtrl,
                      decoration:
                          const InputDecoration(labelText: 'Bio', border: OutlineInputBorder())),
                  const SizedBox(height: 10),
                  TextField(
                      controller: _xCtrl,
                      decoration: const InputDecoration(
                          labelText: 'X / Twitter Handle', border: OutlineInputBorder())),
                  const SizedBox(height: 10),
                  TextField(
                      controller: _fbCtrl,
                      decoration: const InputDecoration(
                          labelText: 'Messenger Link', border: OutlineInputBorder())),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        s.updateProfile(_nameCtrl.text, _bioCtrl.text, _xCtrl.text, _fbCtrl.text);
                        setState(() => editing = false);
                      },
                      style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF7C3AED),
                          foregroundColor: Colors.white),
                      child: const Text('Save Changes'),
                    ),
                  ),
                ],
              ),
            )
          else ...[
            // Buyer Contact Handles Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('BUYER CONTACT HANDLES',
                      style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF94A3B8),
                          letterSpacing: 0.5)),
                  const SizedBox(height: 10),
                  _handleRow('𝕏  X / Twitter', s.userX),
                  const SizedBox(height: 8),
                  _handleRow('💬  Messenger', s.userFb),
                ],
              ),
            ),
            const SizedBox(height: 12),
            // Menu List Card
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.storefront_rounded, color: Color(0xFF7C3AED)),
                    title: const Text('Manage My Listings',
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
                    trailing: const Icon(Icons.chevron_right_rounded, color: Color(0xFF94A3B8)),
                    onTap: () => widget.onJumpTab(2),
                  ),
                  const Divider(height: 1, color: Color(0xFFF1F5F9)),
                  ListTile(
                    leading: const Icon(Icons.favorite_rounded, color: Color(0xFFEC4899)),
                    title: const Text('Saved Wishlist',
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
                    trailing: const Icon(Icons.chevron_right_rounded, color: Color(0xFF94A3B8)),
                    onTap: () => widget.onJumpTab(3),
                  ),
                  const Divider(height: 1, color: Color(0xFFF1F5F9)),
                  ListTile(
                    leading: const Icon(Icons.design_services_rounded, color: Color(0xFF06B6D4)),
                    title: const Text('UI Design System & Flutter Specs',
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
                    trailing: const Icon(Icons.chevron_right_rounded, color: Color(0xFF94A3B8)),
                    onTap: () => showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: const Text('K-Collect Design Specs'),
                        content: const Text(
                            '• Framework: Flutter Material 3\n• Palette: Electric Violet (#7C3AED), Neon Pink (#EC4899), Cyan (#06B6D4)\n• Modules: Auth, Home, Browse/Search, Details, Sell CRUD, Wishlist, Profile'),
                        actions: [
                          TextButton(
                              onPressed: () => Navigator.pop(context), child: const Text('Close'))
                        ],
                      ),
                    ),
                  ),
                  const Divider(height: 1, color: Color(0xFFF1F5F9)),
                  ListTile(
                    leading: const Icon(Icons.logout_rounded, color: Color(0xFFEF4444)),
                    title: const Text('Log Out',
                        style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFFEF4444))),
                    trailing: const Icon(Icons.chevron_right_rounded, color: Color(0xFFEF4444)),
                    onTap: () => Navigator.pushReplacement(
                        context, MaterialPageRoute(builder: (_) => const AuthScreen())),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _handleRow(String label, String val) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 12, color: Color(0xFF475569))),
          Text(val, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}