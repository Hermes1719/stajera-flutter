import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

void main() => runApp(const StajEraApp());

const Color kGreen = Color(0xFF176B55);
const Color kLime = Color(0xFFC6ED65);
const Color kPaper = Color(0xFFF6F7F5);
const Color kInk = Color(0xFF172824);
const Color kMuted = Color(0xFF7E8B85);
const Color kLine = Color(0xFFE9EEEB);

class StajEraApp extends StatelessWidget {
  const StajEraApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'StajEra',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: kGreen),
      scaffoldBackgroundColor: kPaper,
      appBarTheme: const AppBarTheme(
        backgroundColor: kPaper,
        foregroundColor: kInk,
        elevation: 0,
      ),
    ),
    home: const StajEraShell(),
  );
}

class Internship {
  const Internship({
    required this.id,
    required this.company,
    required this.initial,
    required this.title,
    required this.category,
    required this.location,
    required this.duration,
    required this.pay,
    required this.rating,
    required this.responses,
    required this.about,
    required this.requirements,
    required this.timeline,
  });

  final String id,
      company,
      initial,
      title,
      category,
      location,
      duration,
      pay,
      rating,
      about,
      requirements,
      timeline;
  final int responses;
}

class Member {
  const Member({
    required this.id,
    required this.name,
    required this.initials,
    required this.role,
    required this.company,
    required this.school,
    required this.location,
    required this.internship,
    required this.about,
    required this.advice,
    required this.skills,
    required this.verified,
    required this.availability,
    required this.color,
  });

  final String id,
      name,
      initials,
      role,
      company,
      school,
      location,
      internship,
      about,
      advice,
      availability;
  final List<String> skills;
  final bool verified;
  final Color color;
}

class CommunityAnswer {
  const CommunityAnswer(this.name, this.role, this.text);
  final String name, role, text;
}

class CommunityQuestion {
  const CommunityQuestion({
    required this.id,
    required this.company,
    required this.title,
    required this.body,
    required this.anonymous,
    required this.time,
    required this.answers,
  });

  final String id, company, title, body, time;
  final bool anonymous;
  final List<CommunityAnswer> answers;
}

class LocalMessage {
  const LocalMessage(this.name, this.initials, this.text);
  final String name, initials, text;
}

class Review {
  const Review(this.company, this.text, this.mentor, this.team, this.sample);
  final String company, text;
  final int mentor, team;
  final bool sample;
}

const List<Internship> demoInternships = [
  Internship(
    id: 'arkalab',
    company: 'ArkaLab',
    initial: 'A',
    title: 'Ürün Tasarımı Stajyeri',
    category: 'Tasarım',
    location: 'İstanbul · Hibrit',
    duration: '3 ay',
    pay: '₺ 9.000 / ay',
    rating: '4.8',
    responses: 18,
    about: 'Ürün ekibiyle araştırma, prototipleme ve arayüz tasarımı süreçlerine katılacaksın.',
    requirements: 'Figma’ya aşinalık · Üniversite öğrencisi · Haftada 3 gün',
    timeline: 'Son başvuru: 28 Ocak 2027 · Dönüş: 5 iş günü içinde',
  ),
  Internship(
    id: 'nova',
    company: 'Nova Teknoloji',
    initial: 'N',
    title: 'Frontend Developer Intern',
    category: 'Yazılım',
    location: 'Uzaktan',
    duration: '6 ay',
    pay: '₺ 12.500 / ay · ücretli',
    rating: '4.6',
    responses: 32,
    about: 'React ile gerçek kullanıcıların kullandığı ürün özellikleri geliştireceksin.',
    requirements: 'JavaScript temeli · React merakı · Haftada 4 gün',
    timeline: 'Teknik görüşme ve ekip tanışması · Sürekli değerlendirme',
  ),
  Internship(
    id: 'yesil',
    company: 'Yeşil Etki',
    initial: 'Y',
    title: 'İş Geliştirme Stajyeri',
    category: 'İş geliştirme',
    location: 'İzmir · Ofis',
    duration: '2 ay',
    pay: 'Yol + yemek desteği',
    rating: '4.9',
    responses: 11,
    about: 'Etki odaklı girişimlerin araştırma, iletişim ve topluluk çalışmalarında rol alacaksın.',
    requirements: 'İletişimi güçlü · Üniversite öğrencisi · Haftada 4 gün',
    timeline: 'Son başvuru: 15 Ocak 2027 · 2 aşamalı değerlendirme',
  ),
  Internship(
    id: 'mavirota',
    company: 'MaviRota Veri',
    initial: 'M',
    title: 'Veri Analizi Stajyeri',
    category: 'Veri',
    location: 'İstanbul · Hibrit',
    duration: '3 ay',
    pay: '₺ 10.000 / ay',
    rating: '4.7',
    responses: 24,
    about: 'Ürün ve operasyon verilerini inceleyip ekiplerin karar almasına yardımcı olacak raporlar hazırlayacaksın.',
    requirements:
        'Excel veya SQL temeli · Meraklı ve analitik yaklaşım · Haftada 3 gün',
    timeline: 'Son başvuru: 5 Şubat 2027 · 1 vaka çalışması ve ekip görüşmesi',
  ),
  Internship(
    id: 'kokstudio',
    company: 'Kök Studio',
    initial: 'K',
    title: 'UX Araştırma Stajyeri',
    category: 'Tasarım',
    location: 'İstanbul · Ofis',
    duration: '2 ay',
    pay: 'Yol + yemek desteği',
    rating: '4.9',
    responses: 15,
    about: 'Kullanıcı görüşmelerine katılacak, bulguları sentezleyip ürün ekibine sunacaksın.',
    requirements:
        'Araştırma merakı · Not alma ve sunum becerisi · Haftada 4 gün',
    timeline: 'Son başvuru: 12 Şubat 2027 · Portfolyo ve tanışma görüşmesi',
  ),
  Internship(
    id: 'bulutlab',
    company: 'BulutLab',
    initial: 'B',
    title: 'Mobil Yazılım Stajyeri',
    category: 'Yazılım',
    location: 'Uzaktan',
    duration: '4 ay',
    pay: '₺ 11.000 / ay',
    rating: '4.6',
    responses: 27,
    about: 'Flutter ekibiyle küçük özellikleri uçtan uca geliştirip kod incelemelerine katılacaksın.',
    requirements:
        'Dart veya başka bir programlama dili · Git temeli · Haftada 4 gün',
    timeline: 'Son başvuru: 18 Şubat 2027 · Kod görevi ve teknik görüşme',
  ),
  Internship(
    id: 'rotafikir',
    company: 'Rota Fikir',
    initial: 'R',
    title: 'İçerik ve Pazarlama Stajyeri',
    category: 'Pazarlama',
    location: 'Ankara · Hibrit',
    duration: '3 ay',
    pay: '₺ 8.500 / ay',
    rating: '4.5',
    responses: 19,
    about: 'Kampanya fikirleri, içerik takvimi ve topluluk iletişimi üzerinde ekip ile çalışacaksın.',
    requirements:
        'Yazılı anlatım becerisi · Sosyal medya merakı · Haftada 3 gün',
    timeline: 'Son başvuru: 20 Şubat 2027 · Kısa içerik örneği ve görüşme',
  ),
  Internship(
    id: 'pusula',
    company: 'Pusula Finans',
    initial: 'P',
    title: 'Finans Operasyon Stajyeri',
    category: 'Finans',
    location: 'İstanbul · Ofis',
    duration: '6 ay',
    pay: '₺ 12.000 / ay',
    rating: '4.4',
    responses: 21,
    about: 'Finans ekibinin günlük raporlama, mutabakat ve süreç iyileştirme çalışmalarına destek olacaksın.',
    requirements:
        'İşletme, ekonomi veya mühendislik öğrencisi · Excel · Haftada 4 gün',
    timeline: 'Son başvuru: 25 Şubat 2027 · İK görüşmesi ve ekip tanışması',
  ),
  Internship(
    id: 'kent',
    company: 'Kent İnisiyatifi',
    initial: 'Kİ',
    title: 'Sürdürülebilirlik Proje Stajyeri',
    category: 'İş geliştirme',
    location: 'İzmir · Hibrit',
    duration: '3 ay',
    pay: 'Yemek desteği',
    rating: '4.8',
    responses: 13,
    about: 'Kent yaşamı ve sürdürülebilirlik projelerinin araştırma, saha ve raporlama adımlarında rol alacaksın.',
    requirements: 'Araştırma ve iletişim becerisi · Haftada 3 gün · Saha çalışmalarına açıklık',
    timeline: 'Son başvuru: 2 Mart 2027 · Kısa motivasyon notu ve görüşme',
  ),
  Internship(
    id: 'gelecek',
    company: 'Gelecek İnsan',
    initial: 'G',
    title: 'İnsan ve Kültür Stajyeri',
    category: 'İnsan Kaynakları',
    location: 'Uzaktan · Hibrit buluşmalar',
    duration: '3 ay',
    pay: '₺ 9.500 / ay',
    rating: '4.7',
    responses: 17,
    about: 'Aday deneyimi, çalışan iletişimi ve öğrenme etkinliklerinin hazırlanmasına katkı sağlayacaksın.',
    requirements: 'Psikoloji, işletme veya ilgili bölüm · İletişim becerisi · Haftada 3 gün',
    timeline: 'Son başvuru: 8 Mart 2027 · İK görüşmesi ve kısa vaka',
  ),
];

