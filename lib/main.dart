import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';
import 'package:video_player/video_player.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  runApp(const KurdistanIptvApp());
}

enum AppLang { badini, sorani, arabic, english }

class AppStrings {
  final AppLang lang;
  const AppStrings(this.lang);

  bool get isRtl =>
      lang == AppLang.badini || lang == AppLang.sorani || lang == AppLang.arabic;

  String get start => switch (lang) {
        AppLang.badini => 'دەستپێکرن',
        AppLang.sorani => 'دەستپێکردن',
        AppLang.arabic => 'البدء',
        AppLang.english => 'Loading...',
      };

  String get searchHint => switch (lang) {
        AppLang.badini => 'search the channel',
        AppLang.sorani => 'گەڕان بۆ کەناڵ',
        AppLang.arabic => 'ابحث عن القناة',
        AppLang.english => 'search the channel',
      };

  String get home => switch (lang) {
        AppLang.badini => 'سەرەکی',
        AppLang.sorani => 'سەرەکی',
        AppLang.arabic => 'الرئيسية',
        AppLang.english => 'Home',
      };

  String get settings => switch (lang) {
        AppLang.badini => 'ڕێکخستن',
        AppLang.sorani => 'ڕێکخستن',
        AppLang.arabic => 'الإعدادات',
        AppLang.english => 'Settings',
      };

  String get aboutDesc =>
      'ئەپێ KURDISTAN IPTV ئەپلیکەیشنەکی مۆدێرن و ب ساناهی یە کو بۆ وی چەندی هاتیه دروستکرن دا بکارهێنەر بشێت هەر دەم و هەر جهەکی بڤێت ب ڕێکا ئینتەرنێتی ل کەناڵێن تەلەفزیۆنی یێن ڕاستەوخۆ و بەرنامەیێن دلخوازێن خۆ ببینیت، بێی کو پێدڤی ب سەتەلایت یان کێبلێن ئاڵۆز هەبیت';

  String get back => switch (lang) {
        AppLang.badini => 'گەڕانەوە',
        AppLang.sorani => 'گەڕانەوە',
        AppLang.arabic => 'رجوع',
        AppLang.english => 'Back',
      };
}

class ChannelItem {
  final String name;
  final String logoUrl;
  final String server1Url;
  final String server2Url;

  const ChannelItem({
    required this.name,
    required this.logoUrl,
    required this.server1Url,
    required this.server2Url,
  });
}

Future<List<ChannelItem>> parseM3uFromUrl(String m3uUrl) async {
  try {
    final res = await http.get(Uri.parse(m3uUrl));
    if (res.statusCode != 200) return [];
    final lines = res.body.split('\n');
    final List<ChannelItem> list = [];
    String currentName = 'Channel';
    String currentLogo = '';

    for (var raw in lines) {
      final line = raw.trim();
      if (line.startsWith('#EXTINF:')) {
        final nameMatch = RegExp(r',(.+)$').firstMatch(line);
        if (nameMatch != null) currentName = nameMatch.group(1)!.trim();
        final logoMatch = RegExp(r'tvg-logo="([^"]*)"').firstMatch(line);
        currentLogo = logoMatch?.group(1) ?? '';
      } else if (line.isNotEmpty && !line.startsWith('#')) {
        list.add(ChannelItem(
          name: currentName,
          logoUrl: currentLogo,
          server1Url: line,
          server2Url: line,
        ));
      }
    }
    return list;
  } catch (_) {
    return [];
  }
}

class KurdistanIptvApp extends StatefulWidget {
  const KurdistanIptvApp({super.key});

  @override
  State<KurdistanIptvApp> createState() => _KurdistanIptvAppState();
}

class _KurdistanIptvAppState extends State<KurdistanIptvApp> {
  AppLang _lang = AppLang.badini;

  void _changeLang(AppLang lang) => setState(() => _lang = lang);

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings(_lang);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'KURDISTAN IPTV',
      builder: (context, child) => Directionality(
        textDirection: strings.isRtl ? TextDirection.rtl : TextDirection.ltr,
        child: child!,
      ),
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFF0A0A6E),
      ),
      home: SplashScreen(
        strings: strings,
        lang: _lang,
        onChangeLang: _changeLang,
      ),
    );
  }
}

