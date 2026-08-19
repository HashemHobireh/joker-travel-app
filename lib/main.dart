import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

void main() {
  runApp(const MyApp());
}

// ==========================================================
// ⚠️ عدّل الرابط التالي لرابط حسابك في تيك توك:
const String kTiktokUrl = 'https://www.tiktok.com/@user7316717119374?_r=1&_t=ZS-98ztQaoESUm';
// ==========================================================

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'الجوكر الطيب حبيره - للسفريات والمراسلات',
      theme: ThemeData(
        fontFamily: 'Roboto',
        useMaterial3: true,
      ),
      // فرض اتجاه الصفحة من اليمين لليسار لكل التطبيق
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        );
      },
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // أرقام التواصل المحددة
  final String phone1 = "967737401211"; // الرقم الأول
  final String phone2 = "967772486401"; // الرقم الثاني

  static const Color gold = Color(0xFFF59E0B);
  static const Color navy = Color(0xFF0F172A);
  static const Color card = Color(0xFF1E293B);

  Future<void> _makeCall(String number) async {
    final Uri url = Uri.parse('tel:+$number');
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }

  Future<void> _openWhatsApp(String number, {String text = ''}) async {
    final Uri url = Uri.parse(
      'https://wa.me/$number${text.isNotEmpty ? '?text=${Uri.encodeComponent(text)}' : ''}',
    );
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> _openTiktok() async {
    final Uri url = Uri.parse(kTiktokUrl);
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  void _openBookingSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => BookingForm(
        bookingPhone: phone2,
        onSubmit: (message) {
          Navigator.pop(ctx);
          _openWhatsApp(phone2, text: message);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: navy,
      body: Stack(
        children: [
          // إضاءة خلفية دائرية متدرجة
          Positioned(
            top: -100,
            right: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: gold.withOpacity(0.15),
              ),
            ),
          ),
          Positioned(
            bottom: -120,
            left: -100,
            child: Container(
              width: 260,
              height: 260,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: gold.withOpacity(0.08),
              ),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              child: Column(
                children: [
                  const SizedBox(height: 10),

                  // شعار التطبيق الداخلي
                  Center(
                    child: Container(
                      width: 140,
                      height: 140,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: gold.withOpacity(0.3),
                            blurRadius: 20,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(70),
                        child: Image.asset(
                          'assets/app_logo.jpeg',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  // عنوان التطبيق الرئيسي
                  const Text(
                    'الـجـوكـر الطيب حبيره',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: gold,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: gold.withOpacity(0.4)),
                    ),
                    child: const Text(
                      'للسفريات والمراسلات 🚌',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),

                  const SizedBox(height: 22),

                  // بانر صورة الباص
                  Container(
                    width: double.infinity,
                    height: 170,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: gold.withOpacity(0.35), width: 1.2),
                      boxShadow: const [
                        BoxShadow(color: Colors.black45, blurRadius: 12, offset: Offset(0, 6)),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(22),
                      child: Image.asset(
                        'assets/bus.jpeg',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // بطاقة خط السير (المسار)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 12),
                    decoration: BoxDecoration(
                      color: card,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: gold.withOpacity(0.3), width: 1.2),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          'خـط الـسـيـر',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 1,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _buildRouteCity('الحديدة'),
                            _buildRouteArrow(),
                            _buildRouteCity('المكلا'),
                            _buildRouteArrow(),
                            _buildRouteCity('المهرة'),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // زر الحجز الرئيسي
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [gold, Color(0xFFD97706)],
                        ),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: gold.withOpacity(0.4),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(16),
                          onTap: () => _openBookingSheet(context),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.event_seat_rounded, color: navy, size: 22),
                              SizedBox(width: 8),
                              Text(
                                'احجز الآن',
                                style: TextStyle(
                                  color: navy,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // بطاقة أزرار التواصل المباشرة للأرقام
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: card,
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(color: gold.withOpacity(0.3), width: 1.5),
                      boxShadow: const [
                        BoxShadow(color: Colors.black45, blurRadius: 15, offset: Offset(0, 8)),
                      ],
                    ),
                    child: Column(
                      children: [
                        const Text(
                          'تواصل معنا مباشرة عبر الأرقام التاليـة',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 15),

                        const Text(
                          '737401211',
                          style: TextStyle(color: gold, fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: _buildActionButton(
                                icon: Icons.phone_in_talk_rounded,
                                title: 'إتصال',
                                gradientColors: const [Color(0xFF2563EB), Color(0xFF1D4ED8)],
                                onTap: () => _makeCall(phone1),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: _buildActionButton(
                                icon: Icons.chat_rounded,
                                title: 'واتساب',
                                gradientColors: const [Color(0xFF16A34A), Color(0xFF15803D)],
                                onTap: () => _openWhatsApp(phone1),
                              ),
                            ),
                          ],
                        ),

                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 12),
                          child: Divider(color: Colors.white12),
                        ),

                        const Text(
                          '772486401',
                          style: TextStyle(color: gold, fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: _buildActionButton(
                                icon: Icons.phone_in_talk_rounded,
                                title: 'إتصال',
                                gradientColors: const [Color(0xFF2563EB), Color(0xFF1D4ED8)],
                                onTap: () => _makeCall(phone2),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: _buildActionButton(
                                icon: Icons.chat_rounded,
                                title: 'واتساب',
                                gradientColors: const [Color(0xFF16A34A), Color(0xFF15803D)],
                                onTap: () => _openWhatsApp(phone2),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 22),

                  // تابعنا على تيك توك
                  Column(
                    children: [
                      const Text(
                        'تابعنا على منصاتنا',
                        style: TextStyle(
                          color: Colors.white54,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 12),
                      InkWell(
                        borderRadius: BorderRadius.circular(50),
                        onTap: _openTiktok,
                        child: Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                            border: Border.all(color: gold.withOpacity(0.5), width: 1.5),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.3),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: const Icon(
                            FontAwesomeIcons.tiktok,
                            color: Colors.black,
                            size: 24,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRouteCity(String city) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: gold.withOpacity(0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: gold.withOpacity(0.5)),
      ),
      child: Text(
        city,
        style: const TextStyle(color: gold, fontSize: 14, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildRouteArrow() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 4),
      child: Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white38, size: 14),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String title,
    required List<Color> gradientColors,
    required VoidCallback onTap,
  }) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gradientColors,
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(color: gradientColors.last.withOpacity(0.3), blurRadius: 6, offset: const Offset(0, 3)),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: Colors.white, size: 22),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==========================================================
// نموذج الحجز (ينبثق من الأسفل)
// ==========================================================
class BookingForm extends StatefulWidget {
  final String bookingPhone;
  final void Function(String message) onSubmit;

  const BookingForm({super.key, required this.bookingPhone, required this.onSubmit});

  @override
  State<BookingForm> createState() => _BookingFormState();
}

class _BookingFormState extends State<BookingForm> {
  static const Color gold = Color(0xFFF59E0B);
  static const Color card = Color(0xFF1E293B);

  final List<String> cities = ['الحديدة', 'المكلا', 'المهرة'];

  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();

  String? fromCity;
  String? toCity;
  int seats = 1;
  DateTime? selectedDate;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now,
      lastDate: now.add(const Duration(days: 180)),
      builder: (context, child) {
        return Theme(
          data: ThemeData.dark().copyWith(
            colorScheme: const ColorScheme.dark(primary: gold, onPrimary: Colors.black),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() => selectedDate = picked);
    }
  }

  void _submit() {
    if (_nameController.text.trim().isEmpty ||
        _phoneController.text.trim().isEmpty ||
        fromCity == null ||
        toCity == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('من فضلك عبّي كل الحقول المطلوبة')),
      );
      return;
    }

    final dateText = selectedDate == null
        ? 'غير محدد'
        : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}';

    final message =
        'السلام عليكم، أرغب بحجز مقعد ✅\n'
        '👤 الاسم: ${_nameController.text.trim()}\n'
        '📱 الجوال: ${_phoneController.text.trim()}\n'
        '🚌 من: $fromCity   إلى: $toCity\n'
        '📅 التاريخ: $dateText\n'
        '🧍 عدد المقاعد: $seats';

    widget.onSubmit(message);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        decoration: const BoxDecoration(
          color: card,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 42,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'تعبئة بيانات الحجز',
                textAlign: TextAlign.center,
                style: TextStyle(color: gold, fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              _buildTextField(controller: _nameController, label: 'الاسم الكامل', icon: Icons.person_outline),
              const SizedBox(height: 14),
              _buildTextField(
                controller: _phoneController,
                label: 'رقم الجوال',
                icon: Icons.phone_outlined,
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 14),

              Row(
                children: [
                  Expanded(child: _buildCityDropdown('من', fromCity, (v) => setState(() => fromCity = v))),
                  const SizedBox(width: 10),
                  Expanded(child: _buildCityDropdown('إلى', toCity, (v) => setState(() => toCity = v))),
                ],
              ),
              const SizedBox(height: 14),

              Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: _pickDate,
                      borderRadius: BorderRadius.circular(14),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.06),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: gold.withOpacity(0.3)),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.calendar_month_outlined, color: gold, size: 20),
                            const SizedBox(width: 8),
                            Text(
                              selectedDate == null
                                  ? 'اختر التاريخ'
                                  : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
                              style: const TextStyle(color: Colors.white, fontSize: 14),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.06),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: gold.withOpacity(0.3)),
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove_circle_outline, color: gold),
                          onPressed: () => setState(() => seats = seats > 1 ? seats - 1 : 1),
                        ),
                        Text('$seats', style: const TextStyle(color: Colors.white, fontSize: 16)),
                        IconButton(
                          icon: const Icon(Icons.add_circle_outline, color: gold),
                          onPressed: () => setState(() => seats = seats < 20 ? seats + 1 : 20),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 22),

              SizedBox(
                height: 54,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [Color(0xFF16A34A), Color(0xFF15803D)]),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: _submit,
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          FaIcon(FontAwesomeIcons.whatsapp, color: Colors.white, size: 20),
                          SizedBox(width: 8),
                          Text(
                            'إرسال الحجز عبر واتساب',
                            style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType? keyboardType,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white54),
        prefixIcon: Icon(icon, color: gold),
        filled: true,
        fillColor: Colors.white.withOpacity(0.06),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: gold),
        ),
      ),
    );
  }

  Widget _buildCityDropdown(String label, String? value, void Function(String?) onChanged) {
    return DropdownButtonFormField<String>(
      value: value,
      dropdownColor: card,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white54),
        filled: true,
        fillColor: Colors.white.withOpacity(0.06),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: gold),
        ),
      ),
      items: cities
          .map((c) => DropdownMenuItem(value: c, child: Text(c, style: const TextStyle(color: Colors.white))))
          .toList(),
      onChanged: onChanged,
    );
  }
}
