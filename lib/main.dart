import 'dart:async';
import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:video_player/video_player.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const KurdistanIptvApp());
}

const String kAppName = 'KURDISTAN IPTV';
const String kAppLogoUrl =
    'https://cdn.phototourl.com/anon/2026-11-28-cf3b396d-0a32-4771-8b96-13807ed457d5.png';
const String kWebsiteUrl = 'http://kurdistaniptv.netlify.app';
const String kSupportEmail = 'qsnoramedi5@gmail.com';

const Map<String, String> kChannelLogos = {
  'rudaw tv hd':
      'https://cdn.phototourl.com/member/2026-10-27-3f58865e-92fb-436c-82ec-9817c62edb1c.jpg',
  'ava tv hd':
      'https://cdn.phototourl.com/member/2026-10-27-b8b3e91c-6e1c-45c9-9414-a461a0a0d768.png',
  'kurdistan24 tv hd': 'https://i.imgur.com/tfutGXs.jpeg',
  'speda tv hd': 'https://i.imgur.com/iLegreI.jpeg',
  'gali krd': 'https://i.imgur.com/tfutGXs.jpeg',
  'kurdsat news':
      'https://cdn.phototourl.com/member/2026-10-27-7fdb1f79-80ab-4b82-96d6-620c0775a163.jpg',
  'nuçê tv hd': 'https://i.imgur.com/bAbGwz4.jpeg',
  'nrt tv hd': 'https://i.imgur.com/kWl12aS.jpeg',
  'channel 8': 'https://i.imgur.com/KctCA5h.jpeg',
  'mmn news tv hd': 'https://i.imgur.com/4rMQG2L.jpeg',
  'afarin tv': 'https://i.imgur.com/JokOZMA.jpeg',
  'kurdistan tv hd': 'https://i.imgur.com/KdWfE7t.jpeg',
  'shar tv hd': 'https://i.imgur.com/b5EAM9S.jpeg',
  'avar tv hd': 'https://i.imgur.com/NQJkswF.jpeg',
  'kurdsat tv hd': 'https://i.imgur.com/y3PaDFV.jpeg',
  'welat tv hd': 'https://i.imgur.com/rtESbZX.jpeg',
  'bask tv hd': 'https://i.imgur.com/wYlkkEb.jpeg',
  'euro kurd tv':
      'https://cdn.phototourl.com/member/2026-10-27-3d7ee5c8-f97d-4a28-a03a-011fe96fd03a.jpg',
  'gk+ tv hd':
      'https://cdn.phototourl.com/member/2026-10-27-5d982db3-5042-412f-87eb-0814515921fd.jpg',
  'peshang tv hd': 'https://i.imgur.com/pJfjM7B.jpeg',
  'red tv hd':
      'https://cdn.phototourl.com/member/2026-10-27-09cf66f8-e468-4052-bf8f-e6ac484aa400.jpg',
  'kurd 7 tv hd':
      'https://cdn.phototourl.com/member/2026-10-27-5d3e27ca-8be0-44d6-ad7e-97a326233b37.jpg',
  'homzhyar tv hd':
      'https://yt3.googleusercontent.com/Hge9Iuu9wtGq63Rvd4C5S21jUdCXBxBRupMQgpOyaWSNDHB5C-GuSrGnTKtuHI4E92Xht-laSQ=s160-c-k-c0x00ffffff-no-rj',
  'gewher tv hd':
      'https://cdn.phototourl.com/member/2026-10-27-58343dd9-1799-4d46-a1dd-d081eaff7833.jpg',
  'waar tv hd':
      'https://cdn.phototourl.com/member/2026-10-27-6ffc56af-911a-47e0-b4c1-adece02d5a91.jpg',
  'ava family tv':
      'https://cdn.phototourl.com/member/2026-10-27-c14fb856-f5d8-44e4-abc3-5eacfbd94e5e.jpg',
  'khak tv hd': 'https://i.imgur.com/wqc0Sa2.jpeg',
  'payam tv hd': 'https://i.imgur.com/sG5YFCn.jpeg',
  '4kurd tv hd':
      'https://cdn.phototourl.com/member/2026-10-27-edcf59aa-ffa2-4415-a2f6-f8a8a687924d.jpg',
  'cira tv hd':
      'https://cdn.phototourl.com/member/2026-10-29-a6486666-1206-47a9-83c7-e703fd9d44bb.jpg',
  'jin tv hd': 'https://i.imgur.com/0FOGoXB.jpeg',
  'kurd channel':
      'https://yt3.googleusercontent.com/RihQd8lOLF5H8i-PhAK1tfij3RUEdANdFYIEWl5iM_W3qGMpVs1WDfs3f_G_yW-XPHie9YFj5g=s900-c-k-c0x00ffffff-no-rj',
  'mmn documentary': 'https://karwan.tv/wp-content/uploads/mmn-tv-528x297.png',
  'shna tv hd': 'https://karwan.tv/wp-content/uploads/shna-tv-1.jpg',
  'mix kurdi tv':
      'https://blogger.googleusercontent.com/img/a/AVvXsEgkepCXmjyUwOGUsbSXi52Qft774FFXw9MzNunPQyqxGsqxHTWycALQ046cZIMMkaBuKCPZK_6EsHVmhAhblG5r48k_3w4I58-89Ef4tfbD6_dOaelmnT6sCyYJW-gwoASB03U25xhuEe09uJaDm4a91FHCU4HD0t2NAhXmGL4wxF7HR_WK6oNuNYZAce-C=s205',
  'naqshi media': 'https://karwan.tv/wp-content/uploads/naqshi-media-1.jpg',
  'rehber tv':
      'https://cdn.phototourl.com/member/2026-11-05-f8511e80-932b-4b22-93e7-fe98a0f3d709.jpg',
  'soran tv':
      'https://cdn.phototourl.com/member/2026-11-05-60c19931-f12a-4f7b-be63-64a952e5d2a4.jpg',
  'sada tv hd': 'https://karwan.tv/wp-content/uploads/sada-tv-528x297.jpg',
  'barin movies': 'https://karwan.tv/wp-content/uploads/barin-movies-1.png',
  'barin family': 'https://karwan.tv/wp-content/uploads/barin-family-1.png',
  'bnar family': 'https://karwan.tv/wp-content/uploads/bnar-tv-528x297.png',
  'bnar movies': 'https://karwan.tv/wp-content/uploads/bnar-movies-1.png',
  'bnar action': 'https://karwan.tv/wp-content/uploads/bnar-action-1.jpg',
  'zhin tv film':
      'https://cdn.phototourl.com/member/2026-11-05-b708c064-005d-4f77-95eb-174abd374b64.jpg',
  'mmn art': 'https://karwan.tv/wp-content/uploads/mmn-tv-528x297.png',
  'mmn action': 'https://karwan.tv/wp-content/uploads/mmn-tv-528x297.png',
  'speda drama':
      'https://cdn.phototourl.com/member/2026-11-05-2a6b58f2-6cb5-49e6-aaef-40b27b4f143c.png',
  'zarok kurmanji':
      'https://cdn.phototourl.com/member/2026-11-05-49b27a4e-f067-4069-b5bd-091641df8123.jpg',
  'zarok':
      'https://cdn.phototourl.com/member/2026-11-05-49b27a4e-f067-4069-b5bd-091641df8123.jpg',
  'gewher kids':
      'https://cdn.phototourl.com/member/2026-11-05-34d630f3-9fbf-4445-b4a3-8e1ae9ccbcd5.jpg',
  'kidco':
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTnl0kTpRXq-bNthc_HKrIuZuEyCngHjL4XWd9zaovSSQ&s=10',
  'zoomoo':
      'https://cdn.phototourl.com/member/2026-11-05-7dfd7f51-1c1e-4602-9f95-12568975f228.png',
  'toom and jerry':
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSQkfv5IRnL0jdjHXr9kx7EIvEKiE90kNCQl78UegCY6g&s=10',
  'ryan and freinds':
      'https://cdn.phototourl.com/member/2026-11-05-9f1bb33d-e7c4-41f3-97a4-6fa69d6ca764.jpg',
  'abc kids':
      'https://cdn.phototourl.com/member/2026-11-05-796ccb1e-999d-4a7a-9752-68243160a1ef.jpg',
  'baby shark':
      'https://cdn.phototourl.com/member/2026-11-05-b6d15628-ac33-42e5-b4fa-c021833b74e3.jpg',
  'maraya kids':
      'https://cdn.phototourl.com/member/2026-11-05-f4acbc87-c815-4c2c-8d92-3d4ad7d6c4d0.jpg',
  'bangawaz tv hd':
      'https://cdn.phototourl.com/member/2026-11-05-152c8381-8ca3-48ff-9381-d8ff38faa833.jpg',
  'amojgari':
      'https://cdn.phototourl.com/member/2026-11-05-4e5947fd-5649-4f2e-9936-9f60c17596d8.png',
  'academy amojgari':
      'https://cdn.phototourl.com/member/2026-11-05-28629552-debb-4813-9b93-548053f4878e.png',
  'eman tv hd': 'https://karwan.tv/wp-content/uploads/eman-tv-1.jpg',
  'farmooda tv': 'https://i.imgur.com/x4KCQlH.png',
  'walla quran':
      'https://cdn.phototourl.com/member/2026-11-06-65a2dabc-da6d-4125-bbe6-f34ae46d246a.jpg',
  'imk tv hd':
      'https://imkmedia.tv/wp-content/themes/imk-tv/assets/images/logo.png',
  'imk quran tv':
      'https://imkmedia.tv/wp-content/themes/imk-tv/assets/images/logo.png',
  'spi tv quran': 'https://karwan.tv/wp-content/uploads/spi-quran-1.png',
  'mmn quran': 'https://karwan.tv/wp-content/uploads/mmn-tv-528x297.png',
  'ashti quran':
      'https://cdn.phototourl.com/member/2026-11-06-8771b619-76c8-42c9-b8de-ee7188ee7c48.png',
  'mihrab tv hd':
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ_bpsue_qjtXL-naiVFPTmOkdMwClNaJGCM3a_J30S3g&s=10',
  'mihrab fm hd':
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ_bpsue_qjtXL-naiVFPTmOkdMwClNaJGCM3a_J30S3g&s=10',
  'soz tv quran': 'https://karwan.tv/wp-content/uploads/soz-tv-528x297.jpg',
  'soz tv': 'https://karwan.tv/wp-content/uploads/soz-tv-528x297.jpg',
  'rawshan':
      'https://cdn.phototourl.com/member/2026-11-06-282603f1-3f02-4fb4-9710-ec250ce42eaa.webp',
  'saudi quran':
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRJP12RJbR1yuwLrytjQy_YlQnV-hEpjbNINjvYClyfFw&s=10',
  'saudi sunnah':
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQekbxWPN9RzGXaUAo3CgSYwvor3-qjrbOgxVTwK51fGg&s=10',
  'makka tv live':
      'https://cdn.phototourl.com/member/2026-11-06-88e82c36-e264-4a0a-8a2a-5dc4f5ff1207.png',
  'ksa quran radio':
      'https://cdn.phototourl.com/member/2026-11-06-cdd9c962-bd4a-4ae8-a3fc-cced87457b41.jpg',
  'gewher sport': 'https://karwan.tv/wp-content/uploads/gewher-sport.jpeg',
  'mmn sport': 'https://karwan.tv/wp-content/uploads/mmn-tv-528x297.png',
  'qatar tv':
      'https://cdn.phototourl.com/member/2026-11-06-d3de4c86-f28a-4d85-85ea-58bc815eecd3.jpg',
  'qatar tv 2':
      'https://cdn.phototourl.com/member/2026-11-06-05e2944b-c8ea-483b-a22d-24c382057538.jpg',
  'watan tv hd':
      'https://cdn.phototourl.com/member/2026-11-06-6e94822c-dfab-4e42-b893-b67057d3a745.jpg',
  'zagros tv': 'https://zagros24.net/wp-content/uploads/2026/02/222-scaled.png',
  'alghad':
      'https://cdn.phototourl.com/member/2026-11-06-f6b723f3-8a8d-4aed-a3a5-73cc887e1da5.jpg',
  'al arabia news':
      'https://cdn.phototourl.com/member/2026-11-06-cd1ea7d2-eb47-4af4-99c2-81d55af751be.jpg',
  'perwerdayi slemani': 'https://karwan.tv/wp-content/uploads/parwarday-tv.jpg',
  'perwerdayi duhok': 'https://karwan.tv/wp-content/uploads/parwarday-tv.jpg',
  'perwerdayi hewler': 'https://karwan.tv/wp-content/uploads/parwarday-tv.jpg',
  'bbc earth': 'https://i.imgur.com/nGSsUd4.png',
  'spacetoon':
      'https://framerusercontent.com/images/PjVx8jeG3RzqWp9Now3SePCk5Q.png?scale-down-to=512&width=1437&height=984',
  'trt 1':
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSzS4D7_FqaPU503vZabfSo1Yi2jWYQEY9tzgv-uFb5Ew&s=10',
  'trt news':
      'https://cdn.phototourl.com/member/2026-11-06-d5ad9d4f-de66-4642-8e03-07bcaf87a9a4.png',
  'trt music':
      'https://cdn.phototourl.com/member/2026-11-06-4724c440-1563-407c-9dc4-a91c63e36398.png',
  'trt kurdi':
      'https://cdn.phototourl.com/member/2026-11-06-cb4f8487-fbd7-4345-ba72-cbbf774014ff.jpg',
  'trt arabic':
      'https://cdn.phototourl.com/member/2026-11-06-95432689-79fc-421b-b75d-1144b90880db.png',
  'sky news':
      'https://cdn.phototourl.com/member/2026-11-06-94105922-6321-4850-97c3-6fcd3e18d396.jpg',
  'action hollywood':
      'https://cdn.phototourl.com/member/2026-11-07-9425922f-d3d3-450a-82b6-d3fc0d271e85.png',
  'cnn tv':
      'https://cdn.phototourl.com/anon/2026-11-15-3a42b099-0225-49d4-b4ef-14d23d75b13b.jpg',
  'netflix all':
      'https://cdn.phototourl.com/anon/2026-11-15-af0855d8-6997-46bf-931a-20f632f42b40.jpg',
  'iraqia kurdish':
      'https://cdn.phototourl.com/anon/2026-11-15-5bd9e592-4e1e-4179-9ca3-bd5ddf57ea3e.png',
  'iraqia news':
      'https://cdn.phototourl.com/anon/2026-11-15-d99d03b7-fab3-4eaa-bbb2-62fb35908352.png',
  'iraqia sport':
      'https://cdn.phototourl.com/anon/2026-11-15-762aa7b5-2f6d-4c9f-b06e-272ec55fb719.png',
  'peshmarga':
      'https://cdn.phototourl.com/anon/2026-11-15-33546b68-a0f2-441b-9aeb-8eb9f55e44a4.png',
  'diglah': 'https://dijlah.tv/LogoMob.png',
  'befrin':
      'https://cdn.phototourl.com/anon/2026-11-15-09641558-8251-4188-8877-79bd1d8c777e.jpg',
  'atv tv': 'https://iatv.tmgrup.com.tr/site/v2/i/atv-logo.png',
  'biner tv hd':
      'https://cdn.phototourl.com/anon/2026-11-15-24c20641-acfe-4e56-b248-4b0b24e03f1a.jpg',
  'alhadath':
      'https://cdn.phototourl.com/anon/2026-11-15-f445a5be-835f-452a-83e0-323425ff25b8.png',
  'mrbean':
      'https://cdn.phototourl.com/anon/2026-11-15-42a939da-db85-4508-85c4-7bba313a6578.jpg',
  'iraq 24 tv': 'https://www.iraq24hd.com/images/brand/iraq24-logo.webp',
  'znar kids': 'https://karwan.tv/wp-content/uploads/znar-kids.png',
  'ufc tv': 'https://i.postimg.cc/PqQjJHDY/images-(9).png',
  'dazn 1': 'https://i.postimg.cc/3xnMQ1QW/images-(10).png',
  'dazn 2': 'https://i.postimg.cc/3xnMQ1QW/images-(10).png',
  'dazn 3': 'https://i.postimg.cc/3xnMQ1QW/images-(10).png',
  'dazn 4': 'https://i.postimg.cc/3xnMQ1QW/images-(10).png',
  'nature time tv':
      'https://naturetimetv.com/wp-content/uploads/2023/05/NatureTime_Favicon.png',
  'kurdmax tv': 'https://karwan.tv/wp-content/uploads/kurdmax-tv-528x297-1.webp',
  'kurdmax music':
      'https://karwan.tv/wp-content/uploads/kurdmax-music-528x297.jpg',
  'kurdmax pepule': 'https://i.postimg.cc/cLZTZtQF/images-(20).jpg',
  'jazira tv': 'https://i.postimg.cc/MTyvWHbK/images-(11).png',
  'jazira tv 2': 'https://i.postimg.cc/gkyQvW4b/images-(21).jpg',
  'stv oremar':
      'https://i.postimg.cc/jSdgPJLn/813521040-1043768571806171-1476216989740550871-n.jpg',
  'bahrain sport 1': 'https://i.postimg.cc/k4rv1VXF/images-(22).jpg',
  'bahrain sport 2': 'https://i.postimg.cc/k4rv1VXF/images-(22).jpg',
  'bahrain tv': 'https://i.postimg.cc/cHMwFXzK/images-(12).png',
  'bahrain international': 'https://i.postimg.cc/ydBS30NC/images-(23).jpg',
  'bahrain quran': 'https://i.postimg.cc/5t5XJjSg/images-(24).jpg',
};

