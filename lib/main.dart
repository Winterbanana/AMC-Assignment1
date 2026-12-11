import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Burgerland Bar',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFFFF1D6),
        fontFamily: 'sans-serif',
      ),
      home: const BurgerMenu(),
    );
  }
}

class BurgerMenu extends StatefulWidget {
  const BurgerMenu({super.key});

  @override
  State<BurgerMenu> createState() => _BurgerMenuState();
}

class _BurgerMenuItem {
  const _BurgerMenuItem(this.name, this.price, this.description);

  final String name;
  final String price;
  final String description;
}

class _BurgerMenuState extends State<BurgerMenu> {
  static const brown = Color(0xFF57391F);
  static const red = Color(0xFF9C3F2D);
  static const cream = Color(0xFFFFF1D6);

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final TextEditingController _chatController = TextEditingController();
  final List<String> _messages = [];
  bool showChat = false;

  static const menuItems = [
    _BurgerMenuItem(
      'HAWAIIAN BURGER',
      '₱79.00',
      'Grilled beef patty, pineapple, lettuce, tomato and house sauce.',
    ),
    _BurgerMenuItem(
      'DOUBLE BURGER',
      '₱89.00',
      'Two beef patties, cheddar cheese and signature burger sauce.',
    ),
    _BurgerMenuItem(
      'CHICKEN BURGER',
      '₱99.00',
      'Crispy chicken, fresh lettuce, tomato and creamy garlic sauce.',
    ),
    _BurgerMenuItem(
      'CHEESE BURGER',
      '₱59.00',
      'Classic beef patty topped with melted cheese and pickles.',
    ),
    _BurgerMenuItem(
      'MEXICAN BURGER',
      '₱59.00',
      'Beef patty, jalapenos, salsa, cheese and crisp onions.',
    ),
    _BurgerMenuItem(
      'VEGGIE BURGER',
      '₱39.00',
      'Vegetable patty, lettuce, tomato and herb mayonnaise.',
    ),
    _BurgerMenuItem(
      'BEAN BURGER',
      '₱49.00',
      'Seasoned bean patty with fresh vegetables and smoky sauce.',
    ),
    _BurgerMenuItem(
      'FISH BURGER',
      '₱59.00',
      'Breaded fish fillet, lettuce, tartar sauce and lemon.',
    ),
    _BurgerMenuItem(
      'CURRY BURGER',
      '₱59.00',
      'Spiced beef patty, curry sauce, onions and crisp greens.',
    ),
  ];