const List<Member> demoMembers = [
  Member(
    id: 'derya',
    name: 'Derya Koç',
    initials: 'DK',
    role: 'Ürün Tasarımcısı',
    company: 'ArkaLab',
    school: 'Yıldız Teknik Üniversitesi · Endüstriyel Tasarım',
    location: 'İstanbul',
    internship: 'ArkaLab’de 2025 yazında 3 ay staj yaptı',
    about: 'Karmaşık işleri sade deneyimlere dönüştürmeyi seviyorum. Portfolyo ve ürün tasarımı süreci hakkında destek oluyorum.',
    advice: 'Mükemmel portfolyoyu bekleme. Kararlarını anlattığın iki güçlü proje iyi bir başlangıç.',
    skills: ['Figma', 'Kullanıcı araştırması', 'Prototipleme'],
    verified: true,
    availability: 'Ayda 2 görüşme için uygun',
    color: Color(0xFFE8E8FB),
  ),
  Member(
    id: 'kerem',
    name: 'Kerem Özkan',
    initials: 'KÖ',
    role: 'Frontend Geliştirici',
    company: 'Nova Teknoloji',
    school: 'İstanbul Teknik Üniversitesi · Bilgisayar Mühendisliği',
    location: 'İstanbul · Uzaktan',
    internship: 'Nova Teknoloji’de 2024 yazında 6 ay staj yaptı',
    about: 'React ve erişilebilir arayüzler geliştiriyorum. Teknik görüşmeye hazırlanan öğrencilerin sorularını yanıtlıyorum.',
    advice: 'Bilmediğin bir konuda nasıl öğreneceğini göstermek, ezberden daha değerlidir.',
    skills: ['JavaScript', 'React', 'Erişilebilirlik'],
    verified: true,
    availability: 'Mesajlara genellikle 2 günde döner',
    color: Color(0xFFFBE8DF),
  ),
  Member(
    id: 'elif',
    name: 'Elif Acar',
    initials: 'EA',
    role: 'Topluluk Uzmanı',
    company: 'Yeşil Etki',
    school: 'Dokuz Eylül Üniversitesi · İşletme',
    location: 'İzmir',
    internship: 'Yeşil Etki’de 2024 yazında 2 ay staj yaptı',
    about: 'Etki girişimlerinde topluluk ve iş geliştirme projeleri yürütüyorum. İlk stajını arayanlarla deneyim paylaşabilirim.',
    advice: 'Görüşmede yalnızca ne yapacağını değil, hangi konuda gelişmek istediğini de sor.',
    skills: ['Araştırma', 'İletişim', 'İş geliştirme'],
    verified: true,
    availability: 'Yeni bağlantılara açık',
    color: Color(0xFFE1EFE4),
  ),
  Member(
    id: 'mert',
    name: 'Mert Kaya',
    initials: 'MK',
    role: 'Bilgisayar Mühendisliği öğrencisi',
    company: 'Staj adayı',
    school: 'Orta Doğu Teknik Üniversitesi · 3. sınıf',
    location: 'Ankara',
    internship: 'Yazılım ve ürün stajı arıyor',
    about: 'Dönem içinde web projeleri geliştiriyorum. React ve ürün ekipleriyle çalışma fırsatı arıyorum.',
    advice: 'Başvurularını takip etmek ve görüşme sonrası not almak motivasyonunu korumana yardım eder.',
    skills: ['JavaScript', 'React', 'Git'],
    verified: false,
    availability: 'Yeni bağlantılara açık',
    color: Color(0xFFE2EEF7),
  ),
  Member(
    id: 'ayse',
    name: 'Ayşe Yılmaz',
    initials: 'AY',
    role: 'Endüstriyel Tasarım öğrencisi',
    company: 'Staj adayı',
    school: 'Mimar Sinan Güzel Sanatlar Üniversitesi · 3. sınıf',
    location: 'İstanbul',
    internship: 'Ürün tasarımı stajı arıyor',
    about: 'Kullanıcı ihtiyaçlarını araştırıp işlevsel prototiplere dönüştürmeye odaklanıyorum.',
    advice: 'Bir tasarım kararının arkasındaki kullanıcı ihtiyacını anlat.',
    skills: ['Figma', 'Sketch', 'UX araştırması'],
    verified: false,
    availability: 'Yeni bağlantılara açık',
    color: Color(0xFFFAE3E4),
  ),
  Member(
    id: 'selin',
    name: 'Selin Arı',
    initials: 'SA',
    role: 'Ürün Tasarımcısı',
    company: 'ArkaLab',
    school: 'Yeditepe Üniversitesi · Görsel İletişim Tasarımı',
    location: 'İstanbul',
    internship: 'ArkaLab’de 2025 yılında ürün tasarımı stajı yaptı',
    about: 'Stajyerken araştırma bulgularını tasarım kararlarına çevirmeyi öğrendim. Portfolyo ve ekip çalışması üzerine konuşabilirim.',
    advice: 'Bir projede kararlarını ve öğrendiklerini net göster. Sonuç kadar süreç de önemlidir.',
    skills: ['Figma', 'Tasarım sistemi', 'Kullanılabilirlik'],
    verified: true,
    availability: 'Hafta içi mesajlara açık',
    color: Color(0xFFFFEACD),
  ),
  Member(
    id: 'can',
    name: 'Can Demir',
    initials: 'CD',
    role: 'Yazılım Mühendisi',
    company: 'Nova Teknoloji',
    school: 'Boğaziçi Üniversitesi · Bilgisayar Mühendisliği',
    location: 'İstanbul · Uzaktan',
    internship: 'Nova Teknoloji’de 2025 yılında 4 ay staj yaptı',
    about: 'Stajımda küçük bir ürünü canlıya alma sürecini gördüm. Kod incelemesi ve teknik görevlerle ilgili deneyim paylaşırım.',
    advice: 'GitHub profilinde yarım kalmış çok proje yerine, tamamlanmış bir projeyi iyi anlat.',
    skills: ['TypeScript', 'React', 'Git'],
    verified: true,
    availability: 'Yeni bağlantılara açık',
    color: Color(0xFFE2F0FF),
  ),
  Member(
    id: 'zeynep',
    name: 'Zeynep Şahin',
    initials: 'ZŞ',
    role: 'Veri Analisti',
    company: 'MaviRota Veri',
    school: 'Marmara Üniversitesi · İstatistik',
    location: 'İstanbul',
    internship: 'MaviRota Veri’de 2025 yazında 3 ay staj yaptı',
    about: 'Analiz sonuçlarını anlaşılır hikâyelere dönüştürmeyi seviyorum. SQL ve vaka çalışması hazırlığı hakkında sorularını yanıtlayabilirim.',
    advice: 'Bir analizde önce soruyu netleştir, sonra hangi verinin gerçekten gerekli olduğunu seç.',
    skills: ['SQL', 'Excel', 'Power BI'],
    verified: true,
    availability: 'Ayda 2 görüşme için uygun',
    color: Color(0xFFE9E1FA),
  ),
  Member(
    id: 'bora',
    name: 'Bora Yalçın',
    initials: 'BY',
    role: 'UX Araştırmacısı',
    company: 'Kök Studio',
    school: 'İzmir Ekonomi Üniversitesi · Tasarım Çalışmaları',
    location: 'İzmir · İstanbul',
    internship: 'Kök Studio’da 2024 yazında 2 ay araştırma stajı yaptı',
    about: 'Kullanıcı görüşmesi planlama, notları sentezleme ve bulguları paylaşma süreçlerini deneyimledim.',
    advice: 'Araştırma görüşmesinde çözüm önermekten önce kullanıcının bağlamını anlamaya çalış.',
    skills: ['Görüşme', 'Sentez', 'Miro'],
    verified: true,
    availability: 'Mesajlara genellikle 1 günde döner',
    color: Color(0xFFDDF0EA),
  ),
  Member(
    id: 'nisa',
    name: 'Nisa Güneş',
    initials: 'NG',
    role: 'Pazarlama Uzmanı',
    company: 'Rota Fikir',
    school: 'Ankara Üniversitesi · İletişim',
    location: 'Ankara',
    internship: 'Rota Fikir’de 2025 yılında 3 ay pazarlama stajı yaptı',
    about: 'İçerik planlama ve kampanya ölçümlemeyi ekip içinde öğrendim. Başvuru örneği ve görüşme hazırlığı paylaşabilirim.',
    advice: 'İçerik örneğinde hedef kitleyi ve seçtiğin tonu neden kullandığını da açıkla.',
    skills: ['İçerik', 'Sosyal medya', 'Canva'],
    verified: true,
    availability: 'Yeni bağlantılara açık',
    color: Color(0xFFF8E3E0),
  ),
  Member(
    id: 'deniz',
    name: 'Deniz Akın',
    initials: 'DA',
    role: 'Yazılım stajyeri adayı',
    company: 'Staj adayı',
    school: 'Ege Üniversitesi · Yazılım Mühendisliği · 2. sınıf',
    location: 'İzmir',
    internship: 'Mobil uygulama ve Flutter stajı arıyor',
    about: 'Ders projelerimi mobil ürünlere dönüştürüyorum. Bir ekipte kod incelemesi görüp ürün geliştirme pratiği kazanmak istiyorum.',
    advice: 'Öğrenme hedefini küçük ve ölçülebilir adımlara böl.',
    skills: ['Dart', 'Flutter', 'Firebase'],
    verified: false,
    availability: 'Yeni bağlantılara açık',
    color: Color(0xFFE8F0FF),
  ),
  Member(
    id: 'arda',
    name: 'Arda Öztürk',
    initials: 'AÖ',
    role: 'Endüstri Mühendisliği öğrencisi',
    company: 'Staj adayı',
    school: 'Bilkent Üniversitesi · 3. sınıf',
    location: 'Ankara',
    internship: 'Veri analizi ve operasyon stajı arıyor',
    about: 'Süreç iyileştirme, veri görselleştirme ve takım çalışmalarına ilgi duyuyorum.',
    advice: 'Başvuruda sayısal sonuçları kısa bir örnekle destekle.',
    skills: ['Excel', 'SQL', 'Süreç analizi'],
    verified: false,
    availability: 'Yeni bağlantılara açık',
    color: Color(0xFFF1EBD9),
  ),
  Member(
    id: 'irem',
    name: 'İrem Kaya',
    initials: 'İK',
    role: 'İşletme öğrencisi',
    company: 'Staj adayı',
    school: 'Koç Üniversitesi · 2. sınıf',
    location: 'İstanbul',
    internship: 'Finans ve insan kaynakları stajı arıyor',
    about: 'Kulüp bütçesi ve etkinlik organizasyonu deneyimimi kurumsal bir ekipte geliştirmek istiyorum.',
    advice: 'Gönüllü çalışmalarını iş deneyimi gibi düşün ve kazandığın becerileri açıkla.',
    skills: ['Excel', 'Sunum', 'Organizasyon'],
    verified: false,
    availability: 'Hafta içi mesajlara açık',
    color: Color(0xFFF5E4EF),
  ),
  Member(
    id: 'baris',
    name: 'Barış Can',
    initials: 'BC',
    role: 'Mobil Geliştirici',
    company: 'BulutLab',
    school: 'Kocaeli Üniversitesi · Bilgisayar Mühendisliği',
    location: 'Kocaeli · Uzaktan',
    internship: 'BulutLab’de 2025 yılında mobil geliştirme stajı yaptı',
    about: 'Flutter ekibinde görev ve kod inceleme akışını deneyimledim. Yeni başlayanlara teknik hazırlık konusunda yardımcı oluyorum.',
    advice: 'Kodunu anlatırken yalnızca ne yaptığını değil, alternatifleri neden elediğini de söyle.',
    skills: ['Flutter', 'Dart', 'REST API'],
    verified: true,
    availability: 'Yeni bağlantılara açık',
    color: Color(0xFFE0F1F2),
  ),
  Member(
    id: 'ece',
    name: 'Ece Aydın',
    initials: 'EA',
    role: 'Endüstri Mühendisliği öğrencisi',
    company: 'Staj adayı',
    school: 'İstanbul Üniversitesi · 3. sınıf',
    location: 'İstanbul',
    internship: 'Ürün, veri ve operasyon alanlarında staj arıyor',
    about: 'Ürün geliştirme ve kullanıcı araştırmasıyla ilgileniyorum. Yaz dönemi için ekip içinde öğrenebileceğim bir staj arıyorum.',
    advice: 'Merak ettiğin soruları görüşme öncesinde not alıp görüşmede mutlaka sor.',
    skills: ['Ürün araştırması', 'Figma', 'Excel'],
    verified: false,
    availability: 'Yeni bağlantılara açık',
    color: Color(0xFFE5EFE6),
  ),
  Member(
    id: 'sena',
    name: 'Sena Erdem',
    initials: 'SE',
    role: 'Finans Analisti',
    company: 'Pusula Finans',
    school: 'İstanbul Bilgi Üniversitesi · Ekonomi',
    location: 'İstanbul',
    internship:
        'Pusula Finans’ta 2025 yılında 6 ay finans operasyon stajı yaptı',
    about: 'Raporlama, mutabakat ve finansal süreçlerin ekipler arası işleyişini deneyimledim. İlk finans stajına hazırlananlara destek oluyorum.',
    advice:
        'Excel kısayolları kadar verinin kaynağını kontrol etmeyi de öğren.',
    skills: ['Excel', 'Finansal raporlama', 'Power Query'],
    verified: true,
    availability: 'Ayda 2 görüşme için uygun',
    color: Color(0xFFE7E9FA),
  ),
  Member(
    id: 'yasemin',
    name: 'Yasemin Toprak',
    initials: 'YT',
    role: 'Proje Koordinatörü',
    company: 'Kent İnisiyatifi',
    school: 'Ege Üniversitesi · Şehir ve Bölge Planlama',
    location: 'İzmir',
    internship: 'Kent İnisiyatifi’nde 2024 yılında 3 ay proje stajı yaptı',
    about: 'Saha notlarını proje planına dönüştürmeyi ve paydaş toplantılarını yürütmeyi öğrendim.',
    advice: 'Saha çalışmasında gözlem ile yorumu ayrı not etmek daha sağlıklı sonuç verir.',
    skills: ['Saha araştırması', 'Raporlama', 'İletişim'],
    verified: true,
    availability: 'Yeni bağlantılara açık',
    color: Color(0xFFE9F0DD),
  ),
  Member(
    id: 'oguz',
    name: 'Oğuz Ekin',
    initials: 'OE',
    role: 'İnsan ve Kültür Uzmanı',
    company: 'Gelecek İnsan',
    school: 'Marmara Üniversitesi · Psikoloji',
    location: 'İstanbul · Uzaktan',
    internship:
        'Gelecek İnsan’da 2025 yılında 3 ay insan kaynakları stajı yaptı',
    about: 'Aday deneyimi ve öğrenme etkinliklerinde sorumluluk aldım. İnsan kaynakları stajı ve görüşme hazırlığı konusunda deneyim paylaşabilirim.',
    advice:
        'İletişim örneklerinde kimin için neyi iyileştirdiğini somutlaştır.',
    skills: ['Aday deneyimi', 'İletişim', 'Etkinlik planlama'],
    verified: true,
    availability: 'Hafta içi mesajlara açık',
    color: Color(0xFFF1E5D9),
  ),
];

