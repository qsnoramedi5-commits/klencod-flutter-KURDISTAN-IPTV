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

  String get langLabel => switch (lang) {
        AppLang.badini => 'بادینی',
        AppLang.sorani => 'سۆرانی',
        AppLang.arabic => 'عربي',
        AppLang.english => 'English',
      };

  String get start => switch (lang) {
        AppLang.badini => 'دەستپێکرن',
        AppLang.sorani => 'دەستپێکردن',
        AppLang.arabic => 'البدء',
        AppLang.english => 'Loading...',
      };

  String get searchHint => switch (lang) {
        AppLang.badini => 'لێگەڕینا کەنالی',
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

  String get languageSection => switch (lang) {
        AppLang.badini => 'زمانێ ئەپی',
        AppLang.sorani => 'زمانی ئەپ',
        AppLang.arabic => 'لغة التطبيق',
        AppLang.english => 'App Language',
      };

  String get website => switch (lang) {
        AppLang.badini => 'مالپەڕ',
        AppLang.sorani => 'وێبسایت',
        AppLang.arabic => 'الموقع',
        AppLang.english => 'WEBSITE',
      };

  String get aboutUs => switch (lang) {
        AppLang.badini => 'دەربارەی مە',
        AppLang.sorani => 'دەربارەی ئێمە',
        AppLang.arabic => 'من نحن',
        AppLang.english => 'ABOUT US',
      };

  String get contactUs => switch (lang) {
        AppLang.badini => 'پەیوەندی',
        AppLang.sorani => 'پەیوەندی',
        AppLang.arabic => 'تواصل معنا',
        AppLang.english => 'CONTACT US',
      };

  String get version => switch (lang) {
        AppLang.badini => 'وەشان',
        AppLang.sorani => 'وەشان',
        AppLang.arabic => 'الإصدار',
        AppLang.english => 'VERSION',
      };

  String get socialMedia => switch (lang) {
        AppLang.badini => 'سۆشیال میدیا',
        AppLang.sorani => 'سۆشیال میدیا',
        AppLang.arabic => 'التواصل الاجتماعي',
        AppLang.english => 'SOCIAL MEDIA',
      };

  String get aboutDesc => switch (lang) {
        AppLang.badini =>
          'ئەپێ KURDISTAN IPTV ئەپلیکەیشنەکی مۆدێرن و ب ساناهی یە کو ب ڕێکا ئینتەرنێتی کەنالێن ڕاستەوخۆ نیشان ددەت.',
        AppLang.sorani =>
          'ئەپی KURDISTAN IPTV ئەپڵیکەیشنێکی مۆدێرن و ئاسانە بۆ سەیرکردنی کەناڵە ڕاستەوخۆکان لە ڕێگەی ئینتەرنێتەوە.',
        AppLang.arabic =>
          'تطبيق KURDISTAN IPTV حديث وسهل لمشاهدة القنوات المباشرة عبر الإنترنت.',
        AppLang.english =>
          'KURDISTAN IPTV is a modern app for watching live TV channels over the internet.',
      };

  String get versionBody => switch (lang) {
        AppLang.badini =>
          'وەشان: 1.0.0\nنوێکرن لێرە:\nhttps://kurdistaniptv.netlify.app',
        AppLang.sorani =>
          'وەشان: 1.0.0\nنوێکردنەوە لێرە:\nhttps://kurdistaniptv.netlify.app',
        AppLang.arabic =>
          'الإصدار: 1.0.0\nالتحديث من هنا:\nhttps://kurdistaniptv.netlify.app',
        AppLang.english =>
          'Version: 1.0.0\nUPDATE HERE!\nhttps://kurdistaniptv.netlify.app',
      };

  String get socialBody => switch (lang) {
        AppLang.badini =>
          'فەیسبووک: Kurdistan Iptv\nئینستاگرام: kurdistaniptv1\nواتسئەپ: kurdistaniptv1\nتیکتۆک: kurdistaniptv1\nتێلێگرام: kurdistaniptv1',
        AppLang.sorani =>
          'فەیسبووک: Kurdistan Iptv\nئینستاگرام: kurdistaniptv1\nواتسئەپ: kurdistaniptv1\nتیکتۆک: kurdistaniptv1\nتێلێگرام: kurdistaniptv1',
        AppLang.arabic =>
          'فيسبوك: Kurdistan Iptv\nانستغرام: kurdistaniptv1\nواتساب: kurdistaniptv1\nتيك توك: kurdistaniptv1\nتيليجرام: kurdistaniptv1',
        AppLang.english =>
          'Facebook: Kurdistan Iptv\nInstagram: kurdistaniptv1\nWhatsApp: kurdistaniptv1\nTikTok: kurdistaniptv1\nTelegram: kurdistaniptv1',
      };

  String get back => switch (lang) {
        AppLang.badini => 'گەڕانەوە',
        AppLang.sorani => 'گەڕانەوە',
        AppLang.arabic => 'رجوع',
        AppLang.english => 'Back',
      };

  String get copy => switch (lang) {
        AppLang.badini => 'کۆپی بکە',
        AppLang.sorani => 'کۆپی بکە',
        AppLang.arabic => 'نسخ',
        AppLang.english => 'Copy',
      };

  String get copied => switch (lang) {
        AppLang.badini => 'هاتە کۆپیکرن',
        AppLang.sorani => 'کۆپی کرا',
        AppLang.arabic => 'تم النسخ',
        AppLang.english => 'Copied',
      };

  String get openFailed => switch (lang) {
        AppLang.badini => 'نەهاتە ڤەکرن، لینک کۆپی بکە یان دووبارە تاقی بکە.',
        AppLang.sorani => 'نەکرایەوە، دووبارە هەوڵ بدە.',
        AppLang.arabic => 'تعذر الفتح، حاول مرة أخرى.',
        AppLang.english => 'Could not open link.',
      };

  String get noChannels => switch (lang) {
        AppLang.badini => 'چ کەنال نەهاتنە بارکرن، ئینتەرنێتێ بپشکنە.',
        AppLang.sorani => 'هیچ کەناڵێک نەدۆزرایەوە، ئینتەرنێت بپشکنە.',
        AppLang.arabic => 'لم يتم تحميل القنوات، تحقق من الإنترنت.',
        AppLang.english => 'No channels loaded. Check your connection.',
      };

  String get streamError => switch (lang) {
        AppLang.badini => 'ئاریشەیەک ل پەخشێ ڤی کەنالی هەبوو',
        AppLang.sorani => 'کێشەیەک لە پەخشی ئەم کەناڵەدا هەبوو',
        AppLang.arabic => 'حدث خطأ أثناء تشغيل هذه القناة',
        AppLang.english => 'Error playing this channel',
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

  ChannelItem copyWithServer2(String url) => ChannelItem(
        name: name,
        logoUrl: logoUrl,
        server1Url: server1Url,
        server2Url: url,
      );
}

List<ChannelItem> parseM3uContent(String content) {
  final lines = content.split(RegExp(r'\r?\n'));
  final Map<String, ChannelItem> byName = {};
  final List<ChannelItem> ordered = [];

  String currentName = 'Channel';
  String currentLogo = '';

  for (var raw in lines) {
    final line = raw.trim();
    if (line.isEmpty) continue;

    if (line.startsWith('#EXTINF:')) {
      final nameMatch = RegExp(r',(.+)$').firstMatch(line);
      if (nameMatch != null) currentName = nameMatch.group(1)!.trim();

      final logoMatch =
          RegExp(r'''(?:tvg-logo|logo)=["']([^"']*)["']''').firstMatch(line);
      currentLogo = logoMatch?.group(1)?.trim() ?? '';
    } else if (!line.startsWith('#')) {
      final key = currentName.toLowerCase();
      if (byName.containsKey(key)) {
        final existing = byName[key]!;
        if (existing.server2Url == existing.server1Url &&
            existing.server1Url != line) {
          final updated = existing.copyWithServer2(line);
          byName[key] = updated;
          final idx = ordered.indexWhere((e) => e.name.toLowerCase() == key);
          if (idx != -1) ordered[idx] = updated;
        }
      } else {
        final item = ChannelItem(
          name: currentName,
          logoUrl: currentLogo,
          server1Url: line,
          server2Url: line,
        );
        byName[key] = item;
        ordered.add(item);
      }
    }
  }
  return ordered;
}

Future<List<ChannelItem>> parseM3uFromUrl(String m3uUrl) async {
  try {
    final res = await http
        .get(Uri.parse(m3uUrl))
        .timeout(const Duration(seconds: 15));
    if (res.statusCode != 200) return [];
    return parseM3uContent(res.body);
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
  bool _loading = true;

  static const String _m3uPlaylistUrl =
      'https://raw.githubusercontent.com/kurdishiptvchannels/kurdishtv_channels/refs/heads/main/KURDI%20IPTV.m3u';

  List<ChannelItem> _channels = const [];

  @override
  void initState() {
    super.initState();
    _loadFromM3u();
  }

  Future<void> _loadFromM3u() async {
    setState(() => _loading = true);
    final loaded = await parseM3uFromUrl(_m3uPlaylistUrl);
    if (!mounted) return;
    setState(() {
      _channels = loaded;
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
              IconButton(
                onPressed: _loadFromM3u,
                icon: const Icon(Icons.refresh, color: Colors.white),
              ),
            ],
          ),
        ),
        const Divider(color: Colors.white, height: 2),
        Expanded(
          child: _loading
              ? const Center(
                  child: CircularProgressIndicator(color: Colors.white))
              : filtered.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Text(
                          widget.strings.noChannels,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              color: Colors.white70, fontSize: 16),
                        ),
                      ),
                    )
                  : GridView.builder(
                      padding: const EdgeInsets.all(14),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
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
                                  strings: widget.strings,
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
                                            borderRadius:
                                                BorderRadius.circular(20),
                                            child: Image.network(
                                              ch.logoUrl,
                                              fit: BoxFit.contain,
                                              errorBuilder: (_, __, ___) =>
                                                  Text(
                                                ch.name.split(' ').first,
                                                textAlign: TextAlign.center,
                                                style: const TextStyle(
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 15,
                                                ),
                                              ),
                                            ),
                                          )
                                        : Text(
                                            ch.name.split(' ').first,
                                            textAlign: TextAlign.center,
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 16,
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
  final AppStrings strings;

  const LandscapePlayerScreen({
    super.key,
    required this.channels,
    required this.initialIndex,
    required this.strings,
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
                ? Text(
                    widget.strings.streamError,
                    style: const TextStyle(color: Colors.white, fontSize: 18),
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

  Future<void> _openUrl(BuildContext context, String url) async {
    final uri = Uri.parse(url);
    try {
      final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!ok && context.mounted) {
        _showInfoDialog(context, strings.website, url, copyValue: url);
      }
    } catch (_) {
      if (context.mounted) {
        _showInfoDialog(context, strings.openFailed, url, copyValue: url);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            gradient: LinearGradient(
              colors: [
                const Color(0xFF15198A).withValues(alpha: 0.9),
                const Color(0xFF0E1164).withValues(alpha: 0.95),
              ],
            ),
            border: Border.all(
                color: Colors.lightBlueAccent.withValues(alpha: 0.45),
                width: 1.5),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.translate, color: Colors.lightBlueAccent),
                  const SizedBox(width: 8),
                  Text(
                    strings.languageSection,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 3.1,
                children: [
                  _langCard('بادینی', AppLang.badini),
                  _langCard('سۆرانی', AppLang.sorani),
                  _langCard('عربي', AppLang.arabic),
                  _langCard('English', AppLang.english),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            Expanded(
              child: _settingBtn(strings.website, Icons.public, () {
                _openUrl(context, 'https://kurdistaniptv.netlify.app');
              }),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: _settingBtn(strings.aboutUs, Icons.info, () {
                _showInfoDialog(context, strings.aboutUs, strings.aboutDesc);
              }),
            ),
          ],
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            Expanded(
              child: _settingBtn(strings.contactUs, Icons.email, () {
                _openUrl(context, 'mailto:kurdistaniptv0@gmail.com');
              }),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: _settingBtn(strings.version, Icons.build, () {
                _showInfoDialog(context, strings.version, strings.versionBody,
                    copyValue: 'https://kurdistaniptv.netlify.app');
              }),
            ),
          ],
        ),
        const SizedBox(height: 18),
        _settingBtn(strings.socialMedia, Icons.smartphone, () {
          _showInfoDialog(context, strings.socialMedia, strings.socialBody);
        }),
      ],
    );
  }

  Widget _langCard(String label, AppLang target) {
    final active = lang == target;
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () => onChangeLang(target),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: active
              ? const LinearGradient(
                  colors: [Color(0xFF00B4DB), Color(0xFF0052D4)],
                )
              : null,
          color: active ? null : Colors.white.withValues(alpha: 0.06),
          border: Border.all(
            color: active
                ? Colors.white
                : Colors.blueAccent.withValues(alpha: 0.45),
            width: active ? 2 : 1.5,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (active) ...[
              const Icon(Icons.check_circle, color: Colors.white, size: 18),
              const SizedBox(width: 6),
            ],
            Text(
              label,
              style: TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: active ? FontWeight.w800 : FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _settingBtn(String title, IconData icon, VoidCallback onTap) {
    return InkWell(
      borderRadius: BorderRadius.circular(36),
      onTap: onTap,
      child: Container(
        height: 82,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(36),
          gradient: LinearGradient(
            colors: [
              const Color(0xFF141B8A).withValues(alpha: 0.7),
              const Color(0xFF090D52).withValues(alpha: 0.9),
            ],
          ),
          border: Border.all(
              color: Colors.blueAccent.withValues(alpha: 0.6), width: 2),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Icon(icon, color: Colors.lightBlueAccent),
          ],
        ),
      ),
    );
  }

  void _showInfoDialog(
    BuildContext context,
    String title,
    String body, {
    String? copyValue,
  }) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF0A0A6E),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: BorderSide(color: Colors.lightBlueAccent.withValues(alpha: 0.5)),
        ),
        title: Text(title, style: const TextStyle(color: Colors.white)),
        content: Text(body, style: const TextStyle(color: Colors.white70)),
        actions: [
          if (copyValue != null)
            TextButton(
              onPressed: () {
                Clipboard.setData(ClipboardData(text: copyValue));
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(strings.copied)),
                );
              },
              child: Text(strings.copy,
                  style: const TextStyle(color: Colors.lightBlueAccent)),
            ),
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