String? resolveChannelLogo(String channelName) {
  final lower = channelName.toLowerCase().trim();
  String cleaned = lower;
  if (cleaned.startsWith('ku |')) {
    cleaned = cleaned.substring(4).trim();
  } else if (cleaned.startsWith('ar |')) {
    cleaned = cleaned.substring(4).trim();
  }

  if (kChannelLogos.containsKey(cleaned)) {
    return kChannelLogos[cleaned];
  }
  if (cleaned.contains('rudaw')) return kChannelLogos['rudaw tv hd'];
  if (cleaned.contains('ava media') || cleaned == 'ava tv hd') {
    return kChannelLogos['ava tv hd'];
  }
  if (cleaned.contains('kurdistan 24') || cleaned.contains('kurdistan24')) {
    return kChannelLogos['kurdistan24 tv hd'];
  }
  if (cleaned.contains('speda drama')) return kChannelLogos['speda drama'];
  if (cleaned.contains('speda')) return kChannelLogos['speda tv hd'];
  if (cleaned.contains('gali kurdistan')) return kChannelLogos['gali krd'];
  if (cleaned.contains('kurdsat news')) return kChannelLogos['kurdsat news'];
  if (cleaned.contains('kurdsat')) return kChannelLogos['kurdsat tv hd'];
  if (cleaned.contains('nuçê')) return kChannelLogos['nuçê tv hd'];
  if (cleaned.contains('nrt')) return kChannelLogos['nrt tv hd'];
  if (cleaned.contains('channel 8')) return kChannelLogos['channel 8'];
  if (cleaned.contains('mmn news')) return kChannelLogos['mmn news tv hd'];
  if (cleaned.contains('mmn documentary')) return kChannelLogos['mmn documentary'];
  if (cleaned.contains('mmn art')) return kChannelLogos['mmn art'];
  if (cleaned.contains('mmn action')) return kChannelLogos['mmn action'];
  if (cleaned.contains('mmn quran')) return kChannelLogos['mmn quran'];
  if (cleaned.contains('mmn sport')) return kChannelLogos['mmn sport'];
  if (cleaned.contains('afarin')) return kChannelLogos['afarin tv'];
  if (cleaned.contains('kurdistan tv')) return kChannelLogos['kurdistan tv hd'];
  if (cleaned.contains('shar tv')) return kChannelLogos['shar tv hd'];
  if (cleaned.contains('avar tv')) return kChannelLogos['avar tv hd'];
  if (cleaned.contains('welat')) return kChannelLogos['welat tv hd'];
  if (cleaned.contains('bask')) return kChannelLogos['bask tv hd'];
  if (cleaned.contains('euro kurd')) return kChannelLogos['euro kurd tv'];
  if (cleaned.contains('gk+')) return kChannelLogos['gk+ tv hd'];
  if (cleaned.contains('peshang')) return kChannelLogos['peshang tv hd'];
  if (cleaned.contains('red tv')) return kChannelLogos['red tv hd'];
  if (cleaned.contains('kurd7') || cleaned.contains('kurd 7')) {
    return kChannelLogos['kurd 7 tv hd'];
  }
  if (cleaned.contains('homzhyar')) return kChannelLogos['homzhyar tv hd'];
  if (cleaned.contains('gewher kids')) return kChannelLogos['gewher kids'];
  if (cleaned.contains('gewher sport')) return kChannelLogos['gewher sport'];
  if (cleaned.contains('gewher')) return kChannelLogos['gewher tv hd'];
  if (cleaned.contains('waar')) return kChannelLogos['waar tv hd'];
  if (cleaned.contains('ava family')) return kChannelLogos['ava family tv'];
  if (cleaned.contains('khak')) return kChannelLogos['khak tv hd'];
  if (cleaned.contains('payam')) return kChannelLogos['payam tv hd'];
  if (cleaned.contains('4kurd')) return kChannelLogos['4kurd tv hd'];
  if (cleaned.contains('cira')) return kChannelLogos['cira tv hd'];
  if (cleaned.contains('jin tv')) return kChannelLogos['jin tv hd'];
  if (cleaned.contains('kurd channel')) return kChannelLogos['kurd channel'];
  if (cleaned.contains('shna')) return kChannelLogos['shna tv hd'];
  if (cleaned.contains('mix')) return kChannelLogos['mix kurdi tv'];
  if (cleaned.contains('naqshi')) return kChannelLogos['naqshi media'];
  if (cleaned.contains('rehber')) return kChannelLogos['rehber tv'];
  if (cleaned.contains('soran')) return kChannelLogos['soran tv'];
  if (cleaned.contains('sada')) return kChannelLogos['sada tv hd'];
  if (cleaned.contains('barin movies')) return kChannelLogos['barin movies'];
  if (cleaned.contains('barin family')) return kChannelLogos['barin family'];
  if (cleaned.contains('zhin')) return kChannelLogos['zhin tv film'];
  if (cleaned.contains('zarok kurmanji')) return kChannelLogos['zarok kurmanji'];
  if (cleaned.contains('zarok')) return kChannelLogos['zarok'];
  if (cleaned.contains('kidco')) return kChannelLogos['kidco'];
  if (cleaned.contains('zoomoo')) return kChannelLogos['zoomoo'];
  if (cleaned.contains('tom and jerry')) return kChannelLogos['toom and jerry'];
  if (cleaned.contains('ryan')) return kChannelLogos['ryan and freinds'];
  if (cleaned.contains('abc kids')) return kChannelLogos['abc kids'];
  if (cleaned.contains('baby shark')) return kChannelLogos['baby shark'];
  if (cleaned.contains('maraya kids')) return kChannelLogos['maraya kids'];
  if (cleaned.contains('bangawaz')) return kChannelLogos['bangawaz tv hd'];
  if (cleaned.contains('academy amozhgari')) {
    return kChannelLogos['academy amojgari'];
  }
  if (cleaned.contains('amozhgari')) return kChannelLogos['amojgari'];
  if (cleaned.contains('eman')) return kChannelLogos['eman tv hd'];
  if (cleaned.contains('farmooda')) return kChannelLogos['farmooda tv'];
  if (cleaned.contains('walla quran')) return kChannelLogos['walla quran'];
  if (cleaned.contains('imk quran')) return kChannelLogos['imk quran tv'];
  if (cleaned.contains('imk')) return kChannelLogos['imk tv hd'];
  if (cleaned.contains('spi quran')) return kChannelLogos['spi tv quran'];
  if (cleaned.contains('ashti quran')) return kChannelLogos['ashti quran'];
  if (cleaned.contains('mihrab fm')) return kChannelLogos['mihrab fm hd'];
  if (cleaned.contains('mihrab')) return kChannelLogos['mihrab tv hd'];
  if (cleaned.contains('soz quran')) return kChannelLogos['soz tv quran'];
  if (cleaned.contains('soz tv')) return kChannelLogos['soz tv'];
  if (cleaned.contains('rawshan')) return kChannelLogos['rawshan'];
  if (cleaned.contains('saudi quran')) return kChannelLogos['saudi quran'];
  if (cleaned.contains('saudi sunnah')) return kChannelLogos['saudi sunnah'];
  if (cleaned.contains('makkah')) return kChannelLogos['makka tv live'];
  if (cleaned.contains('ksa quran')) return kChannelLogos['ksa quran radio'];
  if (cleaned.contains('qatar tv 2')) return kChannelLogos['qatar tv 2'];
  if (cleaned.contains('qatar tv')) return kChannelLogos['qatar tv'];
  if (cleaned.contains('watan')) return kChannelLogos['watan tv hd'];
  if (cleaned.contains('zagros')) return kChannelLogos['zagros tv'];
  if (cleaned.contains('alghad')) return kChannelLogos['alghad'];
  if (cleaned.contains('al arabia')) return kChannelLogos['al arabia news'];
  if (cleaned.contains('parwardayi slemani')) {
    return kChannelLogos['perwerdayi slemani'];
  }
  if (cleaned.contains('parwardayi duhok')) {
    return kChannelLogos['perwerdayi duhok'];
  }
  if (cleaned.contains('bbc earth')) return kChannelLogos['bbc earth'];
  if (cleaned.contains('spacetoon')) return kChannelLogos['spacetoon'];
  if (cleaned.contains('trt news')) return kChannelLogos['trt news'];
  if (cleaned.contains('trt music')) return kChannelLogos['trt music'];
  if (cleaned.contains('trt kurdi')) return kChannelLogos['trt kurdi'];
  if (cleaned.contains('trt arabic')) return kChannelLogos['trt arabic'];
  if (cleaned.contains('trt 1')) return kChannelLogos['trt 1'];
  if (cleaned.contains('sky news')) return kChannelLogos['sky news'];
  if (cleaned.contains('action hollywood')) {
    return kChannelLogos['action hollywood'];
  }
  if (cleaned.contains('cnn')) return kChannelLogos['cnn tv'];
  if (cleaned.contains('netflix')) return kChannelLogos['netflix all'];
  if (cleaned.contains('iraqia kurdish')) return kChannelLogos['iraqia kurdish'];
  if (cleaned.contains('iraqia news')) return kChannelLogos['iraqia news'];
  if (cleaned.contains('iraqia sport')) return kChannelLogos['iraqia sport'];
  if (cleaned.contains('peshmarga')) return kChannelLogos['peshmarga'];
  if (cleaned.contains('diglah')) return kChannelLogos['diglah'];
  if (cleaned.contains('befrin')) return kChannelLogos['befrin'];
  if (cleaned.contains('atv')) return kChannelLogos['atv tv'];
  if (cleaned.contains('biner')) return kChannelLogos['biner tv hd'];
  if (cleaned.contains('alhadath')) return kChannelLogos['alhadath'];
  if (cleaned.contains('mrbean')) return kChannelLogos['mrbean'];
  if (cleaned.contains('iraq 24')) return kChannelLogos['iraq 24 tv'];
  if (cleaned.contains('znar kids')) return kChannelLogos['znar kids'];
  if (cleaned.contains('ufc')) return kChannelLogos['ufc tv'];
  if (cleaned.contains('dazn 1')) return kChannelLogos['dazn 1'];
  if (cleaned.contains('dazn 2')) return kChannelLogos['dazn 2'];
  if (cleaned.contains('dazn 3')) return kChannelLogos['dazn 3'];
  if (cleaned.contains('dazn 4')) return kChannelLogos['dazn 4'];
  if (cleaned.contains('nature time')) return kChannelLogos['nature time tv'];
  if (cleaned.contains('kurdmax music')) return kChannelLogos['kurdmax music'];
  if (cleaned.contains('kurdmax pepule')) {
    return kChannelLogos['kurdmax pepule'];
  }
  if (cleaned.contains('kurdmax')) return kChannelLogos['kurdmax tv'];
  if (cleaned.contains('jazzira tv hd 2')) return kChannelLogos['jazira tv 2'];
  if (cleaned.contains('jazzira tv hd')) return kChannelLogos['jazira tv'];
  if (cleaned.contains('stv oremar')) return kChannelLogos['stv oremar'];
  if (cleaned.contains('bahrain sports 1')) {
    return kChannelLogos['bahrain sport 1'];
  }
  if (cleaned.contains('bahrain sports 2')) {
    return kChannelLogos['bahrain sport 2'];
  }
  if (cleaned.contains('bahrain international')) {
    return kChannelLogos['bahrain international'];
  }
  if (cleaned.contains('bahrain quran')) return kChannelLogos['bahrain quran'];
  if (cleaned.contains('bahrain tv')) return kChannelLogos['bahrain tv'];

  return null;
}