final List<CommunityQuestion> demoQuestions = [
  const CommunityQuestion(
    id: 'q1',
    company: 'ArkaLab',
    title: 'Tasarım stajında ne kadar sorumluluk alıyorsunuz?',
    body: 'Stajyerler canlı projelerde çalışabiliyor mu, yoksa daha çok gözlem mi yapıyor?',
    anonymous: true,
    time: '2 saat önce',
    answers: [
      CommunityAnswer(
        'Derya Koç',
        'ArkaLab · Ürün Tasarımcısı',
        'İlk haftadan sonra küçük bir akışın sorumluluğunu aldım. Tasarım kararlarını mentorla birlikte savunuyorduk.',
      ),
      CommunityAnswer(
        'Selin Arı',
        'ArkaLab · Eski stajyer',
        'Portfolyoda okul işi olması sorun değil. Süreçte düşünme biçimini daha çok konuştuk.',
      ),
    ],
  ),
  const CommunityQuestion(
    id: 'q2',
    company: 'Nova Teknoloji',
    title: 'Teknik görüşmeye nasıl hazırlanmalıyım?',
    body: 'Süreçte canlı kodlama var mı? Hangi konulara çalışmak faydalı olur?',
    anonymous: false,
    time: 'Dün',
    answers: [
      CommunityAnswer(
        'Kerem Özkan',
        'Nova Teknoloji · Frontend Geliştirici',
        'JavaScript temeli ve küçük bir arayüz görevi vardı. Problemi nasıl parçaladığını anlatman bekleniyor.',
      ),
    ],
  ),
  const CommunityQuestion(
    id: 'q3',
    company: 'Yeşil Etki',
    title: 'Staj boyunca mentor görüşmeleri oluyor mu?',
    body: 'Geri bildirim görüşmelerinin sıklığını ve ekip içindeki iletişimi merak ediyorum.',
    anonymous: true,
    time: '3 gün önce',
    answers: [
      CommunityAnswer(
        'Elif Acar',
        'Yeşil Etki · Topluluk Uzmanı',
        'Haftalık bire bir görüşmemiz vardı. İşlerin amacı ekip toplantılarında da konuşuluyordu.',
      ),
    ],
  ),
  const CommunityQuestion(
    id: 'q4',
    company: 'MaviRota Veri',
    title: 'Veri analizi vaka çalışmasında ne bekleniyor?',
    body: 'Başvuru sürecindeki vaka ne kadar sürüyor ve sunum yapmam gerekiyor mu?',
    anonymous: true,
    time: '5 saat önce',
    answers: [
      CommunityAnswer(
        'Zeynep Şahin',
        'MaviRota Veri · Veri Analisti',
        'Temel bir tabloyu inceleyip bulgularını anlatmanı istiyorlar. Doğru tek cevap aramıyorlar, yaklaşımını görmek istiyorlar.',
      ),
    ],
  ),
  const CommunityQuestion(
    id: 'q5',
    company: 'Kök Studio',
    title: 'UX araştırma stajı için portfolyo şart mı?',
    body:
        'Araştırma projem az. Okul çalışmalarımdan örnek vermem uygun olur mu?',
    anonymous: false,
    time: 'Dün',
    answers: [
      CommunityAnswer(
        'Bora Yalçın',
        'Kök Studio · UX Araştırmacısı',
        'Okul projesi olabilir. Görüşme planını, öğrendiğin şeyi ve hangi kararı değiştirdiğini göstermen yeterli bir başlangıç.',
      ),
    ],
  ),
  const CommunityQuestion(
    id: 'q6',
    company: 'BulutLab',
    title: 'Uzaktan stajda mentora ulaşmak kolay mı?',
    body: 'Ekip uzaktan çalışıyor. Günlük iletişim ve geri bildirim düzeni nasıl?',
    anonymous: true,
    time: '2 gün önce',
    answers: [
      CommunityAnswer(
        'Barış Can',
        'BulutLab · Mobil Geliştirici',
        'Haftalık bire bir görüşme ve ekip içi kod incelemesi vardı. Takıldığında mesaj atmak normal karşılanıyordu.',
      ),
    ],
  ),
  const CommunityQuestion(
    id: 'q7',
    company: 'Rota Fikir',
    title: 'Pazarlama stajında hangi örnekleri gösterebilirim?',
    body: 'Ücretli iş deneyimim yok. Kulüp ve gönüllü içerik çalışmaları portfolyoya girebilir mi?',
    anonymous: false,
    time: '3 gün önce',
    answers: [
      CommunityAnswer(
        'Nisa Güneş',
        'Rota Fikir · Pazarlama Uzmanı',
        'Evet. Hedef kitleyi, içerik amacını ve varsa sonucu bir sayfada anlat. Gönüllü işlerdeki rolünü açıkça belirt.',
      ),
    ],
  ),
  const CommunityQuestion(
    id: 'q8',
    company: 'Pusula Finans',
    title: 'Finans stajı için teknik sınav yapılıyor mu?',
    body: 'Excel dışında çalışmam gereken bir konu var mı? Başvuru öncesi hazırlık önerisi alabilir miyim?',
    anonymous: true,
    time: '4 gün önce',
    answers: [
      CommunityAnswer(
        'Sena Erdem',
        'Pusula Finans · Finans Analisti',
        'Temel Excel ve raporlama mantığını tekrar ettim. Görüşmede kullandığım tabloyu nasıl kontrol ettiğimi anlatmamı istediler.',
      ),
    ],
  ),
];

const List<Review> demoReviews = [
  Review(
    'ArkaLab',
    'İlk haftadan sonra küçük bir ürün akışını sahiplendim. Haftalık mentor görüşmeleri faydalıydı.',
    5,
    5,
    true,
  ),
  Review(
    'Nova Teknoloji',
    'Kod incelemelerine katıldım ve kullanıcıların gördüğü bir özelliği tamamladım.',
    5,
    4,
    true,
  ),
  Review(
    'Yeşil Etki',
    'Araştırma ve topluluk çalışmalarında sorumluluk aldım. Ekipte soru sormak kolaydı.',
    5,
    5,
    true,
  ),
  Review(
    'MaviRota Veri',
    'Vaka çalışmasında yaklaşımımı anlatmamı istediler. Mentor geri bildirimi düzenliydi.',
    5,
    4,
    true,
  ),
  Review(
    'Kök Studio',
    'Araştırma planını ekip ile tartıştım ve bulgularımın ürün kararına etkisini görebildim.',
    5,
    5,
    true,
  ),
  Review(
    'BulutLab',
    'Uzaktan çalışmada haftalık bire birler ve kod incelemesi öğrenmemi hızlandırdı.',
    4,
    5,
    true,
  ),
  Review(
    'Rota Fikir',
    'İçerik fikirlerine katkı sundum. Ekip hedef kitle ve ölçüm sonuçlarını açıkça paylaştı.',
    4,
    4,
    true,
  ),
  Review(
    'Pusula Finans',
    'Raporlama çalışmalarında görev aldım. İşlerin amacı ve geri bildirim beklentisi netti.',
    4,
    4,
    true,
  ),
  Review(
    'Kent İnisiyatifi',
    'Saha araştırması ve proje toplantılarına katıldım. Ürettiğimiz işin etkisini görmek motive ediciydi.',
    5,
    5,
    true,
  ),
  Review(
    'Gelecek İnsan',
    'Aday deneyimi ve iç iletişim çalışmalarında sorumluluk aldım. Mentorla hedeflerimi düzenli konuştuk.',
    5,
    4,
    true,
  ),
];

class StajEraShell extends StatefulWidget {
  const StajEraShell({super.key});

  @override
  State<StajEraShell> createState() => _StajEraShellState();
}

class _StajEraShellState extends State<StajEraShell> {
  int _selectedTab = 0;
  String _query = '';
  String _filter = 'Tümü';
  bool _verified = false;
  bool _employerMode = false;
  String _communityCompanyFilter = 'Tümü';
  String _profileName = 'Ece Aydın';
  String _education =
      'İstanbul Üniversitesi · Endüstri Mühendisliği · 3. sınıf';
  String _about =
      'Ürün geliştirme ve kullanıcı araştırmasıyla ilgileniyorum. Yaz dönemi için ekip içinde öğrenebileceğim bir staj arıyorum.';
  List<String> _skills = ['Ürün araştırması', 'Figma', 'Excel'];
  final List<Internship> _jobs = List.of(demoInternships);
  final List<CommunityQuestion> _questions = List.of(demoQuestions);
  final Set<String> _saved = {'nova', 'kokstudio'};
  final Set<String> _applied = {'arkalab', 'nova', 'mavirota'};
  final Map<String, String> _applicationStages = {
    'arkalab': 'Ön değerlendirme',
    'nova': 'Görüşme planlanıyor',
    'mavirota': 'Yeni başvuru',
  };
  final Set<String> _following = {};
  final List<LocalMessage> _messages = [];
  final List<Review> _reviews = List.of(demoReviews);

