import 'package:flutter/material.dart';

class DoctorScreen extends StatefulWidget {
  // استقبال البيانات من الـ arguments
  final int totalStars;
  final List<String> recentActivities;

  const DoctorScreen({
    super.key,
    this.totalStars = 0,
    this.recentActivities = const [],
  });

  @override
  State<DoctorScreen> createState() => _DoctorScreenState();
}

class _DoctorScreenState extends State<DoctorScreen> {
  // بيانات المريض (ممكن تيجي من arguments أو API)
  final String patientName = 'Ahmed';
  final int patientAge = 7;
  final String diagnosis = 'Mild ASD';
  final String startDate = 'January 28, 2026';

  @override
  Widget build(BuildContext context) {
    // ═══ حساب الإحصائيات من البيانات المستلمة ═══
    final int totalActivities = widget.recentActivities.length;

    // حساب عدد الألعاب والقصص من أسماء الأنشطة
    int gamesPlayed = 0;
    int storiesRead = 0;

    for (String activity in widget.recentActivities) {
      if (activity.contains('Match Colors') ||
          activity.contains('Find Shapes') ||
          activity.contains('Count Items')) {
        gamesPlayed++;
      } else if (activity.contains('Brushing Teeth') ||
          activity.contains('Washing Hands') ||
          activity.contains('Going to Bed')) {
        storiesRead++;
      }
    }

    // حساب آخر 7 أيام (هنا نفترض كل الأنشطة في آخر 7 أيام)
    final int last7Days = totalActivities;

    return Scaffold(
      backgroundColor: const Color(0xFFE0F2F1), // لون أخضر فاتح جداً
      body: SafeArea(
        child: Column(
          children: [
            // ══════════════════════════════════════════════════════
            // Header مع زر الرجوع والعنوان
            // ══════════════════════════════════════════════════════
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  // زر الرجوع
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.arrow_back,
                        color: Color(0xFF00897B),
                        size: 24,
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),
                  // العنوان
                  const Text(
                    'Doctor Dashboard',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2D3142),
                    ),
                  ),
                ],
              ),
            ),

            // ══════════════════════════════════════════════════════
            // المحتوى القابل للتمرير
            // ══════════════════════════════════════════════════════
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ══════════════════════════════════════════════════════
                    // 1️⃣ Patient Info Card
                    // ══════════════════════════════════════════════════════
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // معلومات المريض
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Patient: $patientName',
                                  style: const TextStyle(
                                    fontSize: 26,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF2D3142),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Age $patientAge • Diagnosis: $diagnosis',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    color: Color(0xFF64748B),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Started: $startDate',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    color: Color(0xFF64748B),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // عداد النجوم (من البيانات المستلمة)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 15,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFF9C4),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.star,
                                  color: Color(0xFFFFA000),
                                  size: 28,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  '${widget.totalStars}',
                                  style: const TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFFFF6F00),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // ══════════════════════════════════════════════════════
                    // 2️⃣ Statistics Grid (2x2)
                    // ══════════════════════════════════════════════════════
                    Row(
                      children: [
                        // Total Activities (محسوب من البيانات)
                        Expanded(
                          child: _buildStatCard(
                            title: 'Total Activities',
                            value: '$totalActivities',
                            color: const Color(0xFF00897B),
                          ),
                        ),
                        const SizedBox(width: 15),
                        // Last 7 Days (محسوب من البيانات)
                        Expanded(
                          child: _buildStatCard(
                            title: 'Last 7 Days',
                            value: '$last7Days',
                            color: const Color(0xFF00897B),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),

                    Row(
                      children: [
                        // Games Played (محسوب من البيانات)
                        Expanded(
                          child: _buildStatCard(
                            title: 'Games Played',
                            value: '$gamesPlayed',
                            color: const Color(0xFF7E57C2),
                          ),
                        ),
                        const SizedBox(width: 15),
                        // Stories Read (محسوب من البيانات)
                        Expanded(
                          child: _buildStatCard(
                            title: 'Stories Read',
                            value: '$storiesRead',
                            color: const Color(0xFF42A5F5),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // ══════════════════════════════════════════════════════
                    // 3️⃣ Activity Timeline
                    // ══════════════════════════════════════════════════════
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            children: [
                              Icon(
                                Icons.trending_up,
                                color: Color(0xFF66BB6A),
                                size: 26,
                              ),
                              SizedBox(width: 10),
                              Text(
                                'Activity Timeline',
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF2D3142),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 15),
                          // عرض الأنشطة من البيانات المستلمة
                          widget.recentActivities.isEmpty
                              ? const Center(
                            child: Padding(
                              padding: EdgeInsets.symmetric(vertical: 20),
                              child: Text(
                                'No activities recorded yet.',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Color(0xFF94A3B8),
                                ),
                              ),
                            ),
                          )
                              : Column(
                            children: widget.recentActivities
                                .take(10) // عرض آخر 10 أنشطة فقط
                                .map((activity) => Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: Row(
                                children: [
                                  Container(
                                    width: 8,
                                    height: 8,
                                    decoration: const BoxDecoration(
                                      color: Color(0xFF66BB6A),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      activity,
                                      style: const TextStyle(
                                        fontSize: 15,
                                        color: Color(0xFF475569),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ))
                                .toList(),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // ══════════════════════════════════════════════════════
                    // 4️⃣ Clinical Assessment
                    // ══════════════════════════════════════════════════════
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Clinical Assessment',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF2D3142),
                            ),
                          ),
                          const SizedBox(height: 20),

                          // ✅ Strengths Observed (أخضر فاتح)
                          Container(
                            padding: const EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              color: const Color(0xFFE8F5E9),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Row(
                                  children: [
                                    Icon(
                                      Icons.check_circle,
                                      color: Color(0xFF43A047),
                                      size: 22,
                                    ),
                                    SizedBox(width: 8),
                                    Text(
                                      'Strengths Observed:',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF2E7D32),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                _buildBulletPoint('Strong visual processing and color recognition'),
                                _buildBulletPoint('Good engagement with interactive activities'),
                                _buildBulletPoint('Positive response to reward system'),
                              ],
                            ),
                          ),

                          const SizedBox(height: 15),

                          // → Areas for Development (أزرق فاتح)
                          Container(
                            padding: const EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              color: const Color(0xFFE3F2FD),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Row(
                                  children: [
                                    Icon(
                                      Icons.arrow_forward,
                                      color: Color(0xFF1976D2),
                                      size: 22,
                                    ),
                                    SizedBox(width: 8),
                                    Text(
                                      'Areas for Development:',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF1565C0),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                _buildBulletPoint('Continue building daily routine recognition'),
                                _buildBulletPoint('Encourage longer attention span with story activities'),
                                _buildBulletPoint('Introduce more complex matching games gradually'),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // ══════════════════════════════════════════════════════
                    // 5️⃣ Add Progress Note
                    // ══════════════════════════════════════════════════════
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Add Progress Note',
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF2D3142),
                                ),
                              ),
                              // زر الإضافة
                              GestureDetector(
                                onTap: () {
                                  _showAddNoteDialog();
                                },
                                child: Container(
                                  width: 50,
                                  height: 50,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFF26A69A),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.add,
                                    color: Colors.white,
                                    size: 28,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 15),
                          const Text(
                            'Notes added here will be immediately visible to the parent in their dashboard.',
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xFF64748B),
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ══════════════════════════════════════════════════════
  // Widget مساعد: Stat Card
  // ══════════════════════════════════════════════════════
  Widget _buildStatCard({
    required String title,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF64748B),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            value,
            style: TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  // ══════════════════════════════════════════════════════
  // Widget مساعد: Bullet Point
  // ══════════════════════════════════════════════════════
  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '• ',
            style: TextStyle(
              fontSize: 18,
              color: Color(0xFF64748B),
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 15,
                color: Color(0xFF475569),
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ══════════════════════════════════════════════════════
  // Dialog لإضافة ملاحظة جديدة
  // ══════════════════════════════════════════════════════
  void _showAddNoteDialog() {
    final TextEditingController noteController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          'Add Progress Note',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: TextField(
          controller: noteController,
          maxLines: 4,
          decoration: InputDecoration(
            hintText: 'Enter your note here...',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            filled: true,
            fillColor: const Color(0xFFF8F9FA),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (noteController.text.trim().isNotEmpty) {
                // TODO: حفظ الملاحظة في قاعدة البيانات
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Note added successfully!'),
                    backgroundColor: Color(0xFF26A69A),
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF26A69A),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('Add Note'),
          ),
        ],
      ),
    );
  }
}