  @override
  void dispose() {
    _chatController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final message = _chatController.text.trim();
    if (message.isEmpty) return;

    setState(() {
      _messages.add(message);
      _chatController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: cream,
      drawer: Drawer(
        backgroundColor: cream,
        child: SafeArea(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              const DrawerHeader(
                decoration: BoxDecoration(color: brown),
                child: Align(
                  alignment: Alignment.bottomLeft,
                  child: Text(
                    'BURGERS',
                    style: TextStyle(
                      color: cream,
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 2,
                    ),
                  ),
                ),
              ),
              _drawerItem(Icons.person, 'Profile'),
              _drawerItem(Icons.settings, 'Settings'),
              _drawerItem(Icons.restaurant_menu, 'Menu'),
              _drawerItem(Icons.receipt_long, 'Order'),
              const Divider(color: brown),
              _drawerItem(Icons.logout, 'Log out'),
            ],
          ),
        ),
      ),
      body: Stack(
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              final isNarrow = constraints.maxWidth < 700;
              return SafeArea(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(
                      width: isNarrow ? 88 : 190,
                      child: Container(
                        decoration: const BoxDecoration(
                          border: Border(
                            right: BorderSide(color: brown, width: 1.5),
                          ),
                        ),
                        padding: EdgeInsets.only(
                          top: isNarrow ? 96 : 110,
                          bottom: 12,
                        ),
                        child: Column(
                          children: [
                            Expanded(
                              child: RotatedBox(
                                quarterTurns: 3,
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  alignment: Alignment.center,
                                  child: Text(
                                    'BURGERS',
                                    style: TextStyle(
                                      color: brown,
                                      fontSize: isNarrow ? 58 : 96,
                                      height: 0.9,
                                      fontWeight: FontWeight.w900,
                                      letterSpacing: isNarrow ? 3 : 7,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(
                                isNarrow ? 10 : 16,
                              ),
                              child: Image.asset(
                                'assets/burger_photo.png',
                                width: isNarrow ? 76 : 168,
                                height: isNarrow ? 62 : 135,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        padding: EdgeInsets.fromLTRB(
                          isNarrow ? 18 : 34,
                          20,
                          isNarrow ? 18 : 34,
                          110,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'BURGERLAND BAR',
                              style: TextStyle(
                                color: brown,
                                fontSize: isNarrow ? 28 : 42,
                                height: 1,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 1,
                              ),
                            ),
                            const SizedBox(height: 12),
                            for (final item in menuItems)
                              _menuItem(item, isNarrow),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          Positioned(
            top: 14,
            left: 12,
            child: IconButton(
              key: const Key('menu_button'),
              tooltip: 'Open menu',
              icon: const Icon(Icons.menu, size: 38, color: brown),
              onPressed: () => _scaffoldKey.currentState?.openDrawer(),
            ),
          ),
          Positioned(
            bottom: 18,
            right: 18,
            child: GestureDetector(
              key: const Key('chat_icon'),
              onTap: () => setState(() => showChat = true),
              child: Image.asset(
                'assets/chat_icon_new.png',
                width: 82,
                height: 82,
                fit: BoxFit.contain,
              ),
            ),
          ),
          if (showChat) _chatWindow(),
        ],
      ),
    );
  }

  Widget _drawerItem(IconData icon, String label) {
    return ListTile(
      leading: Icon(icon, color: brown),
      title: Text(
        label,
        style: const TextStyle(color: brown, fontWeight: FontWeight.w700),
      ),
      onTap: () => Navigator.pop(context),
    );
  }

  Widget _menuItem(_BurgerMenuItem item, bool isNarrow) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 13),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  item.name,
                  style: TextStyle(
                    color: brown,
                    fontSize: isNarrow ? 14 : 17,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                item.price,
                style: TextStyle(
                  color: brown,
                  fontSize: isNarrow ? 14 : 17,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            item.description,
            maxLines: isNarrow ? 2 : 3,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: brown,
              fontSize: isNarrow ? 10 : 12,
              height: 1.15,
            ),
          ),
        ],
      ),
    );
  }

  Widget _chatWindow() {
    return Positioned.fill(
      child: IgnorePointer(
        ignoring: false,
        child: Center(
          child: Material(
            color: Colors.transparent,
            child: Container(
              width: 350,
              height: 380,
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: cream,
                border: Border.all(color: brown, width: 3),
                borderRadius: BorderRadius.circular(24),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x55000000),
                    blurRadius: 14,
                    offset: Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'Pop Up Chat',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: brown,
                              fontSize: 20,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () => setState(() => showChat = false),
                          icon: const Icon(Icons.close, color: brown),
                        ),
                      ],
                    ),
                  ),
                  const Divider(height: 1, color: brown),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: ListView(
                        reverse: true,
                        children: _messages.reversed
                            .map(
                              (message) => Align(
                                alignment: Alignment.centerRight,
                                child: Container(
                                  margin: const EdgeInsets.only(
                                    left: 60,
                                    bottom: 8,
                                  ),
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: red.withValues(alpha: 0.16),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    message,
                                    style: const TextStyle(color: brown),
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            key: const Key('chat_text_field'),
                            controller: _chatController,
                            textInputAction: TextInputAction.send,
                            onSubmitted: (_) => _sendMessage(),
                            style: const TextStyle(color: brown),
                            decoration: const InputDecoration(
                              hintText: 'Type a message...',
                              border: OutlineInputBorder(),
                              isDense: true,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        IconButton(
                          key: const Key('chat_send_button'),
                          onPressed: _sendMessage,
                          icon: const Icon(Icons.send),
                          color: brown,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