class SplashScreen extends StatefulWidget {
  final AppStrings strings;
  final AppLang lang;
  final ValueChanged<AppLang> onChangeLang;

  const SplashScreen({
    super.key,
    required this.strings,
    required this.lang,
    required this.onChangeLang,
  });

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..forward();

    Timer(const Duration(milliseconds: 3200), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => MainShell(
            lang: widget.lang,
            onChangeLang: widget.onChangeLang,
          ),
        ),
      );
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 36),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const BrandLogo(size: 160),
              const SizedBox(height: 60),
              AnimatedBuilder(
                animation: _ctrl,
                builder: (context, _) {
                  return Container(
                    height: 5,
                    width: double.infinity,
                    color: Colors.white,
                    alignment: Alignment.centerRight,
                    child: FractionallySizedBox(
                      widthFactor: _ctrl.value,
                      child: Container(color: const Color(0xFF16C74E)),
                    ),
                  );
                },
              ),
              const SizedBox(height: 28),
              Text(
                widget.strings.start,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class BrandLogo extends StatelessWidget {
  final double size;
  const BrandLogo({super.key, this.size = 90});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size * 0.85,
          height: size * 0.65,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(size * 0.16),
            gradient: const LinearGradient(
              colors: [Color(0xFF00B4DB), Color(0xFF0052D4)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF00B4DB).withValues(alpha: 0.45),
                blurRadius: 18,
                spreadRadius: 2,
              ),
            ],
            border: Border.all(color: Colors.white, width: 2.5),
          ),
          child: Center(
            child: Icon(
              Icons.live_tv_rounded,
              size: size * 0.42,
              color: Colors.white,
            ),
          ),
        ),
        SizedBox(height: size * 0.08),
        Text(
          'KURDISTAN IPTV',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w900,
            fontStyle: FontStyle.italic,
            fontSize: (size * 0.13).clamp(11.0, 20.0),
            letterSpacing: 0.8,
          ),
        ),
      ],
    );
  }
}

class MainShell extends StatefulWidget {
  final AppLang lang;
  final ValueChanged<AppLang> onChangeLang;
  const MainShell({super.key, required this.lang, required this.onChangeLang});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final s = AppStrings(widget.lang);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: _tab == 0
                  ? HomeChannelsTab(strings: s)
                  : SettingsTab(
                      strings: s,
                      lang: widget.lang,
                      onChangeLang: widget.onChangeLang,
                    ),
            ),
            Container(
              height: 70,
              decoration: const BoxDecoration(
                border: Border(top: BorderSide(color: Colors.white, width: 2)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () => setState(() => _tab = 0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.home,
                              color: _tab == 0 ? Colors.white : Colors.white70),
                          Text(s.home,
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 16)),
                        ],
                      ),
                    ),
                  ),
                  const VerticalDivider(color: Colors.white, width: 2),
                  Expanded(
                    child: InkWell(
                      onTap: () => setState(() => _tab = 1),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.settings,
                              color: _tab == 1 ? Colors.white : Colors.white70),
                          Text(s.settings,
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 16)),
                        ],
                      ),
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

class HomeChannelsTab extends StatefulWidget {
  final AppStrings strings;
  const HomeChannelsTab({super.key, required this.strings});

  @override
  State<HomeChannelsTab> createState() => _HomeChannelsTabState();
}

class _HomeChannelsTabState extends State<HomeChannelsTab> {
  String _query = '';
  bool _loading = false;

  // لینکی فایلێ m3u لێرە دابنێ
  final String _m3uPlaylistUrl = '';

  List<ChannelItem> _channels = const [
    ChannelItem(
      name: 'RUDAW TV HD',
      logoUrl: '',
      server1Url: 'https://example.com/rudaw_s1.m3u8',
      server2Url: 'https://example.com/rudaw_s2.m3u8',
    ),
    ChannelItem(
      name: 'AVA TV HD',
      logoUrl: '',
      server1Url: 'https://example.com/ava_s1.m3u8',
      server2Url: 'https://example.com/ava_s2.m3u8',
    ),
    ChannelItem(
      name: 'KURDISTAN24 TV HD',
      logoUrl: '',
      server1Url: 'https://example.com/k24_s1.m3u8',
      server2Url: 'https://example.com/k24_s2.m3u8',
    ),
  ];