  List<Internship> get _visibleJobs {
    final query = _query.toLowerCase();
    return _jobs.where((job) {
      final all = [
        job.company,
        job.title,
        job.category,
        job.location,
      ].join(' ').toLowerCase();
      final matchesQuery = query.isEmpty || all.contains(query);
      final matchesFilter = _filter == 'Tümü' || job.category == _filter;
      return matchesQuery && matchesFilter;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: kGreen,
                borderRadius: BorderRadius.circular(11),
              ),
              child: const Center(
                child: Text(
                  'S',
                  style: TextStyle(
                    color: kLime,
                    fontWeight: FontWeight.w900,
                    fontSize: 18,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 9),
            const Text(
              'StajEra',
              style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: -.5),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => _toast('Bildirimler demo sürümünde hazırlanıyor'),
            icon: const Icon(Icons.notifications_none_rounded),
            tooltip: 'Bildirimler',
          ),
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: CircleAvatar(
              radius: 17,
              backgroundColor: const Color(0xFFDCEBDC),
              child: Text(
                _initials(_profileName),
                style: const TextStyle(
                  color: kGreen,
                  fontWeight: FontWeight.w700,
                  fontSize: 11,
                ),
              ),
            ),
          ),
        ],
      ),
      body: _selectedTab == 0
          ? _homePage()
          : _selectedTab == 1
          ? _searchPage()
          : _selectedTab == 2
          ? _communityPage()
          : _selectedTab == 3
          ? _applicationsPage()
          : _profilePage(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedTab,
        onDestinationSelected: (index) => setState(() {
          _selectedTab = index;
          _employerMode = false;
        }),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Keşfet',
          ),
          NavigationDestination(icon: Icon(Icons.search_rounded), label: 'Ara'),
          NavigationDestination(
            icon: Icon(Icons.forum_outlined),
            selectedIcon: Icon(Icons.forum_rounded),
            label: 'Topluluk',
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmark_border_rounded),
            selectedIcon: Icon(Icons.bookmark_rounded),
            label: 'Başvurular',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profil',
          ),
        ],
      ),
    );
  }

  Widget _homePage() {
    final jobs = _visibleJobs;
    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
      children: [
        Container(
          padding: const EdgeInsets.all(19),
          decoration: BoxDecoration(
            color: kGreen,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'GELECEĞİNE İYİ BİR BAŞLANGIÇ',
                style: TextStyle(
                  color: Color(0xFFD4E9DC),
                  fontSize: 10,
                  letterSpacing: 1.1,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 9),
              const Text(
                'Stajını doğru yerde başlat.',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  height: 1.18,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 7),
              const Text(
                'İlanları keşfet. Gerçek deneyimleri öğren.',
                style: TextStyle(color: Color(0xFFDCEBE3), fontSize: 13),
              ),
              const SizedBox(height: 16),
              _searchField(),
            ],
          ),
        ),
        const SizedBox(height: 12),
        _demoBanner(),
        const SizedBox(height: 10),
        _journeyCard(),
        const SizedBox(height: 6),
        _filterChips(),
        _sectionTitle(
          'Sana uygun fırsatlar',
          action: 'Tümünü gör',
          onTap: () => setState(() => _selectedTab = 1),
        ),
        if (jobs.isEmpty)
          _emptyState(
            'Sonuç bulunamadı',
            'Arama kelimeni veya filtreleri değiştir.',
          )
        else
          ...jobs.take(3).map(_jobCard),
        _sectionTitle(
          'Topluluktan öğren',
          action: 'Topluluğa git',
          onTap: () => setState(() => _selectedTab = 2),
        ),
        _featuredExperience(),
        _sectionTitle(
          'Deneyim paylaşan kişiler',
          action: 'Tümünü gör',
          onTap: () => setState(() => _selectedTab = 2),
        ),
        ...demoMembers.take(3).map(_memberCard),
      ],
    );
  }

  Widget _searchPage() {
    final jobs = _visibleJobs;
    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 14, 18, 28),
      children: [
        _pageHeading(
          'Fırsatları keşfet',
          'Kriterlerine uyan stajı bul, şirketleri karşılaştır.',
        ),
        _searchField(),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '${jobs.length} açık staj fırsatı',
              style: const TextStyle(color: kMuted, fontSize: 12),
            ),
            TextButton.icon(
              onPressed: _showFilters,
              icon: const Icon(Icons.tune_rounded, size: 18),
              label: const Text('Filtreler'),
            ),
          ],
        ),
        _filterChips(),
        const SizedBox(height: 8),
        if (jobs.isEmpty)
          _emptyState(
            'Sonuç bulunamadı',
            'Arama kelimeni veya filtreleri değiştir.',
          )
        else
          ...jobs.map(_jobCard),
      ],
    );
  }

  Widget _communityPage() {
    final members = demoMembers
        .where(
          (member) =>
              _communityCompanyFilter == 'Tümü' ||
              member.company == _communityCompanyFilter,
        )
        .toList();
    final questions = _questions
        .where(
          (question) =>
              _communityCompanyFilter == 'Tümü' ||
              question.company == _communityCompanyFilter,
        )
        .toList();
    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 14, 18, 28),
      children: [
        _pageHeading(
          'Topluluk',
          'Şirketleri ve staj deneyimlerini, daha önce orada bulunmuş kişilerden öğren.',
        ),
        _demoBanner(),
        const SizedBox(height: 10),
        _communityCompanyChips(),
        const SizedBox(height: 12),
        Card(
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(17),
            side: const BorderSide(color: kLine),
          ),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: const Color(0xFFDCEBDC),
              child: Text(
                _initials(_profileName),
                style: const TextStyle(
                  color: kGreen,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            title: const Text(
              'Topluluğa bir soru sor…',
              style: TextStyle(fontSize: 13, color: kMuted),
            ),
            trailing: IconButton(
              onPressed: _askQuestion,
              icon: const Icon(Icons.add_circle_outline_rounded, color: kGreen),
            ),
            onTap: _askQuestion,
          ),
        ),
        _sectionTitle(
          'Deneyiminden sorabileceğin kişiler',
          trailing:
              '${members.where((member) => member.verified).length} deneyimli profil',
        ),
        ...members.map(_memberCard),
        _sectionTitle(
          'Topluluktan sorular',
          trailing: '${questions.length} paylaşım',
        ),
        if (questions.isEmpty)
          _emptyState(
            'Bu şirkette henüz paylaşım yok',
            'İlk soruyu sen sorabilir veya tüm şirketleri görüntüleyebilirsin.',
          )
        else
          ...questions.map(_questionCard),
        _privacyNote(
          'Anonim sorularda profilin görünmez. Bu prototipte tüm profiller ve yanıtlar örnek içeriktir.',
        ),
      ],
    );
  }

  Widget _applicationsPage() {
    final appliedJobs = _jobs
        .where((job) => _applied.contains(job.id))
        .toList();
    final savedJobs = _jobs.where((job) => _saved.contains(job.id)).toList();
    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 14, 18, 28),
      children: [
        _pageHeading(
          'Başvurularım',
          'Başvurularının durumunu ve sonraki adımlarını takip et.',
        ),
        _demoBanner(label: 'Örnek başvuru kayıtları'),
        _applicationOverview(appliedJobs.length),
        _sectionTitle(
          'Başvuru takibi',
          trailing: '${appliedJobs.length} başvuru',
        ),
        if (appliedJobs.isEmpty)
          _emptyState(
            'Henüz başvurun yok',
            'İlgini çeken stajları keşfet ve demo başvuru oluştur.',
          )
        else
          ...appliedJobs.map(_applicationCard),
        _sectionTitle('Kaydettiklerin', trailing: '${savedJobs.length} ilan'),
        if (savedJobs.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Text(
              'Kaydettiğin ilanlar burada görünür.',
              style: TextStyle(color: kMuted, fontSize: 12),
            ),
          )
        else
          ...savedJobs.map(_jobCard),
      ],
    );
  }

  Widget _profilePage() {
    if (_employerMode) return _employerPage();
    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 14, 18, 28),
      children: [
        _pageHeading(
          'Profilim',
          'Staj yolculuğunu, bağlantılarını ve gizlilik tercihlerini yönet.',
        ),
        _demoBanner(label: 'Örnek aday profili'),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: kGreen,
            borderRadius: BorderRadius.circular(22),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 27,
                    backgroundColor: const Color(0xFFE2EFCE),
                    child: Text(
                      _initials(_profileName),
                      style: const TextStyle(
                        color: kGreen,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _profileName,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _education,
                          style: const TextStyle(
                            color: Color(0xFFD7E8DF),
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: _editProfile,
                    icon: const Icon(Icons.edit_outlined, color: Colors.white),
                    tooltip: 'Profili düzenle',
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  _profileStat(_applied.length.toString(), 'Başvuru'),
                  _profileStat(_saved.length.toString(), 'Kaydedilen'),
                  _profileStat(_following.length.toString(), 'Bağlantı'),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        _profileSummary(),
        _menuTile(
          Icons.auto_awesome_rounded,
          'Yapay zekâ ile CV oluştur',
          'Bilgilerinden düzenli bir CV taslağı hazırla',
          _openCvBuilder,
        ),
        _sectionTitle('Mesajların', trailing: '${_messages.length} gönderildi'),
        if (_messages.isEmpty)
          _emptyState(
            'Henüz mesaj yok',
            'Bir stajyere deneyimini sorarak başlayabilirsin.',
          )
        else
          ..._messages.reversed.take(4).map(_messageCard),
        _sectionTitle('Güven ve hesap'),
        _menuTile(
          Icons.verified_user_outlined,
          _verified
              ? 'Deneyimin demo olarak doğrulandı'
              : 'Staj deneyimini doğrula',
          'Anonim değerlendirme akışını dene',
          _verifyExperience,
        ),
        _menuTile(
          Icons.business_outlined,
          'Firma paneline geç',
          'İlanları ve örnek başvuruları yönet',
          () => setState(() => _employerMode = true),
        ),
        _menuTile(
          Icons.lock_outline_rounded,
          'Gizlilik tercihleri',
          'Anonim paylaşım ve profil görünürlüğü',
          () => _toast('Gizlilik ayarları demo sürümünde'),
        ),
        _menuTile(
          Icons.help_outline_rounded,
          'Yardım ve güvenlik',
          'Topluluk ve güvenli paylaşım notları',
          () => _toast('Bu alan prototipte örnek içerik gösteriyor'),
        ),
        _privacyNote(
          'Demo verileri bu oturumda bellekte tutulur. Gerçek hesap, doğrulama servisi veya sunucu bağlantısı yoktur.',
        ),
      ],
    );
  }

  Widget _employerPage() {
    final companyJobs = _jobs.where((job) => job.company == 'ArkaLab').toList();
    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 14, 18, 28),
      children: [
        TextButton.icon(
          onPressed: () => setState(() => _employerMode = false),
          icon: const Icon(Icons.arrow_back),
          label: const Text('Aday profiline dön'),
          style: TextButton.styleFrom(alignment: Alignment.centerLeft),
        ),
        _pageHeading(
          'Firma paneli',
          'ArkaLab hesabı · ilanları ve adayları yönet.',
        ),
        _demoBanner(label: 'Örnek firma hesabı'),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: kGreen,
            borderRadius: BorderRadius.circular(21),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _EmployerStat(value: '1', label: 'Açık ilan'),
              _EmployerStat(value: '7', label: 'Örnek başvuru'),
              _EmployerStat(value: '86%', label: 'Yanıt oranı'),
            ],
          ),
        ),
        const SizedBox(height: 12),
        FilledButton.icon(
          onPressed: _newListing,
          icon: const Icon(Icons.add),
          label: const Text('Yeni staj ilanı oluştur'),
        ),
        _sectionTitle('İlanların', trailing: '${companyJobs.length} açık'),
        ...companyJobs.map(_jobCard),
        _sectionTitle('Son başvurular'),
        _applicantCard(
          'Ayşe Yılmaz',
          'Endüstriyel Tasarım · yeni başvuru',
          'Yeni',
        ),
        _applicantCard(
          'Mert Kaya',
          'Ürün Tasarımı · ön değerlendirme',
          'İnceleniyor',
        ),
        _privacyNote(
          'Firma panelindeki adaylar ve başvurular prototip için oluşturulmuş örnek veridir.',
        ),
      ],
    );
  }

  Widget _searchField() => TextField(
    onChanged: (value) => setState(() => _query = value),
    decoration: InputDecoration(
      hintText: 'Pozisyon veya şirket ara',
      prefixIcon: const Icon(Icons.search_rounded, color: kGreen),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(color: kLine),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(color: kLine),
      ),
    ),
  );

  Widget _filterChips() {
    final filters = ['Tümü', ..._jobs.map((job) => job.category).toSet()];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: filters
            .map(
              (filter) => Padding(
                padding: const EdgeInsets.only(right: 7),
                child: ChoiceChip(
                  label: Text(
                    filter,
                    style: TextStyle(
                      fontSize: 11,
                      color: _filter == filter ? Colors.white : kMuted,
                    ),
                  ),
                  selected: _filter == filter,
                  selectedColor: kGreen,
                  backgroundColor: Colors.white,
                  side: BorderSide(color: _filter == filter ? kGreen : kLine),
                  onSelected: (_) => setState(() => _filter = filter),
                ),
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _communityCompanyChips() {
    final companies = ['Tümü', ..._jobs.map((job) => job.company).toSet()];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: companies
            .map(
              (company) => Padding(
                padding: const EdgeInsets.only(right: 7),
                child: ChoiceChip(
                  label: Text(company),
                  selected: _communityCompanyFilter == company,
                  selectedColor: kGreen,
                  labelStyle: TextStyle(
                    fontSize: 10,
                    color: _communityCompanyFilter == company
                        ? Colors.white
                        : kMuted,
                  ),
                  side: BorderSide(
                    color: _communityCompanyFilter == company ? kGreen : kLine,
                  ),
                  onSelected: (_) =>
                      setState(() => _communityCompanyFilter = company),
                ),
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _jobCard(Internship job) {
    final saved = _saved.contains(job.id);
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: kLine),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () => _showJob(job),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _companyAvatar(job.initial, job.company),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                job.company,
                                style: const TextStyle(
                                  color: kMuted,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            const SizedBox(width: 4),
                            const Icon(
                              Icons.verified_rounded,
                              color: kGreen,
                              size: 14,
                            ),
                          ],
                        ),
                        const SizedBox(height: 3),
                        Text(
                          job.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      setState(() {
                        if (saved) {
                          _saved.remove(job.id);
                        } else {
                          _saved.add(job.id);
                        }
                      });
                    },
                    icon: Icon(
                      saved
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_border_rounded,
                      color: saved ? Colors.deepOrange : kMuted,
                    ),
                    tooltip: saved ? 'Kaydedildi' : 'Kaydet',
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  _tag(job.category),
                  _tag(job.location),
                  _tag(job.duration),
                  _tag(job.pay, green: true),
                ],
              ),
              const Divider(height: 20),
              Row(
                children: [
                  const Icon(
                    Icons.star_rounded,
                    color: Color(0xFFC2803B),
                    size: 16,
                  ),
                  Text(
                    ' ${job.rating}',
                    style: const TextStyle(
                      color: Color(0xFFC2803B),
                      fontWeight: FontWeight.w800,
                      fontSize: 11,
                    ),
                  ),
                  Text(
                    '  ·  ${job.responses} örnek ilgi',
                    style: const TextStyle(color: kMuted, fontSize: 10),
                  ),
                  const Spacer(),
                  const Icon(
                    Icons.arrow_forward_rounded,
                    color: kGreen,
                    size: 17,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _memberCard(Member member) {
    final connected = _following.contains(member.id);
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(17),
        side: const BorderSide(color: kLine),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: member.color,
                  child: Text(
                    member.initials,
                    style: const TextStyle(
                      color: kInk,
                      fontWeight: FontWeight.w800,
                      fontSize: 11,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        member.name,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        member.role,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 10, color: kMuted),
                      ),
                      Text(
                        member.company,
                        style: const TextStyle(fontSize: 10, color: kMuted),
                      ),
                    ],
                  ),
                ),
                _demoBadge(member.verified ? 'Doğrulama örneği' : 'Staj adayı'),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              member.about,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: kMuted, fontSize: 11, height: 1.45),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 5,
              runSpacing: 5,
              children: member.skills
                  .take(3)
                  .map((skill) => _tag(skill))
                  .toList(),
            ),
            const SizedBox(height: 9),
            Row(
              children: [
                OutlinedButton(
                  onPressed: () => _toggleFollow(member),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: connected ? kMuted : kGreen,
                    side: const BorderSide(color: kLine),
                    visualDensity: VisualDensity.compact,
                  ),
                  child: Text(connected ? 'Bağlantı kuruldu' : 'Bağlantı kur'),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () => _showMember(member),
                  child: const Text('Profili gör'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _questionCard(CommunityQuestion question) => Card(
    margin: const EdgeInsets.only(bottom: 10),
    elevation: 0,
    color: Colors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(17),
      side: const BorderSide(color: kLine),
    ),
    child: Padding(
      padding: const EdgeInsets.all(15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _companyAvatar(
                question.company[0],
                question.company,
                small: true,
              ),
              const SizedBox(width: 7),
              Text(
                question.company,
                style: const TextStyle(
                  color: kMuted,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Text('  ·  ', style: TextStyle(color: kMuted)),
              Text(
                question.time,
                style: const TextStyle(color: kMuted, fontSize: 10),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            question.title,
            style: const TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 14,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            question.body,
            style: const TextStyle(color: kMuted, fontSize: 11, height: 1.45),
          ),
          const SizedBox(height: 11),
          Row(
            children: [
              _tag(question.anonymous ? 'Anonim soru' : 'Topluluk sorusu'),
              const Spacer(),
              TextButton(
                onPressed: () => _showAnswers(question),
                child: Text('${question.answers.length} yanıtı gör'),
              ),
            ],
          ),
        ],
      ),
    ),
  );

  Widget _applicationCard(Internship job) {
    final status = _applicationStages[job.id] ?? 'İncelemede';
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: kLine),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _companyAvatar(job.initial, job.company),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        job.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        '${job.company} · ${job.location}',
                        style: const TextStyle(fontSize: 10, color: kMuted),
                      ),
                    ],
                  ),
                ),
                _tag(status, green: true),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.check_circle_rounded, color: kGreen, size: 16),
                const SizedBox(width: 6),
                const Expanded(
                  child: Text(
                    'Başvurun iletildi · sonraki adım firma dönüşü',
                    style: TextStyle(fontSize: 10, color: kMuted),
                  ),
                ),
              ],
            ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: () => _withdrawApplication(job),
                icon: const Icon(Icons.undo_rounded, size: 15),
                label: const Text('Başvuruyu geri çek'),
                style: TextButton.styleFrom(
                  foregroundColor: const Color(0xFF9A5146),
                  visualDensity: VisualDensity.compact,
                  textStyle: const TextStyle(fontSize: 10),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _withdrawApplication(Internship job) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Başvuruyu geri çek?'),
        content: Text(
          '${job.company} için yaptığın demo başvurusu takip listesinden kaldırılacak.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Vazgeç'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFF9A5146),
            ),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Geri çek'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    setState(() {
      _applied.remove(job.id);
      _applicationStages.remove(job.id);
    });
    _toast('Demo başvurun geri çekildi');
  }

  Widget _messageCard(LocalMessage message) => Card(
    margin: const EdgeInsets.only(bottom: 8),
    elevation: 0,
    color: Colors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(14),
      side: const BorderSide(color: kLine),
    ),
    child: ListTile(
      leading: CircleAvatar(
        backgroundColor: const Color(0xFFE1EFE4),
        child: Text(
          message.initials,
          style: const TextStyle(
            color: kGreen,
            fontSize: 10,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      title: Text(
        message.name,
        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
      ),
      subtitle: Text(
        message.text,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontSize: 10),
      ),
      trailing: const Text(
        'Az önce',
        style: TextStyle(fontSize: 9, color: kMuted),
      ),
    ),
  );

  Widget _profileSummary() => Card(
    elevation: 0,
    color: Colors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(17),
      side: const BorderSide(color: kLine),
    ),
    child: Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Expanded(
                child: Text(
                  'Profil özeti',
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 12),
                ),
              ),
              Text(
                'Hazır',
                style: TextStyle(
                  color: kGreen,
                  fontWeight: FontWeight.w700,
                  fontSize: 11,
                ),
              ),
            ],
          ),
          const SizedBox(height: 9),
          Text(
            _about,
            style: const TextStyle(color: kMuted, fontSize: 11, height: 1.45),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 5,
            children: _skills.map((skill) => _tag(skill)).toList(),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: _editProfile,
              icon: const Icon(Icons.edit_outlined, size: 15),
              label: const Text('Profili düzenle'),
            ),
          ),
        ],
      ),
    ),
  );

  Widget _featuredExperience() => Card(
    elevation: 0,
    color: const Color(0xFFF0F4E9),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(18),
      side: const BorderSide(color: Color(0xFFE4EADC)),
    ),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: demoMembers[0].color,
                child: const Text(
                  'DK',
                  style: TextStyle(
                    color: kInk,
                    fontWeight: FontWeight.w800,
                    fontSize: 10,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Derya Koç · Ürün Tasarımcısı',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      'ArkaLab’de staj yaptı · örnek profil',
                      style: TextStyle(fontSize: 9, color: kMuted),
                    ),
                  ],
                ),
              ),
              _demoBadge('Demo'),
            ],
          ),
          const SizedBox(height: 11),
          const Text(
            '“İlk haftadan itibaren tasarım kararlarının içine dahil oldum. Haftalık mentor görüşmeleri gerçekten işe yarıyor.”',
            style: TextStyle(
              color: Color(0xFF46584F),
              fontSize: 12,
              height: 1.5,
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () => _showMember(demoMembers[0]),
              child: const Text('Derya’nın profilini gör'),
            ),
          ),
        ],
      ),
    ),
  );

  Widget _companyAvatar(String initial, String company, {bool small = false}) {
    final color = company == 'Nova Teknoloji'
        ? const Color(0xFFFBE8DF)
        : company == 'Yeşil Etki'
        ? const Color(0xFFE1EFE4)
        : const Color(0xFFE8EDFF);
    return Container(
      width: small ? 25 : 42,
      height: small ? 25 : 42,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(small ? 8 : 14),
      ),
      child: Center(
        child: Text(
          initial,
          style: TextStyle(
            fontWeight: FontWeight.w800,
            color: kGreen,
            fontSize: small ? 9 : 13,
          ),
        ),
      ),
    );
  }

  Widget _companyMetric(IconData icon, String label) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
    decoration: BoxDecoration(
      color: const Color(0xFFF2F6F0),
      borderRadius: BorderRadius.circular(13),
      border: Border.all(color: kLine),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: kGreen, size: 15),
        const SizedBox(width: 5),
        Text(
          label,
          style: const TextStyle(
            color: kInk,
            fontSize: 10,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    ),
  );

  Widget _tag(String text, {bool green = false}) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
    decoration: BoxDecoration(
      color: green ? const Color(0xFFEDF6EB) : const Color(0xFFF1F4F1),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Text(
      text,
      style: TextStyle(
        color: green ? const Color(0xFF417544) : const Color(0xFF66746D),
        fontSize: 9,
        fontWeight: FontWeight.w700,
      ),
    ),
  );

  Widget _demoBadge(String text) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 5),
    decoration: BoxDecoration(
      color: const Color(0xFFE8F0E4),
      borderRadius: BorderRadius.circular(99),
    ),
    child: Text(
      text,
      style: const TextStyle(
        color: Color(0xFF55744F),
        fontSize: 8,
        fontWeight: FontWeight.w800,
      ),
    ),
  );

  Widget _demoBanner({String label = 'Demo verisi'}) => Container(
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
      color: const Color(0xFFF0F4EB),
      borderRadius: BorderRadius.circular(13),
      border: Border.all(color: const Color(0xFFE4EADF)),
    ),
    child: Row(
      children: [
        _demoBadge(label),
        const SizedBox(width: 8),
        const Expanded(
          child: Text(
            'Profiller, şirketler ve puanlar örnek içeriktir.',
            style: TextStyle(fontSize: 9, color: kMuted),
          ),
        ),
      ],
    ),
  );

  Widget _pageHeading(String title, String description) => Padding(
    padding: const EdgeInsets.only(bottom: 15),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'STAJERA',
          style: TextStyle(
            color: kGreen,
            fontSize: 9,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          title,
          style: const TextStyle(
            fontSize: 24,
            color: kInk,
            fontWeight: FontWeight.w800,
            height: 1.15,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          description,
          style: const TextStyle(fontSize: 11, color: kMuted, height: 1.45),
        ),
      ],
    ),
  );

  Widget _journeyCard() => Container(
    padding: const EdgeInsets.all(15),
    decoration: BoxDecoration(
      color: const Color(0xFFE9F1E9),
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: const Color(0xFFDCE8DC)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.route_rounded, color: kGreen, size: 18),
            const SizedBox(width: 7),
            const Expanded(
              child: Text(
                'Staj yolculuğun',
                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
              ),
            ),
            Text(
              _skills.length >= 3 ? '%80 tamamlandı' : '%55 tamamlandı',
              style: const TextStyle(
                color: kGreen,
                fontWeight: FontWeight.w800,
                fontSize: 10,
              ),
            ),
          ],
        ),
        const SizedBox(height: 9),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: _skills.length >= 3 ? .8 : .55,
            minHeight: 6,
            backgroundColor: Colors.white,
            color: kGreen,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Profilini güçlendir, deneyimini görünür kıl.',
          style: TextStyle(color: kMuted, fontSize: 10),
        ),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton.icon(
            onPressed: _openCvBuilder,
            icon: const Icon(Icons.auto_awesome_rounded, size: 15),
            label: const Text('CV taslağı hazırla'),
            style: TextButton.styleFrom(
              visualDensity: VisualDensity.compact,
              textStyle: const TextStyle(fontSize: 10),
            ),
          ),
        ),
      ],
    ),
  );

  Widget _applicationOverview(int count) => Container(
    margin: const EdgeInsets.only(top: 8),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: kGreen,
      borderRadius: BorderRadius.circular(19),
    ),
    child: Row(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: .14),
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Icon(Icons.work_history_rounded, color: kLime),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$count aktif başvuru',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 3),
              const Text(
                'Durumlarını takip et, kararını dilediğinde güncelle.',
                style: TextStyle(color: Color(0xFFD7E8DF), fontSize: 10),
              ),
            ],
          ),
        ),
      ],
    ),
  );

  Widget _sectionTitle(
    String title, {
    String? action,
    String? trailing,
    VoidCallback? onTap,
  }) => Padding(
    padding: const EdgeInsets.fromLTRB(0, 19, 0, 10),
    child: Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: kInk,
            ),
          ),
        ),
        if (trailing != null)
          Text(trailing, style: const TextStyle(fontSize: 9, color: kMuted)),
        if (action != null)
          TextButton(
            onPressed: onTap,
            child: Text(action, style: const TextStyle(fontSize: 10)),
          ),
      ],
    ),
  );

  Widget _emptyState(String title, String body) => Container(
    padding: const EdgeInsets.all(22),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(17),
      border: Border.all(color: kLine),
    ),
    child: Column(
      children: [
        const Icon(Icons.search_off_rounded, color: kMuted, size: 28),
        const SizedBox(height: 7),
        Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
        ),
        const SizedBox(height: 4),
        Text(
          body,
          textAlign: TextAlign.center,
          style: const TextStyle(color: kMuted, fontSize: 10),
        ),
      ],
    ),
  );

  Widget _privacyNote(String text) => Container(
    margin: const EdgeInsets.only(top: 12),
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: const Color(0xFFEEF4EE),
      borderRadius: BorderRadius.circular(13),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.lock_outline_rounded, color: kGreen, size: 17),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(color: kMuted, fontSize: 9, height: 1.45),
          ),
        ),
      ],
    ),
  );

  Widget _profileStat(String value, String label) => Expanded(
    child: Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 17,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          label,
          style: const TextStyle(color: Color(0xFFD0E3D8), fontSize: 9),
        ),
      ],
    ),
  );

  Widget _menuTile(
    IconData icon,
    String title,
    String subtitle,
    VoidCallback onTap,
  ) => Card(
    margin: const EdgeInsets.only(bottom: 8),
    elevation: 0,
    color: Colors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(15),
      side: const BorderSide(color: kLine),
    ),
    child: ListTile(
      onTap: onTap,
      leading: CircleAvatar(
        backgroundColor: const Color(0xFFEDF4EE),
        child: Icon(icon, color: kGreen, size: 18),
      ),
      title: Text(
        title,
        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
      ),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 9)),
      trailing: const Icon(Icons.chevron_right_rounded, color: kMuted),
    ),
  );

  Widget _applicantCard(String name, String detail, String status) => Card(
    margin: const EdgeInsets.only(bottom: 8),
    elevation: 0,
    color: Colors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(14),
      side: const BorderSide(color: kLine),
    ),
    child: ListTile(
      leading: CircleAvatar(
        backgroundColor: const Color(0xFFE5EFE6),
        child: Text(
          _initials(name),
          style: const TextStyle(
            color: kGreen,
            fontWeight: FontWeight.w700,
            fontSize: 10,
          ),
        ),
      ),
      title: Text(
        name,
        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
      ),
      subtitle: Text(detail, style: const TextStyle(fontSize: 9)),
      trailing: Text(
        status,
        style: const TextStyle(
          fontSize: 9,
          color: kGreen,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
  );

  void _toggleFollow(Member member) {
    setState(() {
      if (!_following.add(member.id)) _following.remove(member.id);
    });
    _toast(
      _following.contains(member.id)
          ? 'Bağlantı kuruldu'
          : 'Bağlantı kaldırıldı',
    );
  }

  Future<void> _showJob(Internship job) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      builder: (sheetContext) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 38,
                  height: 4,
                  decoration: BoxDecoration(
                    color: kLine,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  _companyAvatar(job.initial, job.company),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          job.company,
                          style: const TextStyle(color: kMuted, fontSize: 11),
                        ),
                        Text(
                          job.title,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => setState(() {
                      _saved.add(job.id);
                    }),
                    icon: const Icon(Icons.bookmark_border_rounded),
                    tooltip: 'Kaydet',
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  _tag(job.category),
                  _tag(job.location),
                  _tag(job.duration),
                  _tag(job.pay, green: true),
                ],
              ),
              const SizedBox(height: 15),
              _detailCard('Staj koşulları', [
                'Süre: ${job.duration}',
                'Kontenjan: 2 kişi',
                'Çalışma şekli: ${job.location}',
                'Ücret / destek: ${job.pay}',
                'Sigorta: Okul ile birlikte planlanır',
              ]),
              _detailCard('Bu rolde neler yapacaksın?', [job.about]),
              _detailCard('Aranan özellikler', [job.requirements]),
              _detailCard('Başvuru süreci', [job.timeline]),
              _privacyNote(
                'Profil bilgileri yalnızca başvuru akışında paylaşılır. Bu ekrandaki işlemler demo amaçlıdır.',
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _applied.contains(job.id)
                      ? null
                      : () => _applyForJob(job, sheetContext),
                  icon: const Icon(Icons.arrow_forward_rounded),
                  label: Text(
                    _applied.contains(job.id) ? 'Başvurun alındı' : 'Başvur',
                  ),
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(sheetContext);
                  _showCompany(job.company);
                },
                child: const Text('Şirket profilini gör'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _applyForJob(Internship job, BuildContext sheetContext) async {
    final motivationController = TextEditingController();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        scrollable: true,
        title: Text('${job.company} başvurusu'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.person_rounded, color: kGreen),
              title: Text(_profileName),
              subtitle: Text(_education, maxLines: 2),
            ),
            TextField(
              controller: motivationController,
              maxLines: 3,
              maxLength: 240,
              decoration: const InputDecoration(
                labelText: 'Kısa motivasyon notu',
                hintText: 'Bu stajda neden yer almak istiyorsun?',
                alignLabelWithHint: true,
              ),
            ),
            const Text(
              'Başvuru ve profil paylaşımı bu prototipte demo olarak işlenir.',
              style: TextStyle(color: kMuted, fontSize: 10),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Düzenlemeye dön'),
          ),
          FilledButton.icon(
            onPressed: () => Navigator.pop(dialogContext, true),
            icon: const Icon(Icons.send_rounded, size: 17),
            label: const Text('Demo başvuru gönder'),
          ),
        ],
      ),
    );
    motivationController.dispose();
    if (confirmed != true || !mounted || !sheetContext.mounted) return;
    setState(() {
      _applied.add(job.id);
      _applicationStages[job.id] = 'Yeni başvuru';
    });
    Navigator.pop(sheetContext);
    _toast('Demo başvurun oluşturuldu');
  }

  Widget _detailCard(String title, List<String> lines) => Card(
    margin: const EdgeInsets.only(bottom: 10),
    elevation: 0,
    color: kPaper,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
    child: Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
          ),
          const SizedBox(height: 8),
          ...lines.map(
            (line) => Padding(
              padding: const EdgeInsets.only(bottom: 5),
              child: Text(
                line,
                style: const TextStyle(
                  color: kMuted,
                  fontSize: 11,
                  height: 1.45,
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );

  Future<void> _showCompany(String company) async {
    final jobs = _jobs.where((job) => job.company == company).toList();
    final companyReviews = _reviews
        .where((review) => review.company == company)
        .toList();
    final people = demoMembers
        .where((member) => member.company == company && member.verified)
        .toList();
    final question = _questions.firstWhere(
      (item) => item.company == company,
      orElse: () => _questions.first,
    );
    final review = _reviews.firstWhere(
      (item) => item.company == company,
      orElse: () => demoReviews.first,
    );
    final averageRating = companyReviews.isEmpty
        ? '—'
        : (companyReviews
                      .map((review) => review.mentor + review.team)
                      .reduce((left, right) => left + right) /
                  (companyReviews.length * 2))
              .toStringAsFixed(1);
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      builder: (sheetContext) => SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 24),
          children: [
            Center(
              child: Container(
                width: 38,
                height: 4,
                decoration: BoxDecoration(
                  color: kLine,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            const SizedBox(height: 16),
            _demoBanner(label: 'Örnek şirket profili'),
            const SizedBox(height: 10),
            Text(
              company,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
            ),
            const Text(
              'Örnek firma profili · demo şirket verisi',
              style: TextStyle(color: kMuted, fontSize: 10),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 7,
              runSpacing: 7,
              children: [
                _companyMetric(Icons.star_rounded, '$averageRating / 5'),
                _companyMetric(
                  Icons.rate_review_outlined,
                  '${companyReviews.length} örnek deneyim',
                ),
                _companyMetric(
                  Icons.work_outline_rounded,
                  '${jobs.length} açık fırsat',
                ),
              ],
            ),
            const SizedBox(height: 10),
            _detailCard('Şirket profili', [
              'Mentor puanı: ${review.mentor} / 5 · Ekip puanı: ${review.team} / 5',
              '${people.length} deneyimli örnek profili bu şirkette staj yapmış olarak listelenir.',
              'Alım koşulları, kontenjan ve süreç her ilanda ayrıca açıklanır.',
            ]),
            if (jobs.isNotEmpty) ...[
              _sectionTitle('Açık staj fırsatları'),
              ...jobs.map(_jobCard),
              _detailCard('Alım koşulları', [
                jobs.first.requirements,
                jobs.first.timeline,
              ]),
            ],
            if (people.isNotEmpty) ...[
              _sectionTitle('Bu şirkette staj yapmış kişiler'),
              ...people.map(_memberCard),
            ],
            _sectionTitle('Anonim deneyim'),
            _detailCard('Örnek eski stajyer yorumu', [review.text]),
            _questionCard(question),
            FilledButton.tonal(
              onPressed: () {
                Navigator.pop(sheetContext);
                _writeReview(company);
              },
              child: const Text('Anonim değerlendirme yaz'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(sheetContext);
                _askQuestion(company);
              },
              child: const Text('Bu şirket hakkında topluluğa sor'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showMember(Member member) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      builder: (sheetContext) => StatefulBuilder(
        builder: (context, setSheetState) {
          final connected = _following.contains(member.id);
          return SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
              children: [
                Center(
                  child: Container(
                    width: 38,
                    height: 4,
                    decoration: BoxDecoration(
                      color: kLine,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    CircleAvatar(
                      radius: 32,
                      backgroundColor: member.color,
                      child: Text(
                        member.initials,
                        style: const TextStyle(
                          color: kInk,
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _demoBadge(
                            member.verified ? 'Doğrulama örneği' : 'Staj adayı',
                          ),
                          const SizedBox(height: 5),
                          Text(
                            member.name,
                            style: const TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            '${member.role} · ${member.company}',
                            style: const TextStyle(fontSize: 10, color: kMuted),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                _detailCard('Eğitim ve konum', [
                  member.school,
                  member.location,
                ]),
                _detailCard('Staj deneyimi', [
                  member.internship,
                  member.availability,
                ]),
                _detailCard('Hakkımda', [member.about]),
                _detailCard('Paylaşmak istediği öneri', ['“${member.advice}”']),
                _detailCard('Beceriler', member.skills),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          _toggleFollow(member);
                          setSheetState(() {});
                        },
                        child: Text(
                          connected ? 'Bağlantı kuruldu' : 'Bağlantı kur',
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: () {
                          Navigator.pop(sheetContext);
                          _sendMessage(member);
                        },
                        icon: const Icon(Icons.chat_bubble_outline_rounded),
                        label: Text(
                          member.verified ? 'Deneyimini sor' : 'Mesaj gönder',
                        ),
                      ),
                    ),
                  ],
                ),
                _privacyNote(
                  'Bu profil prototip için oluşturulmuş örnek içeriktir. Rozet gerçek doğrulama anlamına gelmez.',
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _sendMessage(Member member) async {
    final controller = TextEditingController();
    final sent = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('${member.name}’e mesaj'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${member.role} · ${member.company}',
              style: const TextStyle(color: kMuted, fontSize: 11),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: controller,
              maxLines: 4,
              maxLength: 500,
              decoration: const InputDecoration(
                hintText: 'Staj deneyimi hakkında ne öğrenmek istiyorsun?',
              ),
            ),
            const Text(
              'Mesaj yalnızca bu demo oturumunda saklanır.',
              style: TextStyle(color: kMuted, fontSize: 9),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Vazgeç'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Gönder'),
          ),
        ],
      ),
    );
    final text = controller.text.trim();
    controller.dispose();
    if (sent == true && text.length >= 8) {
      setState(() {
        _messages.add(LocalMessage(member.name, member.initials, text));
      });
      _toast('Demo mesajı profiline eklendi');
    } else if (sent == true) {
      _toast('Mesajını en az 8 karakterle yaz');
    }
  }

  Future<void> _showAnswers(CommunityQuestion question) async {
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      builder: (sheetContext) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.all(18),
          children: [
            Text(
              question.title,
              style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
            ),
            const SizedBox(height: 10),
            if (question.answers.isEmpty)
              const Text(
                'Bu soruya henüz yanıt yok.',
                style: TextStyle(color: kMuted, fontSize: 12),
              )
            else
              ...question.answers.map(
                (answer) => _detailCard(answer.name, [
                  '${answer.role} · örnek yanıt',
                  answer.text,
                ]),
              ),
            _privacyNote(
              'Bu yanıtlar prototipte gösterilen örnek içeriklerdir.',
            ),
            TextButton(
              onPressed: () => Navigator.pop(sheetContext),
              child: const Text('Kapat'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _askQuestion([String? presetCompany]) async {
    final controller = TextEditingController();
    String company = presetCompany ?? _jobs.first.company;
    bool anonymous = true;
    final submitted = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Topluluğa sor'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String>(
                  initialValue: company,
                  decoration: const InputDecoration(labelText: 'Şirket'),
                  items: _jobs
                      .map((job) => job.company)
                      .toSet()
                      .map(
                        (name) =>
                            DropdownMenuItem(value: name, child: Text(name)),
                      )
                      .toList(),
                  onChanged: (value) => setDialogState(() {
                    company = value ?? company;
                  }),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: controller,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    labelText: 'Sorun',
                    hintText: 'Staj deneyimi hakkında ne öğrenmek istiyorsun?',
                  ),
                ),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  value: anonymous,
                  onChanged: (value) => setDialogState(() {
                    anonymous = value ?? true;
                  }),
                  title: const Text(
                    'Anonim paylaş',
                    style: TextStyle(fontSize: 11),
                  ),
                  controlAffinity: ListTileControlAffinity.leading,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Vazgeç'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Paylaş'),
            ),
          ],
        ),
      ),
    );
    final text = controller.text.trim();
    controller.dispose();
    if (submitted == true && text.isNotEmpty) {
      setState(() {
        _questions.insert(
          0,
          CommunityQuestion(
            id: 'local-${DateTime.now().millisecondsSinceEpoch}',
            company: company,
            title: text,
            body: 'Yanıt bekliyor · demo topluluk paylaşımı',
            anonymous: anonymous,
            time: 'Şimdi',
            answers: const [],
          ),
        );
        _selectedTab = 2;
      });
    } else if (submitted == true) {
      _toast('Önce sorunu yaz');
    }
  }

  Future<void> _writeReview(String company) async {
    if (!_verified) {
      await _verifyExperience();
      return;
    }
    final controller = TextEditingController();
    int mentor = 5;
    int team = 5;
    final submitted = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text('$company deneyimini paylaş'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<int>(
                  initialValue: mentor,
                  decoration: const InputDecoration(
                    labelText: 'Mentorluk puanı',
                  ),
                  items: [5, 4, 3, 2, 1]
                      .map(
                        (value) => DropdownMenuItem(
                          value: value,
                          child: Text('$value / 5'),
                        ),
                      )
                      .toList(),
                  onChanged: (value) => setDialogState(() {
                    mentor = value ?? 5;
                  }),
                ),
                DropdownButtonFormField<int>(
                  initialValue: team,
                  decoration: const InputDecoration(labelText: 'Ekip puanı'),
                  items: [5, 4, 3, 2, 1]
                      .map(
                        (value) => DropdownMenuItem(
                          value: value,
                          child: Text('$value / 5'),
                        ),
                      )
                      .toList(),
                  onChanged: (value) => setDialogState(() {
                    team = value ?? 5;
                  }),
                ),
                TextField(
                  controller: controller,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    labelText: 'Anonim deneyimin',
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Vazgeç'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Paylaş'),
            ),
          ],
        ),
      ),
    );
    final text = controller.text.trim();
    controller.dispose();
    if (submitted == true && text.length >= 15) {
      setState(() {
        _reviews.add(Review(company, text, mentor, team, false));
      });
      _toast('Demo değerlendirmen eklendi');
    } else if (submitted == true) {
      _toast('Deneyimini biraz daha ayrıntılı yaz');
    }
  }

  Future<void> _verifyExperience() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Staj deneyimini doğrula'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Doğrulama seçenekleri: staj belgesi, şirket onay kodu veya kurumsal e-posta.',
            ),
            SizedBox(height: 10),
            Text(
              'Bu Flutter prototipinde gerçek belge yükleme veya şirket kontrolü yapılmaz.',
              style: TextStyle(color: kMuted, fontSize: 11),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Vazgeç'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Demo akışını göster'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      setState(() {
        _verified = true;
      });
      _toast('Demo doğrulaması tamamlandı');
    }
  }

  Future<void> _openCvBuilder() async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => CvBuilderPage(
          name: _profileName,
          education: _education,
          about: _about,
          skills: List<String>.of(_skills),
        ),
      ),
    );
  }

  Future<void> _editProfile() async {
    final nameController = TextEditingController(text: _profileName);
    final educationController = TextEditingController(text: _education);
    final aboutController = TextEditingController(text: _about);
    final skillsController = TextEditingController(text: _skills.join(', '));
    final saved = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Profilini düzenle'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Ad soyad'),
              ),
              TextField(
                controller: educationController,
                decoration: const InputDecoration(labelText: 'Okul ve bölüm'),
              ),
              TextField(
                controller: aboutController,
                maxLines: 3,
                decoration: const InputDecoration(labelText: 'Hakkında'),
              ),
              TextField(
                controller: skillsController,
                decoration: const InputDecoration(
                  labelText: 'Beceriler · virgülle ayır',
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Vazgeç'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Kaydet'),
          ),
        ],
      ),
    );
    if (saved == true && nameController.text.trim().isNotEmpty) {
      setState(() {
        _profileName = nameController.text.trim();
        _education = educationController.text.trim();
        _about = aboutController.text.trim();
        _skills = skillsController.text
            .split(',')
            .map((skill) => skill.trim())
            .where((skill) => skill.isNotEmpty)
            .take(5)
            .toList();
      });
      _toast('Profil bu oturumda güncellendi');
    }
    nameController.dispose();
    educationController.dispose();
    aboutController.dispose();
    skillsController.dispose();
  }

  Future<void> _showFilters() async {
    await showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Fırsat filtreleri',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 10),
              const Text(
                'Çalışma biçimi ve ücret filtreleri prototipte örnek arayüzdür.',
                style: TextStyle(color: kMuted, fontSize: 11),
              ),
              const SizedBox(height: 12),
              _filterChips(),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () => Navigator.pop(sheetContext),
                child: const Text('Uygula'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _newListing() async {
    final titleController = TextEditingController();
    final locationController = TextEditingController();
    final payController = TextEditingController();
    final durationController = TextEditingController();
    String category = 'Yazılım';
    final created = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Yeni staj ilanı'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleController,
                  decoration: const InputDecoration(labelText: 'Pozisyon'),
                ),
                DropdownButtonFormField<String>(
                  initialValue: category,
                  decoration: const InputDecoration(labelText: 'Alan'),
                  items: const ['Yazılım', 'Tasarım', 'İş geliştirme']
                      .map(
                        (value) =>
                            DropdownMenuItem(value: value, child: Text(value)),
                      )
                      .toList(),
                  onChanged: (value) => setDialogState(() {
                    category = value ?? category;
                  }),
                ),
                TextField(
                  controller: locationController,
                  decoration: const InputDecoration(labelText: 'Lokasyon'),
                ),
                TextField(
                  controller: payController,
                  decoration: const InputDecoration(
                    labelText: 'Ücret / destek',
                  ),
                ),
                TextField(
                  controller: durationController,
                  decoration: const InputDecoration(labelText: 'Süre'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Vazgeç'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('İlan oluştur'),
            ),
          ],
        ),
      ),
    );
    if (created == true &&
        titleController.text.trim().isNotEmpty &&
        locationController.text.trim().isNotEmpty) {
      setState(() {
        _jobs.add(
          Internship(
            id: 'local-${DateTime.now().millisecondsSinceEpoch}',
            company: 'ArkaLab',
            initial: 'A',
            title: titleController.text.trim(),
            category: category,
            location: locationController.text.trim(),
            duration: durationController.text.trim().isEmpty
                ? 'Belirtilmedi'
                : durationController.text.trim(),
            pay: payController.text.trim().isEmpty
                ? 'Ücret bilgisi bekleniyor'
                : payController.text.trim(),
            rating: '—',
            responses: 0,
            about:
                'Yeni demo ilanı · ayrıntılar firma panelinden tamamlanacak.',
            requirements: 'İlan koşulları düzenlenecek',
            timeline: 'Süreç takvimi eklenecek',
          ),
        );
      });
      _toast('Demo ilan taslağı oluşturuldu');
    } else if (created == true) {
      _toast('Pozisyonu ve lokasyonu ekle');
    }
    titleController.dispose();
    locationController.dispose();
    payController.dispose();
    durationController.dispose();
  }

  void _toast(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text), behavior: SnackBarBehavior.floating),
    );
  }

  String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    return parts
        .take(2)
        .map((part) => part.isEmpty ? '' : part[0])
        .join()
        .toUpperCase();
  }
}

