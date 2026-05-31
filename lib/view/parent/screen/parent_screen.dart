import 'package:flutter/material.dart';

class ParentDashboardScreen extends StatelessWidget {
  final int totalStars;
  final List<String> recentActivities;

  const ParentDashboardScreen({
    super.key,
    required this.totalStars,
    required this.recentActivities,
  });

  @override
  Widget build(BuildContext context) {
    // ═══ حساب الإحصائيات من البيانات المستلمة ═══
    final int totalActivities = recentActivities.length;

    // حساب عدد الألعاب والقصص من أسماء الأنشطة
    int gamesPlayed = 0;
    int storiesRead = 0;

    for (String activity in recentActivities) {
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

    return Scaffold(
      backgroundColor: const Color(0xFFE8EAF6),
      body: SafeArea(
        child: Column(
          children: [
            // Header with back button
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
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
                        color: Color(0xFF5E35B1),
                        size: 24,
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),
                  const Text(
                    'Parent Dashboard',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2D3142),
                    ),
                  ),
                ],
              ),
            ),

            // Scrollable content
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ═══ Child Info Card ═══
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(25),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 15,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Ahmed',
                                style: TextStyle(
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF2D3142),
                                ),
                              ),
                              SizedBox(height: 5),
                              Text(
                                'Age 7',
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Color(0xFF64748B),
                                ),
                              ),
                            ],
                          ),
                          // ⭐ Stars badge - DYNAMIC DATA
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFFDE7),
                              borderRadius: BorderRadius.circular(25),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.star,
                                  color: Color(0xFFFFB300),
                                  size: 30,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  '$totalStars', // 🔥 DYNAMIC!
                                  style: const TextStyle(
                                    fontSize: 28,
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

                    const SizedBox(height: 25),

                    // ═══ Statistics Cards (2x2) ═══
                    Row(
                      children: [
                        // Total Activities - DYNAMIC
                        Expanded(
                          child: _buildStatCard(
                            'Total Activities',
                            '$totalActivities', // 🔥 DYNAMIC!
                            const Color(0xFF3B82F6),
                          ),
                        ),
                        const SizedBox(width: 15),
                        // Games Played - DYNAMIC
                        Expanded(
                          child: _buildStatCard(
                            'Games Played',
                            '$gamesPlayed', // 🔥 DYNAMIC!
                            const Color(0xFF7E57C2),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),

                    Row(
                      children: [
                        // Stories Read - DYNAMIC
                        Expanded(
                          child: _buildStatCard(
                            'Stories Read',
                            '$storiesRead', // 🔥 DYNAMIC!
                            const Color(0xFF42A5F5),
                          ),
                        ),
                        const SizedBox(width: 15),
                        // Last 7 Days - DYNAMIC
                        Expanded(
                          child: _buildStatCard(
                            'Last 7 Days',
                            '$totalActivities', // 🔥 DYNAMIC!
                            const Color(0xFF66BB6A),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 25),

                    // ═══ Recent Activities ═══
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(25),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 15,
                            offset: const Offset(0, 5),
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
                                color: Color(0xFF4CAF50),
                                size: 28,
                              ),
                              SizedBox(width: 10),
                              Text(
                                'Recent Activities',
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF2D3142),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          // 🔥 DYNAMIC ACTIVITIES LIST
                          recentActivities.isEmpty
                              ? const Center(
                            child: Padding(
                              padding: EdgeInsets.symmetric(vertical: 20),
                              child: Text(
                                'No activities yet. Start with games and stories!',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Color(0xFF94A3B8),
                                ),
                              ),
                            ),
                          )
                              : Column(
                            children: recentActivities
                                .take(10) // Show last 10 activities
                                .map((activity) => Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: Row(
                                children: [
                                  Container(
                                    width: 8,
                                    height: 8,
                                    decoration: const BoxDecoration(
                                      color: Color(0xFF7C3AED),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      activity,
                                      style: const TextStyle(
                                        fontSize: 16,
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

                    const SizedBox(height: 25),

                    // ═══ Treatment Plan ═══
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(25),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 15,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            children: [
                              Icon(
                                Icons.description,
                                color: Color(0xFF9333EA),
                                size: 28,
                              ),
                              SizedBox(width: 10),
                              Text(
                                'Treatment Plan',
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF2D3142),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          const Text(
                            'Focus Area:',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF475569),
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Improving daily routine recognition and motor skills',
                            style: TextStyle(
                              fontSize: 16,
                              color: Color(0xFF64748B),
                              height: 1.5,
                            ),
                          ),
                          const SizedBox(height: 20),
                          const Text(
                            'Recommended Activities:',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF475569),
                            ),
                          ),
                          const SizedBox(height: 12),
                          _buildBulletPoint('Daily practice with color matching (5-10 minutes)'),
                          _buildBulletPoint('Story-time focusing on hygiene routines before bed'),
                          _buildBulletPoint('Encourage completing 2-3 activities per day'),
                          const SizedBox(height: 20),
                          Container(
                            padding: const EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF3E5F5),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Doctor\'s Notes:',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF7C3AED),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Ahmed is showing great progress with visual recognition. Continue positive reinforcement with the star system. He responds well to simple, clear instructions and colorful visuals.',
                                  style: TextStyle(
                                    fontSize: 15,
                                    color: Colors.grey[800],
                                    height: 1.6,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),

                    // ═══ Progress Notes ═══
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(25),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 15,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            children: [
                              Icon(
                                Icons.calendar_today,
                                color: Color(0xFF3B82F6),
                                size: 28,
                              ),
                              SizedBox(width: 10),
                              Text(
                                'Progress Notes',
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF2D3142),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          _buildProgressNote(
                            'February 5, 2026',
                            'Current stats: $totalStars stars earned from $totalActivities activities ($gamesPlayed games, $storiesRead stories).',
                          ),
                          _buildProgressNote(
                            'February 1, 2026',
                            'Excellent improvement in color recognition. Completed 3 games today with minimal assistance.',
                          ),
                          _buildProgressNote(
                            'January 30, 2026',
                            'Good focus during story activities. Showing interest in the brushing teeth routine.',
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

  Widget _buildStatCard(String title, String value, Color color) {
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

  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '• ',
            style: TextStyle(
              fontSize: 20,
              color: Color(0xFF9333EA),
              height: 1.2,
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 15,
                color: Color(0xFF64748B),
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressNote(String date, String note) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 4,
            height: 80,
            decoration: BoxDecoration(
              color: const Color(0xFF3B82F6),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  date,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF475569),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  note,
                  style: const TextStyle(
                    fontSize: 15,
                    color: Color(0xFF64748B),
                    height: 1.5,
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