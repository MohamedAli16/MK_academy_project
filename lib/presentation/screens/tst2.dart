import 'package:flutter/material.dart';

class LessonDetailScreen1 extends StatefulWidget {
  const LessonDetailScreen1({super.key});

  @override
  State<LessonDetailScreen1> createState() => _LessonDetailScreen1State();
}

class _LessonDetailScreen1State extends State<LessonDetailScreen1> {
  int _selectedTab = 0;
  int _selectedNavIndex = 2;

  final List<String> _tabs = ['المنهج', 'ملاحظات', 'مصادر'];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              _buildAppBar(),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildVideoPlayer(),
                      _buildCourseContent(),
                      _buildTabBar(),
                      _buildTabContent(),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
              _buildBottomNav(),
            ],
          ),
        ),
      ),
    );
  }

  // ─── AppBar ───────────────────────────────────────────────
  Widget _buildAppBar() {
    return Row(
      children: [
        Row(
          children: [
            IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.arrow_back,
                color: Color(0xFF1A1A2E),
                size: 24,
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.notifications_outlined,

                color: Color(0xFF1A1A2E),
                size: 24,
              ),
            ),
          ],
        ),
        SizedBox(width: 180,),

        Row(
          children: [
            Image.asset("assets/images/mm-removebg-preview.png",height: 70,width: 70,),
            const SizedBox(width: 4),

          ],
        ),
      ]
    )
    ;
  }

  // ─── Video Player ─────────────────────────────────────────
  Widget _buildVideoPlayer() {
    return Image.asset("assets/images/Video Player Shell.png",width: double.infinity,);
  }

  // ─── Course Content ───────────────────────────────────────
  Widget _buildCourseContent() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title (LTR text, aligned left)
          const Directionality(
            textDirection: TextDirection.ltr,
            child: Text(
              'Module 4: 3-Statement\nModeling',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1A2E),
                height: 1.3,
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Arabic description
          const Text(
            'سوف تتعلم في هذا الدرس كيفية ربط قائمة الدخل، والميزانية العمومية، وقائمة التدفقات النقدية لبناء نموذج مالي متكامل وديناميكي.',
            style: TextStyle(
              fontSize: 14,
              color: Colors.black54,
              height: 1.7,
            ),
          ),
          const SizedBox(height: 20),

          // Next Lesson button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.arrow_back,
                  color: Colors.white, size: 20),
              label: const Text(
                'الدرس التالي',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1A3A6C),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  // ─── Tab Bar ───────────────────────────────────────────────
  Widget _buildTabBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          Row(
            children: List.generate(_tabs.length, (index) {
              final isSelected = _selectedTab == index;
              return Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _selectedTab = index),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: isSelected
                              ? const Color(0xFF1A3A6C)
                              : Colors.transparent,
                          width: 2.5,
                        ),
                      ),
                    ),
                    child: Text(
                      _tabs[index],
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: isSelected
                            ? FontWeight.bold
                            : FontWeight.normal,
                        color: isSelected
                            ? const Color(0xFF1A3A6C)
                            : Colors.grey,
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
          Divider(height: 1, color: Colors.grey.shade200),
        ],
      ),
    );
  }

  // ─── Tab Content ──────────────────────────────────────────
  Widget _buildTabContent() {
    if (_selectedTab == 0) return _buildCurriculumTab();
    if (_selectedTab == 1) return _buildNotesTab();
    return _buildResourcesTab();
  }

  Widget _buildCurriculumTab() {
    final lessons = [
      {'title': 'مقدمة في النمذجة المالية', 'duration': '15:00', 'done': true},
      {'title': 'ربط قوائم مالية', 'duration': '20:00', 'done': false},
      {'title': 'التدفقات النقدية', 'duration': '18:30', 'done': false},
      {'title': 'النموذج الديناميكي', 'duration': '22:00', 'done': false},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        children: lessons.map((lesson) {
          final isDone = lesson['done'] as bool;
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: const Color(0xFFF8F9FA),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade100),
            ),
            child: Row(
              children: [
                // Play / check icon
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: isDone
                        ? const Color(0xFF1A3A6C)
                        : Colors.transparent,
                    shape: BoxShape.circle,
                    border: isDone
                        ? null
                        : Border.all(color: Colors.grey.shade300),
                  ),
                  child: Icon(
                    isDone ? Icons.check : Icons.play_arrow_rounded,
                    color: isDone ? Colors.white : Colors.grey,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 12),

                // Title + duration
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        lesson['title'] as String,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: isDone
                              ? const Color(0xFF1A3A6C)
                              : const Color(0xFF1A1A2E),
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '${lesson['duration']} • ${isDone ? 'مكتمل' : 'لم يبدأ'}',
                        style: TextStyle(
                          fontSize: 12,
                          color: isDone
                              ? const Color(0xFF1A3A6C).withOpacity(0.7)
                              : Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),

                // Check badge on right for completed
                if (isDone)
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Color(0xFF1A3A6C),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.check,
                        color: Colors.white, size: 14),
                  ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildNotesTab() {
    return const Padding(
      padding: EdgeInsets.all(20),
      child: Center(
        child: Text(
          'لا توجد ملاحظات بعد',
          style: TextStyle(color: Colors.grey, fontSize: 14),
        ),
      ),
    );
  }

  Widget _buildResourcesTab() {
    return const Padding(
      padding: EdgeInsets.all(20),
      child: Center(
        child: Text(
          'لا توجد مصادر بعد',
          style: TextStyle(color: Colors.grey, fontSize: 14),
        ),
      ),
    );
  }

  // ─── Bottom Navigation ─────────────────────────────────────
  Widget _buildBottomNav() {
    final items = [
      {'icon': Icons.home_outlined, 'activeIcon': Icons.home, 'label': 'الرئيسية'},
      {'icon': Icons.menu_book_outlined, 'activeIcon': Icons.menu_book, 'label': 'الكتالوج'},
      {'icon': Icons.school_outlined, 'activeIcon': Icons.school, 'label': 'تعلمي'},
      {'icon': Icons.person_outline, 'activeIcon': Icons.person, 'label': 'الملف الشخصي'},
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 12,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(items.length, (index) {
              final isSelected = _selectedNavIndex == index;
              return GestureDetector(
                onTap: () => setState(() => _selectedNavIndex = index),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFF1A3A6C).withOpacity(0.1)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        isSelected
                            ? items[index]['activeIcon'] as IconData
                            : items[index]['icon'] as IconData,
                        color: isSelected
                            ? const Color(0xFF1A3A6C)
                            : Colors.grey,
                        size: 24,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        items[index]['label'] as String,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: isSelected
                              ? FontWeight.bold
                              : FontWeight.normal,
                          color: isSelected
                              ? const Color(0xFF1A3A6C)
                              : Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

// ─── MK Logo Painter ──────────────────────────────────────────
class _MKLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final orange = Paint()..color = const Color(0xFFF7941D);
    final navy = Paint()..color = const Color(0xFF1B3A6B);

    // M (orange)
    final mPath = Path();
    mPath.moveTo(0, size.height);
    mPath.lineTo(0, 0);
    mPath.lineTo(size.width * 0.22, 0);
    mPath.lineTo(size.width * 0.38, size.height * 0.55);
    mPath.lineTo(size.width * 0.54, 0);
    mPath.lineTo(size.width * 0.76, 0);
    mPath.lineTo(size.width * 0.76, size.height);
    mPath.lineTo(size.width * 0.62, size.height);
    mPath.lineTo(size.width * 0.62, size.height * 0.45);
    mPath.lineTo(size.width * 0.42, size.height * 0.9);
    mPath.lineTo(size.width * 0.34, size.height * 0.9);
    mPath.lineTo(size.width * 0.14, size.height * 0.45);
    mPath.lineTo(size.width * 0.14, size.height);
    mPath.close();
    canvas.drawPath(mPath, orange);

    // K vertical (navy)
    final kRect = Rect.fromLTWH(
        size.width * 0.8, 0, size.width * 0.08, size.height);
    canvas.drawRect(kRect, navy);

    // K top arm (navy)
    final kTopPath = Path();
    kTopPath.moveTo(size.width * 0.88, size.height * 0.5);
    kTopPath.lineTo(size.width, 0);
    kTopPath.lineTo(size.width, size.height * 0.18);
    kTopPath.lineTo(size.width * 0.88, size.height * 0.58);
    kTopPath.close();
    canvas.drawPath(kTopPath, navy);

    // K bottom arm (navy)
    final kBottomPath = Path();
    kBottomPath.moveTo(size.width * 0.88, size.height * 0.58);
    kBottomPath.lineTo(size.width, size.height);
    kBottomPath.lineTo(size.width * 0.88, size.height);
    kBottomPath.lineTo(size.width * 0.82, size.height * 0.68);
    kBottomPath.close();
    canvas.drawPath(kBottomPath, navy);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}