class CvBuilderPage extends StatefulWidget {
  const CvBuilderPage({
    super.key,
    required this.name,
    required this.education,
    required this.about,
    required this.skills,
  });

  final String name;
  final String education;
  final String about;
  final List<String> skills;

  @override
  State<CvBuilderPage> createState() => _CvBuilderPageState();
}

class _CvBuilderPageState extends State<CvBuilderPage> {
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _targetController;
  late final TextEditingController _educationController;
  late final TextEditingController _aboutController;
  late final TextEditingController _skillsController;
  late final TextEditingController _experienceController;
  late final TextEditingController _projectController;
  String? _summary;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.name);
    _emailController = TextEditingController();
    _targetController = TextEditingController();
    _educationController = TextEditingController(text: widget.education);
    _aboutController = TextEditingController(text: widget.about);
    _skillsController = TextEditingController(text: widget.skills.join(', '));
    _experienceController = TextEditingController();
    _projectController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _targetController.dispose();
    _educationController.dispose();
    _aboutController.dispose();
    _skillsController.dispose();
    _experienceController.dispose();
    _projectController.dispose();
    super.dispose();
  }

  void _createDraft() {
    final name = _nameController.text.trim();
    final target = _targetController.text.trim();
    if (name.isEmpty || target.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Adını ve hedef pozisyonunu ekle.')),
      );
      return;
    }

    final parts = <String>[];
    final education = _educationController.text.trim();
    final about = _aboutController.text.trim();
    final experience = _experienceController.text.trim();
    final project = _projectController.text.trim();
    final skills = _skillsController.text
        .split(',')
        .map((skill) => skill.trim())
        .where((skill) => skill.isNotEmpty)
        .toList();

    if (education.isNotEmpty) {
      parts.add('$education eğitimini sürdürürken');
    }
    parts.add('$target alanında gelişmeyi hedefleyen bir adaydır.');
    if (about.isNotEmpty) parts.add(about);
    if (experience.isNotEmpty) parts.add('Deneyim: $experience');
    if (project.isNotEmpty) parts.add('Öne çıkan çalışma: $project');
    if (skills.isNotEmpty) {
      parts.add('Yetkinlikleri: ${skills.join(', ')}.');
    }

    setState(() => _summary = '$name, ${parts.join(' ')}');
  }

  String get _cvText {
    final sections = <String>[
      _nameController.text.trim(),
      if (_emailController.text.trim().isNotEmpty) _emailController.text.trim(),
      if (_targetController.text.trim().isNotEmpty)
        'Hedef pozisyon: ${_targetController.text.trim()}',
      if (_summary != null) 'PROFİL ÖZETİ\n${_summary!}',
      if (_educationController.text.trim().isNotEmpty)
        'EĞİTİM\n${_educationController.text.trim()}',
      if (_experienceController.text.trim().isNotEmpty)
        'DENEYİM\n${_experienceController.text.trim()}',
      if (_projectController.text.trim().isNotEmpty)
        'PROJELER\n${_projectController.text.trim()}',
      if (_skillsController.text.trim().isNotEmpty)
        'BECERİLER\n${_skillsController.text.trim()}',
    ];
    return sections.join('\n\n');
  }

  Future<void> _copyCv() async {
    await Clipboard.setData(ClipboardData(text: _cvText));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('CV taslağı panoya kopyalandı.')),
    );
  }

  Widget _field(
    String label,
    TextEditingController controller, {
    int lines = 1,
    String? hint,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 11),
      child: TextField(
        controller: controller,
        maxLines: lines,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          alignLabelWithHint: lines > 1,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
    );
  }

  Widget _skillTag(String skill) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
    decoration: BoxDecoration(
      color: const Color(0xFFF1F4F1),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Text(
      skill,
      style: const TextStyle(
        color: Color(0xFF66746D),
        fontSize: 9,
        fontWeight: FontWeight.w700,
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final skills = _skillsController.text
        .split(',')
        .map((skill) => skill.trim())
        .where((skill) => skill.isNotEmpty)
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('CV oluşturucu')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 12, 18, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: const Color(0xFFEAF3E9),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.auto_awesome_rounded, color: kGreen),
                SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'CV asistanın',
                        style: TextStyle(fontWeight: FontWeight.w800),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Profilindeki bilgileri kullan, deneyim ve projelerini ekle, düzenli bir taslak oluştur.',
                        style: TextStyle(
                          color: kMuted,
                          fontSize: 11,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _field('Ad soyad', _nameController),
          _field('E-posta', _emailController, hint: 'ornek@posta.com'),
          _field(
            'Hedef pozisyon',
            _targetController,
            hint: 'Örn. Ürün tasarımı stajyeri',
          ),
          _field('Okul ve bölüm', _educationController),
          _field(
            'Kısa tanıtım',
            _aboutController,
            lines: 3,
            hint: 'İlgi alanlarını ve hedeflerini anlat',
          ),
          _field(
            'Deneyim',
            _experienceController,
            lines: 3,
            hint: 'Staj, gönüllülük veya kulüp deneyimlerin',
          ),
          _field(
            'Projeler',
            _projectController,
            lines: 3,
            hint: 'Yaptığın projeyi ve katkını kısaca anlat',
          ),
          _field(
            'Beceriler',
            _skillsController,
            hint: 'Virgülle ayır, örn. Figma, Excel, araştırma',
          ),
          FilledButton.icon(
            onPressed: _createDraft,
            icon: const Icon(Icons.auto_awesome_rounded),
            label: const Text('CV taslağı oluştur'),
          ),
          if (_summary != null) ...[
            const SizedBox(height: 16),
            Card(
              color: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
                side: const BorderSide(color: kLine),
              ),
              child: Padding(
                padding: const EdgeInsets.all(17),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Expanded(
                          child: Text(
                            'CV önizlemesi',
                            style: TextStyle(
                              color: kInk,
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        Text(
                          'DEMO TASLAK',
                          style: TextStyle(
                            color: kGreen,
                            fontSize: 9,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _nameController.text.trim(),
                      style: const TextStyle(
                        color: kInk,
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      _targetController.text.trim(),
                      style: const TextStyle(color: kMuted, fontSize: 11),
                    ),
                    if (_emailController.text.trim().isNotEmpty)
                      Text(
                        _emailController.text.trim(),
                        style: const TextStyle(color: kMuted, fontSize: 10),
                      ),
                    const Divider(height: 22),
                    const Text(
                      'PROFİL ÖZETİ',
                      style: TextStyle(
                        color: kGreen,
                        fontSize: 9,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      _summary!,
                      style: const TextStyle(
                        color: kInk,
                        fontSize: 11,
                        height: 1.5,
                      ),
                    ),
                    if (_educationController.text.trim().isNotEmpty) ...[
                      const SizedBox(height: 12),
                      const Text(
                        'EĞİTİM',
                        style: TextStyle(
                          color: kGreen,
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _educationController.text.trim(),
                        style: const TextStyle(color: kInk, fontSize: 11),
                      ),
                    ],
                    if (_experienceController.text.trim().isNotEmpty) ...[
                      const SizedBox(height: 12),
                      const Text(
                        'DENEYİM',
                        style: TextStyle(
                          color: kGreen,
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _experienceController.text.trim(),
                        style: const TextStyle(
                          color: kInk,
                          fontSize: 11,
                          height: 1.4,
                        ),
                      ),
                    ],
                    if (_projectController.text.trim().isNotEmpty) ...[
                      const SizedBox(height: 12),
                      const Text(
                        'PROJELER',
                        style: TextStyle(
                          color: kGreen,
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _projectController.text.trim(),
                        style: const TextStyle(
                          color: kInk,
                          fontSize: 11,
                          height: 1.4,
                        ),
                      ),
                    ],
                    if (skills.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      const Text(
                        'BECERİLER',
                        style: TextStyle(
                          color: kGreen,
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 7),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: skills.map(_skillTag).toList(),
                      ),
                    ],
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: _copyCv,
                        icon: const Icon(Icons.copy_rounded),
                        label: const Text('CV metnini kopyala'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
          Container(
            margin: const EdgeInsets.only(top: 12),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF0F4EB),
              borderRadius: BorderRadius.circular(13),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.lock_outline_rounded, color: kGreen, size: 17),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Gizlilik notu: Bu prototip örnek metni uygulama içinde oluşturur. Bilgilerin bir yapay zekâ servisine gönderilmez. Gerçek AI bağlantısı güvenli sunucu üzerinden eklenmelidir.',
                    style: TextStyle(color: kMuted, fontSize: 10, height: 1.45),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EmployerStat extends StatelessWidget {
  const _EmployerStat({required this.value, required this.label});
  final String value, label;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Text(
        value,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 17,
          fontWeight: FontWeight.w800,
        ),
      ),
      const SizedBox(height: 3),
      Text(
        label,
        style: const TextStyle(color: Color(0xFFD0E3D8), fontSize: 9),
      ),
    ],
  );
}