  @override
  void initState() {
    super.initState();
    if (_m3uPlaylistUrl.isNotEmpty) {
      _loadFromM3u();
    }
  }

  Future<void> _loadFromM3u() async {
    setState(() => _loading = true);
    final loaded = await parseM3uFromUrl(_m3uPlaylistUrl);
    if (!mounted) return;
    setState(() {
      if (loaded.isNotEmpty) _channels = loaded;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _channels
        .where((c) => c.name.toLowerCase().contains(_query.toLowerCase()))
        .toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              const BrandLogo(size: 74),
              const SizedBox(width: 12),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: TextField(
                    onChanged: (v) => setState(() => _query = v),
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      icon: const Icon(Icons.search,
                          color: Colors.lightBlueAccent),
                      hintText: widget.strings.searchHint,
                      hintStyle: const TextStyle(color: Colors.white54),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const Divider(color: Colors.white, height: 2),
        Expanded(
          child: _loading
              ? const Center(
                  child: CircularProgressIndicator(color: Colors.white))
              : GridView.builder(
                  padding: const EdgeInsets.all(14),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.78,
                  ),
                  itemCount: filtered.length,
                  itemBuilder: (context, i) {
                    final ch = filtered[i];
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => LandscapePlayerScreen(
                              channels: filtered,
                              initialIndex: i,
                            ),
                          ),
                        );
                      },
                      child: Column(
                        children: [
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(24),
                                border: Border.all(
                                    color: Colors.blueAccent, width: 3),
                              ),
                              child: Center(
                                child: ch.logoUrl.isNotEmpty
                                    ? ClipRRect(
                                        borderRadius: BorderRadius.circular(20),
                                        child: Image.network(
                                          ch.logoUrl,
                                          fit: BoxFit.contain,
                                          errorBuilder: (_, __, ___) => Text(
                                            ch.name.split(' ').first,
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 16,
                                            ),
                                          ),
                                        ),
                                      )
                                    : Text(
                                        ch.name.split(' ').first,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 18,
                                        ),
                                      ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            ch.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}

class LandscapePlayerScreen extends StatefulWidget {
  final List<ChannelItem> channels;
  final int initialIndex;

  const LandscapePlayerScreen({
    super.key,
    required this.channels,
    required this.initialIndex,
  });

  @override
  State<LandscapePlayerScreen> createState() => _LandscapePlayerScreenState();
}

class _LandscapePlayerScreenState extends State<LandscapePlayerScreen> {
  late VideoPlayerController _controller;
  late int _currentIndex;
  int _activeServer = 1;
  bool _hasError = false;

  ChannelItem get _channel => widget.channels[_currentIndex];

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    _initPlayer(_channel.server1Url);
  }

  Future<void> _initPlayer(String url) async {
    setState(() => _hasError = false);
    _controller = VideoPlayerController.networkUrl(Uri.parse(url));
    try {
      await _controller.initialize();
      await _controller.play();
    } catch (_) {
      if (mounted) setState(() => _hasError = true);
    }
    if (mounted) setState(() {});
  }

  Future<void> _switchChannel(int delta) async {
    final next = (_currentIndex + delta + widget.channels.length) %
        widget.channels.length;
    setState(() {
      _currentIndex = next;
      _activeServer = 1;
    });
    await _controller.dispose();
    await _initPlayer(_channel.server1Url);
  }

  Future<void> _switchServer(int serverNum) async {
    setState(() => _activeServer = serverNum);
    await _controller.dispose();
    final url = serverNum == 1 ? _channel.server1Url : _channel.server2Url;
    await _initPlayer(url);
  }

  @override
  void dispose() {
    _controller.dispose();
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Center(
            child: _hasError
                ? const Text(
                    'ئاریشەیەک ل پەخشێ ڤی کەنالی هەبوو',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  )
                : _controller.value.isInitialized
                    ? AspectRatio(
                        aspectRatio: _controller.value.aspectRatio,
                        child: VideoPlayer(_controller),
                      )
                    : const CircularProgressIndicator(color: Colors.amber),
          ),
          Positioned(
            top: 20,
            left: 24,
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back,
                      color: Colors.white, size: 30),
                  onPressed: () => Navigator.pop(context),
                ),
                Text(
                  _channel.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 20,
            right: 24,
            child: PopupMenuButton<int>(
              onSelected: _switchServer,
              itemBuilder: (_) => const [
                PopupMenuItem(value: 1, child: Text('Server 1')),
                PopupMenuItem(value: 2, child: Text('Server 2')),
              ],
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: Text(
                  'server $_activeServer',
                  style: const TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 24,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _ctrlBtn(Icons.skip_previous, () => _switchChannel(-1)),
                const SizedBox(width: 24),
                _ctrlBtn(
                  _controller.value.isInitialized && _controller.value.isPlaying
                      ? Icons.pause
                      : Icons.play_arrow,
                  () {
                    if (!_controller.value.isInitialized) return;
                    setState(() {
                      _controller.value.isPlaying
                          ? _controller.pause()
                          : _controller.play();
                    });
                  },
                ),
                const SizedBox(width: 24),
                _ctrlBtn(Icons.skip_next, () => _switchChannel(1)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _ctrlBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          gradient: const LinearGradient(
            colors: [Color(0xFFFFD54F), Color(0xFFFF8F00)],
          ),
        ),
        child: Icon(icon, color: Colors.black, size: 32),
      ),
    );
  }
}

class SettingsTab extends StatelessWidget {
  final AppStrings strings;
  final AppLang lang;
  final ValueChanged<AppLang> onChangeLang;

  const SettingsTab({
    super.key,
    required this.strings,
    required this.lang,
    required this.onChangeLang,
  });

  Future<void> _openUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Wrap(
          spacing: 8,
          children: [
            _langChip('بادینی', AppLang.badini),
            _langChip('سۆرانی', AppLang.sorani),
            _langChip('عربي', AppLang.arabic),
            _langChip('English', AppLang.english),
          ],
        ),
        const SizedBox(height: 28),
        Row(
          children: [
            Expanded(
              child: _settingBtn('WEBSITE', Icons.public, () {
                _openUrl('http://kurdistaniptv.netlify.app');
              }),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: _settingBtn('ABOUT US', Icons.info, () {
                _showInfoDialog(context, 'ABOUT US', strings.aboutDesc);
              }),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            Expanded(
              child: _settingBtn('CONTACT US', Icons.email, () {
                _openUrl('mailto:kurdistaniptv0@gmail.com');
              }),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: _settingBtn('VERSION', Icons.build, () {
                _showInfoDialog(
                  context,
                  'VERSION APP',
                  'UPDATE HERE!\nhttp://kurdistaniptv.netlify.app',
                );
              }),
            ),
          ],
        ),
        const SizedBox(height: 24),
        _settingBtn('SOCIAL MEDIA', Icons.smartphone, () {
          _showInfoDialog(
            context,
            'SOCIAL MEDIA',
            'Facebook: Kurdistan Iptv\n'
                'Instagram: kurdistaniptv1\n'
                'WhatsApp: kurdistaniptv1\n'
                'TikTok: kurdistaniptv1\n'
                'Telegram: kurdistaniptv1',
          );
        }),
      ],
    );
  }

  Widget _langChip(String label, AppLang target) {
    final active = lang == target;
    return ChoiceChip(
      label: Text(label),
      selected: active,
      onSelected: (_) => onChangeLang(target),
    );
  }

  Widget _settingBtn(String title, IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 82,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(36),
          border: Border.all(
              color: Colors.blueAccent.withValues(alpha: 0.5), width: 2),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(width: 12),
            Icon(icon, color: Colors.lightBlueAccent),
          ],
        ),
      ),
    );
  }

  void _showInfoDialog(BuildContext context, String title, String body) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF0A0A6E),
        title: Text(title, style: const TextStyle(color: Colors.white)),
        content: Text(body, style: const TextStyle(color: Colors.white70)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child:
                Text(strings.back, style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