class ChannelModel {
  final String id;
  final String name;
  final String category;
  final List<String> streamUrls;

  const ChannelModel({
    required this.id,
    required this.name,
    required this.category,
    required this.streamUrls,
  });

  String? get logoUrl => resolveChannelLogo(name);
}

final List<ChannelModel> kChannels = [
  const ChannelModel(
    id: 'ku_rudaw_tv',
    name: 'KU | RUDAW TV',
    category: 'News',
    streamUrls: ['https://live.rudaw.net/hls/rudaw-tv/master.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_ava_media_tv',
    name: 'KU | AVA MEDIA TV',
    category: 'Kurdish',
    streamUrls: [
      'https://hlspackager.akamaized.net/live/DB/AVA_TV/HLS/AVA_TV.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_kurdistan_24_tv',
    name: 'KU | KURDISTAN 24 TV',
    category: 'News',
    streamUrls: ['https://hlspackager.akamaized.net/live/DB/K24/HLS/K24.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_speda_tv_hd',
    name: 'KU | SPEDA TV HD',
    category: 'Kurdish',
    streamUrls: ['https://www.speda5.site/upload/images/spedahd.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_gali_kurdistan_tv',
    name: 'KU | GALI KURDISTAN TV',
    category: 'Kurdish',
    streamUrls: [
      'https://live.host247.net/gk/gksat/chunklist_w1879482920.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_kurdsat_news_tv',
    name: 'KU | KURDSAT NEWS TV',
    category: 'News',
    streamUrls: [
      'https://hlspackager.akamaized.net/live/DB/KURDSAT_NEWS/HLS/KURDSAT_NEWS.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_nuce_tv',
    name: 'KU | NUÇÊ TV',
    category: 'Kurdish',
    streamUrls: ['https://hlspackager.akamaized.net/live/DB/NU_TV/HLS/NU_TV.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_nrt_tv_hd',
    name: 'KU | NRT TV HD',
    category: 'News',
    streamUrls: [
      'https://hlspackager.akamaized.net/live/DB/NRT_HD/HLS/NRT_HD-avc1_2500000=10002,mp4a_128000=20000.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_channel_8',
    name: 'KU | CHANNEL 8',
    category: 'News',
    streamUrls: ['https://live.channel8.com/Channel8-Kurdish/index.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_mmn_news_tv',
    name: 'KU | MMN NEWS TV',
    category: 'News',
    streamUrls: ['http://mmn.mypsx.net:1935/live/mmnhdnews/playlist.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_afarin_tv_hd',
    name: 'KU | AFARIN TV HD',
    category: 'Kurdish',
    streamUrls: [
      'https://65f16f0fdfc51.streamlock.net/afarinTV/livestream/chunklist_w187911945.m3u8',
      'http://25.mhpro1.xyz/live/zee00457/98063c219806/4591.ts',
    ],
  ),
  const ChannelModel(
    id: 'ku_kurdistan_tv_hd',
    name: 'KU | KURDISTAN TV HD',
    category: 'Kurdish',
    streamUrls: [
      'https://5a3ed7a72ed4b.streamlock.net/live/SMIL:myStream.smil/playlist.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_shar_tv_hd',
    name: 'KU | SHAR TV HD',
    category: 'Kurdish',
    streamUrls: ['http://avrstream.com:1935/live/SHARTV/playlist.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_avar_tv_hd',
    name: 'KU | AVAR TV HD',
    category: 'Kurdish',
    streamUrls: ['https://avr.host247.net/live/AvarTv/playlist.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_kurdsat_tv_hd',
    name: 'KU | KURDSAT TV HD',
    category: 'Kurdish',
    streamUrls: [
      'https://hlspackager.akamaized.net/live/DB/KURDSAT_HD/HLS/KURDSAT_HD.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_welat_tv_hd',
    name: 'KU | WELAT TV HD',
    category: 'Kurdish',
    streamUrls: ['https://stream.badinan.xyz/welat/tv/playlist.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_bask_tv_hd',
    name: 'KU | BASK TV HD',
    category: 'Kurdish',
    streamUrls: ['http://baskhd.ddns.net:40/live/baskhd/playlist.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_euro_kurd_tv',
    name: 'KU | EURO KURD TV',
    category: 'Kurdish',
    streamUrls: ['http://baskhd.ddns.net:40/live/Eurokurd/index.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_gk_plus_tv_hd',
    name: 'KU | GK+ TV HD',
    category: 'Kurdish',
    streamUrls: ['https://live.host247.net/gk/gkplus/playlist.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_peshang_tv_hd',
    name: 'KU | PESHANG TV HD',
    category: 'Kurdish',
    streamUrls: ['https://stream.forcaroo.com/stream/hls/desktop.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_red_tv_hd',
    name: 'KU | RED TV HD',
    category: 'Kurdish',
    streamUrls: ['http://avrstream.com:1935/live/REDTV/playlist.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_kurd7_tv_hd',
    name: 'KU | KURD7 TV HD',
    category: 'Kurdish',
    streamUrls: ['http://avrstream.com:1935/live/Kurd7HD/playlist.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_homzhyar_tv_hd',
    name: 'KU | HOMZHYAR TV HD',
    category: 'Kurdish',
    streamUrls: ['http://avrstream.com:1935/live/HormzyarHD/playlist.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_gewher_tv_hd',
    name: 'KU | GEWHER TV HD',
    category: 'Kurdish',
    streamUrls: ['https://cdn.karwan.tv/gewher-tv/index.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_waar_tv_hd',
    name: 'KU | WAAR TV HD',
    category: 'Kurdish',
    streamUrls: [
      'https://live.kwikmotion.com/waarmedialive/waarmedia.smil/playlist.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_ava_family_tv',
    name: 'KU | AVA FAMILY TV',
    category: 'Kurdish',
    streamUrls: ['https://familyhls.avatv.live/hls/stream.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_khak_tv_hd',
    name: 'KU | KHAK TV HD',
    category: 'Kurdish',
    streamUrls: [
      'http://bblserver.ddns.net:1935/stream/khakhd/tracks-v1a1/mono.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_payam_tv_hd',
    name: 'KU | PAYAM TV HD',
    category: 'Kurdish',
    streamUrls: [
      'https://media2.streambrothers.com:1936/8218/8218/playlist.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_4kurd_tv_hd',
    name: 'KU | 4KURD TV HD',
    category: 'Kurdish',
    streamUrls: ['https://4kuhls.persiana.live/hls/stream.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_can_tv_hd',
    name: 'KU | CAN TV HD',
    category: 'Kurdish',
    streamUrls: ['https://livetv.canbroadcast.com:7443/canlican/tv.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_cira_tv_hd',
    name: 'KU | CIRA TV HD',
    category: 'Kurdish',
    streamUrls: [
      'https://hlspackager.akamaized.net/live/DB/CIRA_TV/HLS/CIRA_TV.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_jin_tv_hd',
    name: 'KU | JIN TV HD',
    category: 'Kurdish',
    streamUrls: ['https://live.jintv.org/medialive/jintv.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_kurd_channel_tv',
    name: 'KU | KURD CHANNEL TV',
    category: 'Kurdish',
    streamUrls: ['https://kurdchhls.wns.live/hls/stream.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_mmn_documentary_tv',
    name: 'KU | MMN DOCUMENTARY TV',
    category: 'Documentary & Edu',
    streamUrls: [
      'http://mmn.mypsx.net:1935/live/mmnhddocumentary/playlist.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_shna_tv_hd',
    name: 'KU | SHNA TV HD',
    category: 'Kurdish',
    streamUrls: ['http://shnatv.ddns.net:1935/live/shnatv/playlist.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_mix_tv_hd',
    name: 'KU | MIX TV HD',
    category: 'Kurdish',
    streamUrls: ['http://avrstream.com:1935/live/Mix-kurdy/playlist.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_naqshi_media_tv',
    name: 'KU | NAQSHI MEDIA TV',
    category: 'Kurdish',
    streamUrls: ['http://naqshi-media.com:1935/live/NaqshiMedia/playlist.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_rehber_tv_hd',
    name: 'KU | REHBER TV HD',
    category: 'Kurdish',
    streamUrls: ['https://cdn4.yayin.com.tr/rehbertv/tracks-v1a1/mono.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_soran_entertaiment_tv',
    name: 'KU | SORAN ENTERTAIMENT TV',
    category: 'Kurdish',
    streamUrls: [
      'http://avrstream.com:1935/live/SoranEntertainment/playlist.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_baha_tv_hd',
    name: 'KU | BAHA TV HD',
    category: 'Kurdish',
    streamUrls: ['http://baskhd.ddns.net:40/live/baskhd/yusfstore.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_sada_tv_hd',
    name: 'KU | SADA TV HD',
    category: 'Kurdish',
    streamUrls: ['http://sada-hd.ddns.net:40/live/sadatv/index.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_barin_movies_tv',
    name: 'KU | BARIN MOVIES TV',
    category: 'Movies & Series',
    streamUrls: ['https://cdn.karwan.tv/barin-movies/index.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_barin_family_tv',
    name: 'KU | BARIN FAMILY TV',
    category: 'Movies & Series',
    streamUrls: ['http://baskhd.ddns.net:40/live/BarinfamilyHD/mono.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_new_family_tv',
    name: 'KU | NEW FAMILY TV',
    category: 'Movies & Series',
    streamUrls: ['https://cdn.karwan.tv/bnar-family/index.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_new_movies_tv',
    name: 'KU | NEW MOVIES TV',
    category: 'Movies & Series',
    streamUrls: ['https://cdn.karwan.tv/bnar-movies/index.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_new_action_tv',
    name: 'KU | NEW ACTION TV',
    category: 'Movies & Series',
    streamUrls: ['https://cdn.karwan.tv/bnar-action/index.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_zhin_film_tv',
    name: 'KU | ZHIN FILM TV',
    category: 'Movies & Series',
    streamUrls: [
      'https://183.bozztv.com/giatv/giatv-zhintv/zhintv/playlist.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_mmn_art_tv',
    name: 'KU | MMN ART TV',
    category: 'Movies & Series',
    streamUrls: ['http://mmn.mypsx.net:1935/live/mmnhdmovies/playlist.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_mmn_action_tv',
    name: 'KU | MMN ACTION TV',
    category: 'Movies & Series',
    streamUrls: ['http://mmn.mypsx.net:1935/live/mmnhdaction/playlist.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_speda_drama_tv',
    name: 'KU | SPEDA DRAMA TV',
    category: 'Movies & Series',
    streamUrls: ['https://www.speda2.site/upload/images/spedadrama.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_zarok_tv_kurmanji',
    name: 'KU | ZAROK TV KURMANJI',
    category: 'Kids',
    streamUrls: ['https://zindikurmanci.zaroktv.com.tr/hls/stream.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_zarok_tv_hd',
    name: 'KU | ZAROK TV HD',
    category: 'Kids',
    streamUrls: ['https://zindisorani.zaroktv.com.tr/hls/0/stream.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_gewher_kids_tv',
    name: 'KU | GEWHER KIDS TV',
    category: 'Kids',
    streamUrls: ['https://cdn.karwan.tv/gewher-kids/index.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_kidco_tv_hd',
    name: 'KU | KIDCO TV HD',
    category: 'Kids',
    streamUrls: ['http://avrstream.com:1935/live/kidcohd/playlist.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_zoomoo_tv_hd',
    name: 'KU | ZOOMOO TV HD',
    category: 'Kids',
    streamUrls: ['https://zoomoo-samsungau.amagi.tv/playlist.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_tom_and_jerry_tv',
    name: 'KU | TOM AND JERRY TV',
    category: 'Kids',
    streamUrls: [
      'https://live20.bozztv.com/giatvplayout7/giatv-208314/playlist.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_ryan_and_freinds_tv',
    name: 'KU | RYAN AND FREINDS TV',
    category: 'Kids',
    streamUrls: ['https://ryanandfriends-samsungau.amagi.tv/playlist.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_abc_kids_tv',
    name: 'KU | ABC KIDS TV',
    category: 'Kids',
    streamUrls: ['https://c.mjh.nz/abc-kids.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_baby_shark_tv',
    name: 'KU | BABY SHARK TV',
    category: 'Kids',
    streamUrls: [
      'https://c0c65b821b3542c3a4dca92702f59944.mediatailor.us-east-1.amazonaws.com/v1/master/04fd913bb278d8775298c26fdca9d9841f37601f/RakutenTV-eu_BabySharkTV/playlist.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_maraya_kids_tv',
    name: 'KU | MARAYA KIDS TV',
    category: 'Kids',
    streamUrls: [
      'https://live.kwikmotion.com/smckidslive/tjkids1.smil/smckidspublish/tjkids1_source/chunks.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_bangawaz_tv_hd',
    name: 'KU | BANGAWAZ TV HD',
    category: 'Islam',
    streamUrls: [
      'http://m3u.drm-26.com:80/live/Mkdtv1_061261/4STJysUc/129958.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_amozhgari_tv_hd',
    name: 'KU | AMOZHGARI TV HD',
    category: 'Islam',
    streamUrls: ['https://app-live.org/live/3268334b/index.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_academy_amozhgari_tv',
    name: 'KU | ACADEMY AMOZHGARI TV',
    category: 'Islam',
    streamUrls: ['https://app-live.org/live/a267c1b3/index.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_eman_tv_hd',
    name: 'KU | EMAN TV HD',
    category: 'Islam',
    streamUrls: ['https://avr.host247.net/live/emantv/playlist.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_farmooda_tv_hd',
    name: 'KU | FARMOODA TV HD',
    category: 'Islam',
    streamUrls: ['https://avr.host247.net/live/FarmodaTV/playlist.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_walla_quran_tv',
    name: 'KU | WALLA QURAN TV',
    category: 'Islam',
    streamUrls: ['http://cdn.karwan.tv/WALAQURAN/index.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_imk_tv_hd',
    name: 'KU | IMK TV HD',
    category: 'Islam',
    streamUrls: ['http://imkhd.ddns.net:1935/live/imkhd/playlist.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_imk_quran_tv',
    name: 'KU | IMK QURAN TV',
    category: 'Islam',
    streamUrls: ['http://avrstream.com:1935/live/IMKQURANHD/playlist.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_spi_quran_tv',
    name: 'KU | SPI QURAN TV',
    category: 'Islam',
    streamUrls: [
      'https://183.bozztv.com/giatv/giatv-spi_quran_hd/spi_quran_hd/playlist.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_mmn_quran_tv',
    name: 'KU | MMN QURAN TV',
    category: 'Islam',
    streamUrls: ['http://mmn.mypsx.net:1935/live/mmnhdquran/playlist.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_ashti_quran_tv',
    name: 'KU | ASHTI QURAN TV',
    category: 'Islam',
    streamUrls: ['http://avrstream.com:1935/live/AshtiTV/playlist.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_mihrab_tv_hd',
    name: 'KU | MIHRAB TV HD',
    category: 'Islam',
    streamUrls: ['http://baskhd.ddns.net:40/live/MihrabTV/playlist.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_mihrab_fm_hd',
    name: 'KU | MIHRAB FM HD',
    category: 'Islam',
    streamUrls: ['http://bblserver.ddns.net:1935/live/mihrabfm/playlist.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_soz_quran_tv',
    name: 'KU | SOZ QURAN TV',
    category: 'Islam',
    streamUrls: [
      'http://live20.bozztv.com/giatv/giatv-sozquran/sozquran/chunks.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_soz_tv_hd',
    name: 'KU | SOZ TV HD',
    category: 'Islam',
    streamUrls: [
      'https://live20.bozztv.com/giatv/giatv-sozetv/sozetv/chunks.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_rawshan_tv_hd',
    name: 'KU | RAWSHAN TV HD',
    category: 'Islam',
    streamUrls: ['http://rawshan.ddns.net:1935/live/rawshantv/playlist.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_saudi_quran_tv',
    name: 'KU | SAUDI QURAN TV',
    category: 'Islam',
    streamUrls: [
      'http://25.mhpro1.xyz/live/zee00457/98063c219806/3880.ts',
      'https://win.holol.com/live/quran/playlist.m3u8',
    ],
  ),
  const ChannelModel(
    id: 'ku_saudi_sunnah_tv',
    name: 'KU | SAUDI SUNNAH TV',
    category: 'Islam',
    streamUrls: [
      'http://25.mhpro1.xyz/live/zee00457/98063c219806/3591.ts',
      'https://win.holol.com/live/sunnah/playlist.m3u8',
    ],
  ),
  const ChannelModel(
    id: 'ku_makkah_tv',
    name: 'KU | makkah tv',
    category: 'Islam',
    streamUrls: [
      'https://media2.streambrothers.com:1936/8122/8122/playlist.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_ksa_quran_radio',
    name: 'KU | KSA QURAN RADIO',
    category: 'Islam',
    streamUrls: [
      'https://live.kwikmotion.com/sbrksaquranradiolive/srpksaquranradio/playlist.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_gewher_sport_tv',
    name: 'KU | GEWHER SPORT TV',
    category: 'Sports',
    streamUrls: ['https://cdn.karwan.tv/gewher-sport/index.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_mmn_sport_tv',
    name: 'KU | MMN SPORT TV',
    category: 'Sports',
    streamUrls: ['http://mmn.mypsx.net:1935/live/mmnhdsport/playlist.m3u8'],
  ),
  const ChannelModel(
    id: 'ar_qatar_tv_hd',
    name: 'AR | QATAR TV HD',
    category: 'International',
    streamUrls: [
      'https://qatartv.akamaized.net/hls/live/20000609/qtv1/master.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ar_qatar_tv_2',
    name: 'AR | QATAR TV 2',
    category: 'International',
    streamUrls: [
      'https://qatartv.akamaized.net/hls/live/20000611/qtv2/master.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ar_watan_tv_hd',
    name: 'AR | WATAN TV HD',
    category: 'International',
    streamUrls: [
      'https://rp.tactivemedia.com/watantv_source/live/playlist.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ar_zagros_24_tv_hd',
    name: 'AR | ZAGROS 24 TV HD',
    category: 'News',
    streamUrls: [
      'https://hlspackager.akamaized.net/live/DB/ZAGROS_24/HLS/ZAGROS_24.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ar_alghad_tv_hd',
    name: 'AR | ALGHAD TV HD',
    category: 'News',
    streamUrls: ['https://eazyvwqssi.erbvr.com/alghadtv/alghadtv.m3u8'],
  ),
  const ChannelModel(
    id: 'ar_al_arabia_news',
    name: 'AR | AL ARABIA NEWS',
    category: 'News',
    streamUrls: [
      'https://live.kwikmotion.com/alaraby1live/alaraby_abr/playlist.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_parwardayi_slemani_tv',
    name: 'KU | PARWARDAYI SLEMANI TV',
    category: 'Documentary & Edu',
    streamUrls: [
      'https://183.bozztv.com/giatv/giatv-parwardasuli/parwardasuli/playlist.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_parwardayi_duhok_tv',
    name: 'KU | PARWARDAYI DUHOK TV',
    category: 'Documentary & Edu',
    streamUrls: ['http://25.mhpro1.xyz/live/zee00457/98063c219806/212763.ts'],
  ),
  const ChannelModel(
    id: 'ar_bbc_earth_tv',
    name: 'AR | BBC EARTH TV',
    category: 'Documentary & Edu',
    streamUrls: [
      'https://amg00793-amg00793c6-xumo-us-2669.playouts.now.amagi.tv/BBCStudios-BBCEarthA-hls/playlist.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ar_spacetoon_tv_hd',
    name: 'AR | SPACETOON TV HD',
    category: 'Kids',
    streamUrls: [
      'https://live-uae-next.spacetoongo.com/ST_MENA_NEXT/hls/r9p2hjipmw2kl.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_trt_1_tv',
    name: 'KU | TRT 1 TV',
    category: 'International',
    streamUrls: ['https://tv-trt1.medya.trt.com.tr/master.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_trt_news_haber_tv',
    name: 'KU | TRT NEWS/HABER TV',
    category: 'News',
    streamUrls: ['https://tv-trthaber.medya.trt.com.tr/master.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_trt_music_tv',
    name: 'KU | TRT MUSIC TV',
    category: 'International',
    streamUrls: ['https://tv-trtmuzik.medya.trt.com.tr/master.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_trt_kurdi_tv',
    name: 'KU | TRT KURDI TV',
    category: 'Kurdish',
    streamUrls: ['https://tv-trtkurdi.medya.trt.com.tr/master.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_trt_arabic_tv',
    name: 'KU | TRT ARABIC TV',
    category: 'International',
    streamUrls: ['https://tv-trtarabi.medya.trt.com.tr/master.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_sky_news_tv',
    name: 'KU | SKY NEWS TV',
    category: 'News',
    streamUrls: ['https://stream.skynewsarabia.com/hls/sna.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_action_hollywood_tv',
    name: 'KU | ACTION HOLLYWOOD TV',
    category: 'Movies & Series',
    streamUrls: [
      'https://cdn-apse1-prod.tsv2.amagi.tv/linear/amg01076-lightningintern-actionhollywood-samsungnz/playlist.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_cnn_tv_hd',
    name: 'KU | CNN TV HD',
    category: 'News',
    streamUrls: [
      'https://turnerlive.warnermediacdn.com/hls/live/586495/cnngo/cnn_slate/VIDEO_0_3564000.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_netflix_action_hd',
    name: 'KU | NETFLIX ACTION HD',
    category: 'Movies & Series',
    streamUrls: [
      'http://vip2.sharkhost.xyz:80/live/9143315182/7352465335/487989.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_netflix_action_2_hd',
    name: 'KU | NETFLIX ACTION 2 HD',
    category: 'Movies & Series',
    streamUrls: [
      'http://vip2.sharkhost.xyz:80/live/9143315182/7352465335/487986.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_netflix_action_3_hd',
    name: 'KU | NETFLIX ACTION 3 HD',
    category: 'Movies & Series',
    streamUrls: [
      'http://vip2.sharkhost.xyz:80/live/9143315182/7352465335/487985.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_netflix_anime_hd',
    name: 'KU | NETFLIX ANIME HD',
    category: 'Movies & Series',
    streamUrls: [
      'http://vip2.sharkhost.xyz:80/live/9143315182/7352465335/488002.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_netflix_comedy_hd',
    name: 'KU | NETFLIX COMEDY HD',
    category: 'Movies & Series',
    streamUrls: [
      'http://vip2.sharkhost.xyz:80/live/9143315182/7352465335/487974.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_netflix_drama_1_hd',
    name: 'KU | NETFLIX DRAMA 1 HD',
    category: 'Movies & Series',
    streamUrls: [
      'http://vip2.sharkhost.xyz:80/live/9143315182/7352465335/487994.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_netflix_drama_2_hd',
    name: 'KU | NETFLIX DRAMA 2 HD',
    category: 'Movies & Series',
    streamUrls: [
      'http://vip2.sharkhost.xyz:80/live/9143315182/7352465335/487993.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_netflix_kids_hd',
    name: 'KU | NETFLIX KIDS HD',
    category: 'Kids',
    streamUrls: [
      'http://vip2.sharkhost.xyz:80/live/9143315182/7352465335/487967.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_iraqia_kurdish',
    name: 'KU | IRAQIA KURDISH',
    category: 'Kurdish',
    streamUrls: ['https://imn-live.esite-lab.com/hls/iraqia-kurdish.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_iraqia_news',
    name: 'KU | IRAQIA NEWS',
    category: 'News',
    streamUrls: ['https://imn-live.esite-lab.com/hls/iraqia-news.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_iraqia_sport',
    name: 'KU | IRAQIA SPORT',
    category: 'Sports',
    streamUrls: ['https://imn-live.esite-lab.com/hls/iraqia-sports-1.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_peshmarga_tv_hd',
    name: 'KU | PESHMARGA TV HD',
    category: 'Kurdish',
    streamUrls: [
      'https://live20.bozztv.com/giatv/giatv-Shawkat/peshmerge/playlist.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_diglah_tv_hd',
    name: 'KU | DIGLAH TV HD',
    category: 'International',
    streamUrls: ['https://ghaasiflu.online/Dijlah/index.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_befrin_tv_hd',
    name: 'KU | BEFRIN TV HD',
    category: 'Kurdish',
    streamUrls: ['https://cdn.karwan.tv/befrin-tv/index.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_atv_hd',
    name: 'KU | ATV HD',
    category: 'International',
    streamUrls: ['https://b.livev.xyz/aytv/tracks-v1a1/mono.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_show_tv_hd',
    name: 'KU | SHOW TV HD',
    category: 'International',
    streamUrls: ['https://b.livev.xyz/kanald/tracks-v1a1/mono.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_sunnah_deng',
    name: 'KU | SUNNAH DENG',
    category: 'Islam',
    streamUrls: [
      'https://live20.bozztv.com/akamaissh101/ssh101/oneplussunnattv/chunks.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_biner_tv_hd',
    name: 'KU | BINER TV HD',
    category: 'Kurdish',
    streamUrls: [
      'https://live20.bozztv.com/giatv/giatv-Shawkat/Biner_HD/chunks.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_alhadath_tv',
    name: 'KU | ALHADATH TV',
    category: 'News',
    streamUrls: [
      'https://live.alarabiya.net/alarabiapublish/alhadath.smil/alarabiapublish/alhadath_1080p/chunks.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_mrbean_tv_hd',
    name: 'KU | MRBEAN TV HD',
    category: 'Movies & Series',
    streamUrls: [
      'https://amg00627-amg00627c31-rakuten-fr-3991.playouts.now.amagi.tv/playlist/amg00627-banijayfast-mrbeanfrcc-rakutenfr/playlist.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_iraq_24_tv_hd',
    name: 'KU | IRAQ 24 TV HD',
    category: 'News',
    streamUrls: ['https://ghaasiflu.online/Iraq24/tracks-v1a1/mono.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_znar_kids_tv',
    name: 'KU | ZNAR KIDS TV',
    category: 'Kids',
    streamUrls: [
      'https://live20.bozztv.com/giatv/giatv-znarkids/znarkids/chunks.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_ufc_tv_hd',
    name: 'KU | UFC TV HD',
    category: 'Sports',
    streamUrls: [
      'https://linear-893.frequency.stream/dist/xumo/893/hls/master/playlist.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_dazn_1_tv_hd',
    name: 'KU | DAZN 1 TV HD',
    category: 'Sports',
    streamUrls: ['http://50.7.120.34:8080/DAZN1/tracks-v1a1/mono.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_dazn_2_tv_hd',
    name: 'KU | DAZN 2 TV HD',
    category: 'Sports',
    streamUrls: ['http://23.237.104.106:8080/DAZN_2/tracks-v1a1/mono.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_dazn_3_tv_hd',
    name: 'KU | DAZN 3 TV HD',
    category: 'Sports',
    streamUrls: ['http://23.237.104.106:8080/DAZN_3/tracks-v1a1/mono.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_dazn_4_tv_hd',
    name: 'KU | DAZN 4 TV HD',
    category: 'Sports',
    streamUrls: ['http://23.237.104.106:8080/DAZN_4/tracks-v1a1/mono.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_nature_time_tv',
    name: 'KU | NATURE TIME TV',
    category: 'Documentary & Edu',
    streamUrls: [
      'https://amg00090-blueantmedia-naturetime-samsungse-axgcn.amagi.tv/playlist/amg00090-blueantmedia-naturetime-samsungse/playlist.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_kurdmax_tv_hd',
    name: 'KU | KURDMAX TV HD',
    category: 'Kurdish',
    streamUrls: ['http://25.mhpro1.xyz/live/zee00457/98063c219806/212807.ts'],
  ),
  const ChannelModel(
    id: 'ku_kurdmax_music_tv',
    name: 'KU | KURDMAX MUSIC TV',
    category: 'Kurdish',
    streamUrls: ['http://25.mhpro1.xyz/live/zee00457/98063c219806/212806.ts'],
  ),
  const ChannelModel(
    id: 'ku_kurdmax_pepule_tv',
    name: 'KU | KURDMAX PEPULE TV',
    category: 'Kids',
    streamUrls: ['http://25.mhpro1.xyz/live/zee00457/98063c219806/212805.ts'],
  ),
  const ChannelModel(
    id: 'ku_jazzira_tv_hd',
    name: 'KU | JAZZIRA TV HD',
    category: 'News',
    streamUrls: ['https://live-hls-web-aja2-gcp.thehlive.com/AJA2/01.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_jazzira_tv_hd_2',
    name: 'KU | JAZZIRA TV HD 2',
    category: 'News',
    streamUrls: ['https://live-hls-apps-ajm2-fa.getaj.net/AJM2/01.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_stv_oremar_tv',
    name: 'KU | STV OREMAR TV',
    category: 'Kurdish',
    streamUrls: ['https://lbgo.bozztv.com/ssh101/live/stv-oremar/playlist.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_bahrain_sports_1',
    name: 'KU | Bahrain Sports 1',
    category: 'Sports',
    streamUrls: [
      'https://5c7b683162943.streamlock.net/live/sportsone/playlist.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_bahrain_sports_2',
    name: 'KU | Bahrain Sports 2',
    category: 'Sports',
    streamUrls: [
      'https://5c7b683162943.streamlock.net/live/bahrainsportstwo/playlist.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_bahrain_tv',
    name: 'KU | Bahrain TV',
    category: 'International',
    streamUrls: [
      'https://5c7b683162943.streamlock.net/live/bahraintvmain/playlist.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_bahrain_international',
    name: 'KU | Bahrain International',
    category: 'International',
    streamUrls: [
      'https://5c7b683162943.streamlock.net/live/bahraininternational/playlist.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_bahrain_quran',
    name: 'KU | Bahrain Quran',
    category: 'Islam',
    streamUrls: [
      'https://5c7b683162943.streamlock.net/live/bahrainquran/playlist.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_rania_tv_hd',
    name: 'KU | RANIA TV HD',
    category: 'Kurdish',
    streamUrls: [
      'https://ranyatv.avrstream.com/RanyaTV/tracks-v1a1/playlist.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_ranya_city_tv',
    name: 'KU | RANYA CITY TV',
    category: 'Kurdish',
    streamUrls: ['https://avr.host247.net/Ranya/RanyaCity/tracks-v1a1/mono.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_qellat_tv_hd',
    name: 'KU | QELLAT TV HD',
    category: 'Kurdish',
    streamUrls: ['http://213.32.255.86:1935/live/Qellat_tv/playlist.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_arabia_tv_hd',
    name: 'KU | ARABIA TV HD',
    category: 'News',
    streamUrls: [
      'https://live.alarabiya.net/alarabiapublish/alarabiya.smil/playlist.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_kelga_tv_hd',
    name: 'KU | KELGA TV HD',
    category: 'Kurdish',
    streamUrls: ['https://lbgo.bozztv.com/ssh101/live/Kelga/playlist.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_rashhed_tv_hd',
    name: 'KU | RASHHED TV HD',
    category: 'International',
    streamUrls: ['https://media1.livaat.com/static/AL-RASHEED-HD/playlist.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_zagros_tv_hd',
    name: 'KU | ZAGROS TV HD',
    category: 'Kurdish',
    streamUrls: [
      'https://hlspackager.akamaized.net/live/DB/ZAGROS_TV/HLS/ZAGROS_TV.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_3abn_kids_tv',
    name: 'KU | 3ABN KIDS TV',
    category: 'Kids',
    streamUrls: [
      'https://3abn.bozztv.com/3abn2/Kids_live/smil:Kids_live.smil/playlist.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_taha_kids_tv_hd',
    name: 'KU | TAHA KIDS TV HD',
    category: 'Kids',
    streamUrls: ['https://stream.starmenajo.com/hls/app/live/ts:fhd.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_ld_nujen_tv',
    name: 'KU | LD NUJEN TV',
    category: 'Kurdish',
    streamUrls: [
      'http://stap2025.me:8080/live/nsbp46qijx/ukbyu5668f/312666.m3u8',
      'http://25.mhpro1.xyz/live/zee00457/98063c219806/212795.ts',
    ],
  ),
  const ChannelModel(
    id: 'ku_derin_tv_hd',
    name: 'KU | DERIN TV HD',
    category: 'Kurdish',
    streamUrls: ['http://baskhd.ddns.net:40/live/Derin/playlist.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_bbc_news_tv',
    name: 'KU | BBC NEWS TV',
    category: 'News',
    streamUrls: [
      'https://vs-hls-push-ww-live.akamaized.net/x=4/i=urn:bbc:pips:service:bbc_news_channel_hd/t=3840/v=pv14/b=5070016/main.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_ld_sport_1_tv',
    name: 'KU | LD SPORT 1 TV',
    category: 'Sports',
    streamUrls: [
      'http://m3u.drm-26.com/live/Mkdtv1_061261/4STJysUc/280502.m3u8',
      'http://27966691.tvway.pro/live/Q52F93A8/54122821/526629.ts',
    ],
  ),
  const ChannelModel(
    id: 'ku_nrt_sport_tv',
    name: 'KU | NRT SPORT TV',
    category: 'Sports',
    streamUrls: [
      'http://m3u.drm-26.com/live/Mkdtv1_061261/4STJysUc/280437.m3u8',
      'http://25.mhpro1.xyz/live/zee00457/98063c219806/212765.ts',
      'http://s21tv.co:2082/live/893963693051/bHksg68fWnri8/807709.ts',
    ],
  ),
  const ChannelModel(
    id: 'ku_aso_sport_tv',
    name: 'KU | ASO SPORT TV',
    category: 'Sports',
    streamUrls: [
      'http://m3u.drm-26.com/live/Mkdtv1_061261/4STJysUc/456256.m3u8',
      'http://mytop2020.life:2095/live/893963693051/bHksg68fWnri8/807597.ts',
    ],
  ),
  const ChannelModel(
    id: 'ku_duhok_sport_tv',
    name: 'KU | DUHOK SPORT TV',
    category: 'Sports',
    streamUrls: [
      'http://m3u.drm-26.com/live/Mkdtv1_061261/4STJysUc/689913.m3u8',
      'http://mytop2020.life:2095/live/893963693051/bHksg68fWnri8/807625.ts',
    ],
  ),
  const ChannelModel(
    id: 'ku_dasinya_sport_tv',
    name: 'KU | DASINYA SPORT TV',
    category: 'Sports',
    streamUrls: [
      'http://m3u.drm-26.com/live/Mkdtv1_061261/4STJysUc/689911.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_zaxo_sport_tv',
    name: 'KU | ZAXO SPORT TV',
    category: 'Sports',
    streamUrls: [
      'http://m3u.drm-26.com/live/Mkdtv1_061261/4STJysUc/280431.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_alwan_sport_1_tv',
    name: 'KU | ALWAN SPORT 1 TV',
    category: 'Sports',
    streamUrls: [
      'http://m3u.drm-26.com/live/Mkdtv1_061261/4STJysUc/1641618.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_alwan_sport_2_tv',
    name: 'KU | ALWAN SPORT 2 TV',
    category: 'Sports',
    streamUrls: [
      'http://m3u.drm-26.com:80/live/Mkdtv1_061261/4STJysUc/1641619.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_bein_sport_1_tv',
    name: 'KU | BEIN SPORT 1 TV',
    category: 'Sports',
    streamUrls: ['http://xtreamutv.org:80/live/pvVrD1gEuh/Wty1TYowId/110.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_bein_sport_2_tv',
    name: 'KU | BEIN SPORT 2 TV',
    category: 'Sports',
    streamUrls: ['http://xtreamutv.org:80/live/pvVrD1gEuh/Wty1TYowId/111.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_bein_sport_3_tv',
    name: 'KU | BEIN SPORT 3 TV',
    category: 'Sports',
    streamUrls: ['http://xtreamutv.org:80/live/pvVrD1gEuh/Wty1TYowId/112.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_bein_sport_4_tv',
    name: 'KU | BEIN SPORT 4 TV',
    category: 'Sports',
    streamUrls: ['http://xtreamutv.org:80/live/pvVrD1gEuh/Wty1TYowId/113.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_bein_sport_5_tv',
    name: 'KU | BEIN SPORT 5 TV',
    category: 'Sports',
    streamUrls: ['http://xtreamutv.org:80/live/pvVrD1gEuh/Wty1TYowId/114.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_duhok_tv_hd',
    name: 'KU | DUHOK TV HD',
    category: 'Kurdish',
    streamUrls: [
      'http://m3u.drm-26.com:80/live/Mkdtv1_061261/4STJysUc/129835.m3u8',
      'http://familyku.me:2095/291142475920/16275591516967bdb3a0578/19919',
      'http://25.mhpro1.xyz/live/zee00457/98063c219806/212837.ts',
    ],
  ),
  const ChannelModel(
    id: 'ku_kirkuk_tv_hd',
    name: 'KU | KIRKUK TV HD',
    category: 'Kurdish',
    streamUrls: [
      'http://m3u.drm-26.com:80/live/Mkdtv1_061261/4STJysUc/29289.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_asman_tv_hd',
    name: 'KU | ASMAN TV HD',
    category: 'Kurdish',
    streamUrls: [
      'http://m3u.drm-26.com:80/live/Mkdtv1_061261/4STJysUc/280455.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_nrt_4_tv_hd',
    name: 'KU | NRT 4 TV HD',
    category: 'Kurdish',
    streamUrls: [
      'http://m3u.drm-26.com:80/live/Mkdtv1_061261/4STJysUc/129975.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_mbc_1_tv_hd',
    name: 'KU | MBC 1 TV HD',
    category: 'Movies & Series',
    streamUrls: [
      'https://shd-gcp-live.edgenextcdn.net/live/bitmovin-mbc-1/15cf99af5de54063fdabfefe66adc075/index.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_mbc_2_tv_hd',
    name: 'KU | MBC 2 TV HD',
    category: 'Movies & Series',
    streamUrls: ['http://25.mhpro1.xyz/live/zee00457/98063c219806/168140.ts'],
  ),
  const ChannelModel(
    id: 'ku_mbc_3_tv_hd',
    name: 'KU | MBC 3 TV HD',
    category: 'Kids',
    streamUrls: ['http://25.mhpro1.xyz/live/zee00457/98063c219806/168088.ts'],
  ),
  const ChannelModel(
    id: 'ku_mbc_iraq_tv',
    name: 'KU | MBC IRAQ TV',
    category: 'Movies & Series',
    streamUrls: [
      'https://shd-gcp-live.edgenextcdn.net/live/bitmovin-mbc-iraq/e38c44b1b43474e1c39cb5b90203691e/index.m3u8',
      'http://25.mhpro1.xyz/live/zee00457/98063c219806/168134.ts',
    ],
  ),
  const ChannelModel(
    id: 'ku_mbc_masr_tv',
    name: 'KU | MBC MASR TV',
    category: 'Movies & Series',
    streamUrls: ['http://25.mhpro1.xyz/live/zee00457/98063c219806/2003.ts'],
  ),
  const ChannelModel(
    id: 'ku_zaxo_tv_hd',
    name: 'KU | ZAXO TV HD',
    category: 'Kurdish',
    streamUrls: [
      'http://m3u.drm-26.com:80/live/Mkdtv1_061261/4STJysUc/280432.m3u8',
      'http://iptvtree.net:8080/Javamicro/0481fbb702/300290',
      'http://25.mhpro1.xyz/live/zee00457/98063c219806/212730.ts',
    ],
  ),
  const ChannelModel(
    id: 'ku_xabir_tv_hd',
    name: 'KU | XABIR TV HD',
    category: 'Kurdish',
    streamUrls: [
      'http://m3u.drm-26.com:80/live/Mkdtv1_061261/4STJysUc/456279.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_tasawf_tv_hd',
    name: 'KU | TASAWF TV HD',
    category: 'Islam',
    streamUrls: [
      'http://m3u.drm-26.com:80/live/Mkdtv1_061261/4STJysUc/280441.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_qallam_tv_hd',
    name: 'KU | QALLAM TV HD',
    category: 'Kurdish',
    streamUrls: [
      'http://m3u.drm-26.com:80/live/Mkdtv1_061261/4STJysUc/312553.m3u8',
      'http://25.mhpro1.xyz/live/zee00457/98063c219806/212762.ts',
    ],
  ),
  const ChannelModel(
    id: 'ku_qallam_ayini_tv_hd',
    name: 'KU | QALLAM AYINI TV HD',
    category: 'Islam',
    streamUrls: [
      'http://m3u.drm-26.com:80/live/Mkdtv1_061261/4STJysUc/312672.m3u8',
      'http://25.mhpro1.xyz/live/zee00457/98063c219806/212761.ts',
    ],
  ),
  const ChannelModel(
    id: 'ku_qallam_kids_tv',
    name: 'KU | QALLAM KIDS TV',
    category: 'Kids',
    streamUrls: ['http://25.mhpro1.xyz/live/zee00457/98063c219806/212759.ts'],
  ),
  const ChannelModel(
    id: 'ku_nrt_2_tv_hd',
    name: 'KU | NRT 2 TV HD',
    category: 'Kurdish',
    streamUrls: [
      'http://m3u.drm-26.com:80/live/Mkdtv1_061261/4STJysUc/129977.m3u8',
      'http://25.mhpro1.xyz/live/zee00457/98063c219806/212769.ts',
    ],
  ),
  const ChannelModel(
    id: 'ku_kani_tv_hd',
    name: 'KU | KANI TV HD',
    category: 'Kurdish',
    streamUrls: [
      'http://m3u.drm-26.com:80/live/Mkdtv1_061261/4STJysUc/150570.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_dasinya_tv_hd',
    name: 'KU | DASINYA TV HD',
    category: 'Kurdish',
    streamUrls: [
      'http://m3u.drm-26.com:80/live/Mkdtv1_061261/4STJysUc/312579.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_minara_tv_hd',
    name: 'KU | MINARA TV HD',
    category: 'Islam',
    streamUrls: [
      'http://m3u.drm-26.com:80/live/Mkdtv1_061261/4STJysUc/129888.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_zed_tv_hd',
    name: 'KU | ZED TV HD',
    category: 'Kurdish',
    streamUrls: [
      'http://mytop2020.life:2095/live/893963693051/bHksg68fWnri8/807753.ts'
    ],
  ),
  const ChannelModel(
    id: 'ku_zed_plus_tv',
    name: 'KU | ZED PLUS TV',
    category: 'Kurdish',
    streamUrls: [
      'http://mytop2020.life:2095/live/893963693051/bHksg68fWnri8/807752.ts'
    ],
  ),
  const ChannelModel(
    id: 'ku_u2_tv',
    name: 'KU | U2 TV',
    category: 'Movies & Series',
    streamUrls: [
      'http://line.iptv-4k.cc/live/Tuankeane9/C430F4/1443631.ts'
    ],
  ),
  const ChannelModel(
    id: 'ku_newline_1_tv_hd',
    name: 'KU | NEWLINE 1 TV HD',
    category: 'Movies & Series',
    streamUrls: [
      'http://mytop2020.life:2095/live/893963693051/bHksg68fWnri8/807691.ts'
    ],
  ),
  const ChannelModel(
    id: 'ku_newline_2_tv_hd',
    name: 'KU | NEWLINE 2 TV HD',
    category: 'Movies & Series',
    streamUrls: ['http://25.mhpro1.xyz/live/zee00457/98063c219806/212782.ts'],
  ),
  const ChannelModel(
    id: 'ku_newline_movies_tv_hd',
    name: 'KU | NEWLINE MOVIES TV HD',
    category: 'Movies & Series',
    streamUrls: ['http://25.mhpro1.xyz/live/zee00457/98063c219806/212779.ts'],
  ),
  const ChannelModel(
    id: 'ku_newline_sport_tv_hd',
    name: 'KU | NEWLINE SPORT TV HD',
    category: 'Sports',
    streamUrls: ['http://25.mhpro1.xyz/live/zee00457/98063c219806/212777.ts'],
  ),
  const ChannelModel(
    id: 'ku_dasinya_kids_tv',
    name: 'KU | DASINYA KIDS TV',
    category: 'Kids',
    streamUrls: ['http://25.mhpro1.xyz/live/zee00457/98063c219806/212845.ts'],
  ),
  const ChannelModel(
    id: 'ku_delal_sport_tv',
    name: 'KU | DELAL SPORT TV',
    category: 'Sports',
    streamUrls: ['http://25.mhpro1.xyz/live/zee00457/98063c219806/212843.ts'],
  ),
  const ChannelModel(
    id: 'ku_nrt_3_tv_hd',
    name: 'KU | NRT 3 TV HD',
    category: 'Kurdish',
    streamUrls: ['http://25.mhpro1.xyz/live/zee00457/98063c219806/212768.ts'],
  ),
  const ChannelModel(
    id: 'ku_sima_tv_hd',
    name: 'KU | SIMA TV HD',
    category: 'Kurdish',
    streamUrls: ['http://25.mhpro1.xyz/live/zee00457/98063c219806/212743.ts'],
  ),
  const ChannelModel(
    id: 'ku_slemani_tv_hd',
    name: 'KU | SLEMANI TV HD',
    category: 'Kurdish',
    streamUrls: ['http://25.mhpro1.xyz/live/zee00457/98063c219806/212740.ts'],
  ),
  const ChannelModel(
    id: 'ku_u_tv_hewler',
    name: 'KU | U TV HEWLER',
    category: 'Kurdish',
    streamUrls: ['http://25.mhpro1.xyz/live/zee00457/98063c219806/212734.ts'],
  ),
  const ChannelModel(
    id: 'ku_see_sport_1',
    name: 'KU | SEE SPORT 1',
    category: 'Sports',
    streamUrls: ['http://25.mhpro1.xyz/live/zee00457/98063c219806/212729.ts'],
  ),
  const ChannelModel(
    id: 'ku_alkass_1_tv',
    name: 'KU | ALKASS 1 TV',
    category: 'Sports',
    streamUrls: ['http://25.mhpro1.xyz/live/zee00457/98063c219806/89778.ts'],
  ),
  const ChannelModel(
    id: 'ku_alkass_2_tv',
    name: 'KU | ALKASS 2 TV',
    category: 'Sports',
    streamUrls: ['http://25.mhpro1.xyz/live/zee00457/98063c219806/89779.ts'],
  ),
  const ChannelModel(
    id: 'ku_alkass_4_tv',
    name: 'KU | ALKASS 4 TV',
    category: 'Sports',
    streamUrls: ['http://25.mhpro1.xyz/live/zee00457/98063c219806/210262.ts'],
  ),
  const ChannelModel(
    id: 'ku_majd_kids_tv',
    name: 'KU | Majd KIDS TV',
    category: 'Kids',
    streamUrls: ['http://25.mhpro1.xyz/live/zee00457/98063c219806/4641.ts'],
  ),
  const ChannelModel(
    id: 'ku_bmc_tv_hd',
    name: 'KU | BMC TV HD',
    category: 'Kurdish',
    streamUrls: ['http://25.mhpro1.xyz/live/zee00457/98063c219806/212847.ts'],
  ),
  const ChannelModel(
    id: 'ku_dasinya_sport_tv_2',
    name: 'KU | DASINYA SPORT TV',
    category: 'Sports',
    streamUrls: ['http://25.mhpro1.xyz/live/zee00457/98063c219806/212844.ts'],
  ),
  const ChannelModel(
    id: 'ku_derwaza_music_tv',
    name: 'KU | DERWAZA MUSIC TV',
    category: 'Kurdish',
    streamUrls: ['http://25.mhpro1.xyz/live/zee00457/98063c219806/212841.ts'],
  ),
  const ChannelModel(
    id: 'ku_derwaza_tv_hd',
    name: 'KU | DERWAZA TV HD',
    category: 'Kurdish',
    streamUrls: ['http://25.mhpro1.xyz/live/zee00457/98063c219806/212840.ts'],
  ),
  const ChannelModel(
    id: 'ku_dimen_tv_hd',
    name: 'KU | DIMEN TV HD',
    category: 'Kurdish',
    streamUrls: ['http://25.mhpro1.xyz/live/zee00457/98063c219806/212839.ts'],
  ),
  const ChannelModel(
    id: 'ku_saudi_news_tv',
    name: 'KU | SAUDI NEWS TV',
    category: 'News',
    streamUrls: ['http://25.mhpro1.xyz/live/zee00457/98063c219806/3590.ts'],
  ),
  const ChannelModel(
    id: 'ku_dever_tv_hd',
    name: 'KU | DEVER TV HD',
    category: 'Kurdish',
    streamUrls: [
      'http://tomixe.in/live/SME3UM814GQ7761/425HJZJOaW/771668.ts'
    ],
  ),
  const ChannelModel(
    id: 'ku_biner_sport_tv',
    name: 'KU | BINER SPORT TV',
    category: 'Sports',
    streamUrls: [
      'https://183.giatvcdn.com/ssh101/ssh101/binertvzaxo/playlist.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_falcon_sport_tv',
    name: 'KU | FALCON SPORT TV',
    category: 'Sports',
    streamUrls: [
      'http://yusftsoreforver.ddns.net/live/ku/ku/unit/falcone_1/index.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_ava_sport',
    name: 'KU | AVA SPORT',
    category: 'Sports',
    streamUrls: [
      'http://yusftsoreforver.ddns.net/live/ku/ku/unit/Ava_Sport/index.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_baby_time_tv',
    name: 'KU | BABY TIME TV',
    category: 'Kids',
    streamUrls: ['http://178.134.1.158:8081/babytime/index.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_jazzira_document_tv',
    name: 'KU | JAZZIRA DOCUMENT TV',
    category: 'Documentary & Edu',
    streamUrls: ['https://live-hls-apps-ajd-v3-fa.getaj.net/AJD/index.m3u8'],
  ),
  const ChannelModel(
    id: 'ku_alsharq_tv_hd',
    name: 'KU | ALSHARQ TV HD',
    category: 'Documentary & Edu',
    streamUrls: [
      'https://svs.itworkscdn.net/asharqdocumentarylive/asharqdocumentary.smil/playlist_dvr.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_cgtn_document_tv',
    name: 'KU | CGTN DOCUMENT TV',
    category: 'Documentary & Edu',
    streamUrls: [
      'https://amg00405-rakutentv-cgtndocumentary-rakuten-0ql8j.amagi.tv/master.m3u8'
    ],
  ),
  const ChannelModel(
    id: 'ku_halabja_tv_hd',
    name: 'KU | HALABJA TV HD',
    category: 'Kurdish',
    streamUrls: ['http://halabjatv.ddns.net:40/live/halabjatv/playlist.m3u8'],
  ),
];

enum ScreenOrientationMode { auto, portrait, landscape }

class KurdistanIptvApp extends StatefulWidget {
  const KurdistanIptvApp({super.key});

  @override
  State<KurdistanIptvApp> createState() => _KurdistanIptvAppState();
}

class _KurdistanIptvAppState extends State<KurdistanIptvApp> {
  bool _autoFailoverServers = true;
  ScreenOrientationMode _defaultOrientation = ScreenOrientationMode.auto;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: kAppName,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0A1124),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF2563EB),
          secondary: Color(0xFFF5B700),
          surface: Color(0xFF121C36),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0E172E),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      home: MainShellScreen(
        autoFailoverServers: _autoFailoverServers,
        defaultOrientation: _defaultOrientation,
        onToggleAutoFailover: (val) => setState(() => _autoFailoverServers = val),
        onChangeDefaultOrientation: (mode) =>
            setState(() => _defaultOrientation = mode),
      ),
    );
  }
}

class MainShellScreen extends StatefulWidget {
  final bool autoFailoverServers;
  final ScreenOrientationMode defaultOrientation;
  final ValueChanged<bool> onToggleAutoFailover;
  final ValueChanged<ScreenOrientationMode> onChangeDefaultOrientation;

  const MainShellScreen({
    super.key,
    required this.autoFailoverServers,
    required this.defaultOrientation,
    required this.onToggleAutoFailover,
    required this.onChangeDefaultOrientation,
  });

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  int _navIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _navIndex == 0
          ? ChannelsHomeTab(
              autoFailoverServers: widget.autoFailoverServers,
              defaultOrientation: widget.defaultOrientation,
            )
          : SettingsTab(
              autoFailoverServers: widget.autoFailoverServers,
              defaultOrientation: widget.defaultOrientation,
              onToggleAutoFailover: widget.onToggleAutoFailover,
              onChangeDefaultOrientation: widget.onChangeDefaultOrientation,
            ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _navIndex,
        backgroundColor: const Color(0xFF0E172E),
        selectedItemColor: const Color(0xFF38BDF8),
        unselectedItemColor: Colors.white60,
        onTap: (index) => setState(() => _navIndex = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            label: 'سەرەکی',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_rounded),
            label: 'ڕێکخستن',
          ),
        ],
      ),
    );
  }
}

class ChannelsHomeTab extends StatefulWidget {
  final bool autoFailoverServers;
  final ScreenOrientationMode defaultOrientation;

  const ChannelsHomeTab({
    super.key,
    required this.autoFailoverServers,
    required this.defaultOrientation,
  });

  @override
  State<ChannelsHomeTab> createState() => _ChannelsHomeTabState();
}

class _ChannelsHomeTabState extends State<ChannelsHomeTab> {
  String _selectedCategory = 'All';
  String _searchQuery = '';

  final List> _categories = const [
    {'key': 'All', 'label': 'هەمی'},
    {'key': 'News', 'label': 'News'},
    {'key': 'Sports', 'label': 'Sports'},
    {'key': 'Kids', 'label': 'Kids'},
    {'key': 'Islam', 'label': 'Islam'},
    {'key': 'Kurdish', 'label': 'Kurdish'},
    {'key': 'Movies & Series', 'label': 'Movies & Series'},
    {'key': 'Documentary & Edu', 'label': 'Documentary & Edu'},
    {'key': 'International', 'label': 'International'},
  ];

  List<ChannelModel> get _filteredChannels {
    return kChannels.where((channel) {
      final matchesCategory =
          _selectedCategory == 'All' || channel.category == _selectedCategory;
      final matchesQuery = _searchQuery.trim().isEmpty ||
          channel.name.toLowerCase().contains(_searchQuery.trim().toLowerCase());
      return matchesCategory && matchesQuery;
    }).toList();
  }

  void _openChannel(ChannelModel channel) {
    if (channel.streamUrls.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('لینکێ پەخشێ ${channel.name} هێشتا نەهاتیە دانان'),
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => StrongLivePlayerScreen(
          channel: channel,
          autoFailover: widget.autoFailoverServers,
          initialOrientation: widget.defaultOrientation,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final channels = _filteredChannels;

    return SafeArea(
      child: Column(
        children: [
          Container(
            color: const Color(0xFF0E172E),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    kAppLogoUrl,
                    width: 36,
                    height: 36,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const Icon(
                      Icons.live_tv_rounded,
                      color: Color(0xFF38BDF8),
                      size: 32,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                const Text(
                  kAppName,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    letterSpacing: 0.4,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 8),
            child: TextField(
              onChanged: (value) => setState(() => _searchQuery = value),
              decoration: InputDecoration(
                hintText: 'لێگەڕان ل کەناڵان...',
                prefixIcon: const Icon(Icons.search, color: Colors.white60),
                filled: true,
                fillColor: const Color(0xFF121C36),
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          SizedBox(
            height: 42,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final cat = _categories[index];
                final key = cat['key']!;
                final label = cat['label']!;
                final isSelected = key == _selectedCategory;
                return ChoiceChip(
                  label: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (isSelected) ...[
                        const Icon(Icons.check, size: 15, color: Colors.white),
                        const SizedBox(width: 4),
                      ],
                      Text(
                        label,
                        style: TextStyle(
                          fontWeight:
                              isSelected ? FontWeight.bold : FontWeight.normal,
                          color: isSelected ? Colors.white : Colors.white70,
                        ),
                      ),
                    ],
                  ),
                  selected: isSelected,
                  selectedColor: const Color(0xFF2563EB),
                  backgroundColor: const Color(0xFF121C36),
                  side: BorderSide(
                    color: isSelected
                        ? const Color(0xFF38BDF8)
                        : Colors.white12,
                  ),
                  onSelected: (_) => setState(() => _selectedCategory = key),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: channels.isEmpty
                ? const Center(child: Text('هیچ کەناڵەک نەهاتە دیتن'))
                : GridView.builder(
                    padding: const EdgeInsets.all(12),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      childAspectRatio: 0.78,
                    ),
                    itemCount: channels.length,
                    itemBuilder: (context, index) {
                      final channel = channels[index];
                      return ChannelGridTile(
                        channel: channel,
                        onTap: () => _openChannel(channel),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class ChannelGridTile extends StatelessWidget {
  final ChannelModel channel;
  final VoidCallback onTap;

  const ChannelGridTile({
    super.key,
    required this.channel,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final serverCount = channel.streamUrls.length;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Ink(
        decoration: BoxDecoration(
          color: const Color(0xFF121C36),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: serverCount > 1
                ? const Color(0xFF38BDF8).withValues(alpha: 0.45)
                : Colors.white10,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            children: [
              Expanded(
                child: ChannelLogoBox(
                  logoUrl: channel.logoUrl,
                  channelName: channel.name,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                channel.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (serverCount > 1) ...[
                const SizedBox(height: 3),
                Text(
                  '$serverCount سێرڤەر',
                  style: const TextStyle(
                    fontSize: 10,
                    color: Color(0xFF38BDF8),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class ChannelLogoBox extends StatelessWidget {
  final String? logoUrl;
  final String channelName;

  const ChannelLogoBox({
    super.key,
    required this.logoUrl,
    required this.channelName,
  });

  @override
  Widget build(BuildContext context) {
    final url = logoUrl?.trim() ?? '';
    final isSvg = url.toLowerCase().endsWith('.svg');

    if (url.isEmpty || isSvg) {
      return _fallback();
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Container(
        color: Colors.black26,
        padding: const EdgeInsets.all(4),
        child: Image.network(
          url,
          fit: BoxFit.contain,
          width: double.infinity,
          height: double.infinity,
          loadingBuilder: (context, child, progress) {
            if (progress == null) return child;
            return const Center(
              child: SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            );
          },
          errorBuilder: (_, __, ___) => _fallback(),
        ),
      ),
    );
  }

  Widget _fallback() {
    String cleanLabel = channelName.trim();
    if (cleanLabel.toUpperCase().startsWith('KU |')) {
      cleanLabel = cleanLabel.substring(4).trim();
    } else if (cleanLabel.toUpperCase().startsWith('AR |')) {
      cleanLabel = cleanLabel.substring(4).trim();
    }
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1B284B),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
        child: Text(
          cleanLabel.isNotEmpty ? cleanLabel[0].toUpperCase() : 'TV',
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xFFF5B700),
          ),
        ),
      ),
    );
  }
}

class StrongLivePlayerScreen extends StatefulWidget {
  final ChannelModel channel;
  final bool autoFailover;
  final ScreenOrientationMode initialOrientation;

  const StrongLivePlayerScreen({
    super.key,
    required this.channel,
    required this.autoFailover,
    required this.initialOrientation,
  });

  @override
  State<StrongLivePlayerScreen> createState() => _StrongLivePlayerScreenState();
}

class _StrongLivePlayerScreenState extends State<StrongLivePlayerScreen> {
  VideoPlayerController? _videoController;
  ChewieController? _chewieController;
  late ScreenOrientationMode _orientationMode;
  int _currentServerIndex = 0;
  bool _hasError = false;
  String _statusMessage = 'یێ دهێتە بارکرن...';
  Timer? _initTimeoutTimer;

  @override
  void initState() {
    super.initState();
    _orientationMode = widget.initialOrientation;
    _setOrientationMode(_orientationMode);
    _playServer(0, allowAutoSwitch: widget.autoFailover);
  }

  Future<void> _playServer(int index, {required bool allowAutoSwitch}) async {
    if (index < 0 || index >= widget.channel.streamUrls.length) return;

    _initTimeoutTimer?.cancel();
    await _disposeControllers();

    if (!mounted) return;
    setState(() {
      _currentServerIndex = index;
      _hasError = false;
      _statusMessage = 'سێرڤەرێ ${index + 1} دهێتە کارکرن...';
    });

    final url = widget.channel.streamUrls[index];
    final controller = VideoPlayerController.networkUrl(
      Uri.parse(url),
      httpHeaders: const {
        'User-Agent':
            'Mozilla/5.0 (Linux; Android 14) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Mobile Safari/537.36',
        'Connection': 'keep-alive',
      },
      videoPlayerOptions: VideoPlayerOptions(
        mixWithOthers: false,
        allowBackgroundPlayback: false,
      ),
    );

    _videoController = controller;

    bool movedToNext = false;
    _initTimeoutTimer = Timer(const Duration(seconds: 9), () {
      if (!mounted || movedToNext) return;
      if (!_controllerReady(controller)) {
        movedToNext = true;
        _handleServerFailure(allowAutoSwitch: allowAutoSwitch);
      }
    });

    try {
      await controller.initialize();
      _initTimeoutTimer?.cancel();
      if (!mounted || movedToNext) return;

      await controller.play();

      _chewieController = ChewieController(
        videoPlayerController: controller,
        isLive: true,
        autoPlay: true,
        looping: false,
        showControls: true,
        allowFullScreen: true,
        allowMuting: true,
        aspectRatio: controller.value.aspectRatio > 0
            ? controller.value.aspectRatio
            : 16 / 9,
        bufferingBuilder: (context) => const Center(
          child: CircularProgressIndicator(),
        ),
        errorBuilder: (context, errorMessage) =>
            _buildErrorOverlay(errorMessage),
      );

      if (mounted) {
        setState(() {
          _hasError = false;
        });
      }
    } catch (_) {
      _initTimeoutTimer?.cancel();
      if (!mounted || movedToNext) return;
      movedToNext = true;
      _handleServerFailure(allowAutoSwitch: allowAutoSwitch);
    }
  }

  bool _controllerReady(VideoPlayerController c) {
    try {
      return c.value.isInitialized && !c.value.hasError;
    } catch (_) {
      return false;
    }
  }

  void _handleServerFailure({required bool allowAutoSwitch}) {
    final nextIndex = _currentServerIndex + 1;
    if (allowAutoSwitch && nextIndex < widget.channel.streamUrls.length) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 2),
          content: Text(
            'سێرڤەرێ ${_currentServerIndex + 1} کارنەکر، دهێتە گوهۆڕین بۆ سێرڤەرێ ${nextIndex + 1}...',
          ),
        ),
      );
      _playServer(nextIndex, allowAutoSwitch: true);
    } else {
      setState(() {
        _hasError = true;
        _statusMessage = 'پەخشێ سێرڤەری بۆ دەمەکی نەبەردەستە';
      });
    }
  }

  Future<void> _setOrientationMode(ScreenOrientationMode mode) async {
    setState(() => _orientationMode = mode);

    if (mode == ScreenOrientationMode.portrait) {
      await SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]);
      await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    } else if (mode == ScreenOrientationMode.landscape) {
      await SystemChrome.setPreferredOrientations([
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ]);
      await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    } else {
      await SystemChrome.setPreferredOrientations(DeviceOrientation.values);
      await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    }
  }

  Future<void> _disposeControllers() async {
    _chewieController?.dispose();
    _chewieController = null;
    await _videoController?.dispose();
    _videoController = null;
  }

  @override
  void dispose() {
    _initTimeoutTimer?.cancel();
    _disposeControllers();
    SystemChrome.setPreferredOrientations(DeviceOrientation.values);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.dispose();
  }

  Widget _buildErrorOverlay(String message) {
    final hasNext = _currentServerIndex + 1 < widget.channel.streamUrls.length;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.wifi_off_rounded, color: Colors.white70, size: 42),
            const SizedBox(height: 8),
            Text(
              message,
              style: const TextStyle(color: Colors.white70),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: () =>
                      _playServer(_currentServerIndex, allowAutoSwitch: false),
                  icon: const Icon(Icons.refresh),
                  label: const Text('هەوڵبدەڤە'),
                ),
                if (hasNext)
                  FilledButton.icon(
                    onPressed: () => _playServer(
                      _currentServerIndex + 1,
                      allowAutoSwitch: true,
                    ),
                    icon: const Icon(Icons.swap_horiz),
                    label: Text('سێرڤەرێ ${_currentServerIndex + 2}'),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;
    final serverCount = widget.channel.streamUrls.length;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: isLandscape
          ? null
          : AppBar(
              backgroundColor: const Color(0xFF0E172E),
              foregroundColor: Colors.white,
              title: Text(
                widget.channel.name,
                style: const TextStyle(fontSize: 16),
              ),
            ),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: _hasError
                  ? _buildErrorOverlay(_statusMessage)
                  : (_chewieController != null &&
                          _videoController != null &&
                          _videoController!.value.isInitialized)
                      ? Chewie(controller: _chewieController!)
                      : Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const CircularProgressIndicator(),
                            const SizedBox(height: 10),
                            Text(
                              _statusMessage,
                              style: const TextStyle(color: Colors.white70),
                            ),
                          ],
                        ),
            ),
          ),
          Container(
            color: const Color(0xFF0E172E),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (serverCount > 1) ...[
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: List.generate(serverCount, (index) {
                        final selected = index == _currentServerIndex;
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text('سێرڤەر ${index + 1}'),
                            selected: selected,
                            selectedColor: const Color(0xFF2563EB),
                            onSelected: (_) => _playServer(
                              index,
                              allowAutoSwitch: false,
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                  const SizedBox(height: 6),
                ],
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _OrientationChip(
                      label: 'Portrait',
                      icon: Icons.stay_current_portrait,
                      selected:
                          _orientationMode == ScreenOrientationMode.portrait,
                      onTap: () =>
                          _setOrientationMode(ScreenOrientationMode.portrait),
                    ),
                    _OrientationChip(
                      label: 'Landscape',
                      icon: Icons.stay_current_landscape,
                      selected:
                          _orientationMode == ScreenOrientationMode.landscape,
                      onTap: () =>
                          _setOrientationMode(ScreenOrientationMode.landscape),
                    ),
                    _OrientationChip(
                      label: 'Auto',
                      icon: Icons.screen_rotation,
                      selected: _orientationMode == ScreenOrientationMode.auto,
                      onTap: () =>
                          _setOrientationMode(ScreenOrientationMode.auto),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _OrientationChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _OrientationChip({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      selected: selected,
      selectedColor: const Color(0xFF2563EB),
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15),
          const SizedBox(width: 5),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
      onSelected: (_) => onTap(),
    );
  }
}

class SettingsTab extends StatelessWidget {
  final bool autoFailoverServers;
  final ScreenOrientationMode defaultOrientation;
  final ValueChanged<bool> onToggleAutoFailover;
  final ValueChanged<ScreenOrientationMode> onChangeDefaultOrientation;

  const SettingsTab({
    super.key,
    required this.autoFailoverServers,
    required this.defaultOrientation,
    required this.onToggleAutoFailover,
    required this.onChangeDefaultOrientation,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(14),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF121C36),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white10),
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    kAppLogoUrl,
                    width: 54,
                    height: 54,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const Icon(
                      Icons.live_tv_rounded,
                      size: 44,
                      color: Color(0xFF38BDF8),
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        kAppName,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'ڕێکخستنێن پەخشێ و سێرڤەران و زانیاریێن ئەپێ',
                        style: TextStyle(fontSize: 12.5, color: Colors.white70),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFF121C36),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white10),
            ),
            child: Column(
              children: [
                SwitchListTile(
                  value: autoFailoverServers,
                  activeColor: const Color(0xFF38BDF8),
                  title: const Text('گوهۆڕینا ئۆتۆماتیکی یا سێرڤەران'),
                  subtitle: const Text(
                    'ئەگەر سێرڤەرێ ئێکێ کارنەکەت، ب خوە بچیتە سەر سێرڤەرێ دووێ یان سێیێ',
                  ),
                  onChanged: onToggleAutoFailover,
                ),
                const Divider(height: 1, color: Colors.white10),
                ListTile(
                  leading: const Icon(
                    Icons.screen_rotation_rounded,
                    color: Color(0xFF38BDF8),
                  ),
                  title: const Text('شێوازێ دیتنێ د پلەیەری دا'),
                  subtitle: Text(
                    defaultOrientation == ScreenOrientationMode.auto
                        ? 'Auto (ل دووڤ زڤڕاندنا شاشەیێ)'
                        : defaultOrientation == ScreenOrientationMode.portrait
                            ? 'Portrait (ستوونی)'
                            : 'Landscape (ئاسۆیی)',
                  ),
                  trailing: DropdownButton<ScreenOrientationMode>(
                    value: defaultOrientation,
                    dropdownColor: const Color(0xFF121C36),
                    underline: const SizedBox(),
                    items: const [
                      DropdownMenuItem(
                        value: ScreenOrientationMode.auto,
                        child: Text('Auto'),
                      ),
                      DropdownMenuItem(
                        value: ScreenOrientationMode.portrait,
                        child: Text('Portrait'),
                      ),
                      DropdownMenuItem(
                        value: ScreenOrientationMode.landscape,
                        child: Text('Landscape'),
                      ),
                    ],
                    onChanged: (mode) {
                      if (mode != null) onChangeDefaultOrientation(mode);
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
            child: Text(
              'دەربارەی مە',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFFF5B700),
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFF121C36),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white10),
            ),
            child: Column(
              children: [
                const ListTile(
                  leading: Icon(Icons.tv_rounded, color: Color(0xFF38BDF8)),
                  title: Text('KURDISTAN IPTV'),
                  subtitle: Text(
                    'پەخشکرنا ڕاستەوخۆیا کەناڵان ب شێوازێن جودا و چەند سێرڤەران بێ ئالۆزی.',
                  ),
                ),
                const Divider(height: 1, color: Colors.white10),
                ListTile(
                  leading: const Icon(Icons.language, color: Color(0xFF38BDF8)),
                  title: const Text('ماڵپەڕ'),
                  subtitle: const Text(kWebsiteUrl),
                  onTap: () async {
                    final uri = Uri.parse(kWebsiteUrl);
                    if (await canLaunchUrl(uri)) {
                      await launchUrl(
                        uri,
                        mode: LaunchMode.externalApplication,
                      );
                    }
                  },
                ),
                const Divider(height: 1, color: Colors.white10),
                ListTile(
                  leading: const Icon(
                    Icons.email_outlined,
                    color: Color(0xFF38BDF8),
                  ),
                  title: const Text('پەیوەندی / ئیمەیڵ'),
                  subtitle: const Text(kSupportEmail),
                  onTap: () async {
                    final uri = Uri(scheme: 'mailto', path: kSupportEmail);
                    if (await canLaunchUrl(uri)) {
                      await launchUrl(uri);
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
