import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../controllers/admin_controller.dart';

class ClassesSchedulePage extends StatelessWidget {
  const ClassesSchedulePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AdminController>();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: Column(
        children: [
          // Header Section
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF4facfe), Color(0xFF00f2fe)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: Color(0xFF4facfe).withOpacity(0.3),
                  blurRadius: 20,
                  offset: Offset(0, 10),
                ),
              ],
            ),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        IconButton(
                          icon: Icon(Icons.arrow_back, color: Colors.white),
                          onPressed: () => Get.back(),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Classes & Schedule',
                                style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              SizedBox(height: 4),
                              Obx(
                                () => Text(
                                  '${controller.classes.length} active classes',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.white.withOpacity(0.9),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.calendar_today,
                            color: Colors.white,
                            size: 28,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 24),

                    // Date Selector
                    Container(
                      height: 80,
                      child: Obx(() {
                        final selectedDate = controller.selectedDate.value;
                        final today = DateTime.now();

                        return ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: 7,
                          itemBuilder: (context, index) {
                            final date = today.add(Duration(days: index));
                            final isSelected =
                                date.day == selectedDate.day &&
                                date.month == selectedDate.month &&
                                date.year == selectedDate.year;

                            return GestureDetector(
                              onTap: () => controller.selectedDate.value = date,
                              child: Container(
                                width: 70,
                                margin: EdgeInsets.only(right: 12),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? Colors.white
                                      : Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(16),
                                  boxShadow: isSelected
                                      ? [
                                          BoxShadow(
                                            color: Colors.white.withOpacity(
                                              0.3,
                                            ),
                                            blurRadius: 10,
                                            offset: Offset(0, 5),
                                          ),
                                        ]
                                      : [],
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      DateFormat('EEE').format(date),
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: isSelected
                                            ? Color(0xFF4facfe)
                                            : Colors.white,
                                      ),
                                    ),
                                    SizedBox(height: 8),
                                    Text(
                                      '${date.day}',
                                      style: TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                        color: isSelected
                                            ? Color(0xFF4facfe)
                                            : Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      }),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Stats Cards
          Container(
            margin: EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    'Today',
                    '${controller.getClassesForDate(controller.selectedDate.value).length}',
                    Icons.event,
                    Color(0xFF4facfe),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: _buildStatCard(
                    'Total Spots',
                    '${controller.classes.fold<int>(0, (sum, c) => sum + (c['capacity'] as int))}',
                    Icons.event_seat,
                    Color(0xFF9C27B0),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: _buildStatCard(
                    'Enrolled',
                    '${controller.classes.fold<int>(0, (sum, c) => sum + (c['enrolled'] as int))}',
                    Icons.people,
                    Color(0xFF4CAF50),
                  ),
                ),
              ],
            ),
          ),

          // Classes List
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return Center(
                  child: CircularProgressIndicator(color: Color(0xFF4facfe)),
                );
              }

              final classesForDate = controller.getClassesForDate(
                controller.selectedDate.value,
              );

              if (classesForDate.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.event_busy, size: 64, color: Colors.grey[400]),
                      SizedBox(height: 16),
                      Text(
                        'No classes scheduled',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'for ${DateFormat('MMMM dd').format(controller.selectedDate.value)}',
                        style: TextStyle(fontSize: 14, color: Colors.grey[500]),
                      ),
                    ],
                  ),
                );
              }

              // Sort classes by time
              classesForDate.sort(
                (a, b) => (a['time'] as String).compareTo(b['time'] as String),
              );

              return ListView.builder(
                padding: EdgeInsets.all(16),
                itemCount: classesForDate.length,
                itemBuilder: (context, index) {
                  final classData = classesForDate[index];
                  return _buildClassCard(context, classData, controller);
                },
              );
            }),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddClassDialog(context, controller),
        backgroundColor: Color(0xFF4facfe),
        icon: Icon(Icons.add),
        label: Text('Add Class'),
      ),
    );
  }

  Widget _buildStatCard(
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.2),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.grey[800],
            ),
          ),
          Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
        ],
      ),
    );
  }

  Widget _buildClassCard(
    BuildContext context,
    Map<String, dynamic> classData,
    AdminController controller,
  ) {
    final capacity = classData['capacity'] as int;
    final enrolled = classData['enrolled'] as int;
    final percentage = (enrolled / capacity * 100).round();
    final isFull = enrolled >= capacity;
    final category = classData['category'] as String;
    final level = classData['level'] as String;

    return Container(
      margin: EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 15,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () => _showClassDetails(context, classData, controller),
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    // Time Badge
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xFF4facfe).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.access_time,
                            color: Color(0xFF4facfe),
                            size: 18,
                          ),
                          SizedBox(width: 6),
                          Text(
                            classData['time'] as String,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF4facfe),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 8),
                    // Duration
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '${classData['duration']} min',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey[700],
                        ),
                      ),
                    ),
                    Spacer(),
                    _buildCategoryBadge(category),
                  ],
                ),
                SizedBox(height: 16),

                // Class Name
                Text(
                  classData['name'] as String,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[800],
                  ),
                ),
                SizedBox(height: 8),

                // Instructor
                Row(
                  children: [
                    Icon(Icons.person, color: Colors.grey[600], size: 18),
                    SizedBox(width: 6),
                    Text(
                      classData['instructor'] as String,
                      style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                    ),
                    SizedBox(width: 16),
                    _buildLevelBadge(level),
                  ],
                ),
                SizedBox(height: 16),

                // Capacity Progress
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Capacity',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[600],
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                '$enrolled / $capacity',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: isFull
                                      ? Colors.red
                                      : Color(0xFF4CAF50),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 8),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: LinearProgressIndicator(
                              value: enrolled / capacity,
                              minHeight: 8,
                              backgroundColor: Colors.grey[200],
                              valueColor: AlwaysStoppedAnimation<Color>(
                                isFull ? Colors.red : Color(0xFF4CAF50),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 16),
                    Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: isFull
                            ? Colors.red.withOpacity(0.1)
                            : Color(0xFF4CAF50).withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '$percentage%',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: isFull ? Colors.red : Color(0xFF4CAF50),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),

                // Action Buttons
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: isFull
                            ? null
                            : () {
                                Get.snackbar(
                                  'Success',
                                  'Booking confirmed',
                                  snackPosition: SnackPosition.BOTTOM,
                                  backgroundColor: Color(0xFF4CAF50),
                                  colorText: Colors.white,
                                );
                              },
                        icon: Icon(
                          isFull ? Icons.block : Icons.event_available,
                          size: 18,
                        ),
                        label: Text(isFull ? 'Full' : 'Book Now'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isFull
                              ? Colors.grey
                              : Color(0xFF4facfe),
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 12),
                    OutlinedButton.icon(
                      onPressed: () =>
                          _showClassDetails(context, classData, controller),
                      icon: Icon(Icons.info_outline, size: 18),
                      label: Text('Details'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Color(0xFF4facfe),
                        side: BorderSide(color: Color(0xFF4facfe)),
                        padding: EdgeInsets.symmetric(
                          vertical: 12,
                          horizontal: 20,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryBadge(String category) {
    Color color;
    IconData icon;

    switch (category) {
      case 'Cardio':
        color = Color(0xFF2196F3);
        icon = Icons.directions_run;
        break;
      case 'Strength':
        color = Color(0xFFFF5722);
        icon = Icons.fitness_center;
        break;
      case 'Flexibility':
        color = Color(0xFF9C27B0);
        icon = Icons.self_improvement;
        break;
      case 'Mixed':
        color = Color(0xFFFF9800);
        icon = Icons.sports_gymnastics;
        break;
      default:
        color = Colors.grey;
        icon = Icons.sports;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 16),
          SizedBox(width: 4),
          Text(
            category,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLevelBadge(String level) {
    Color color;

    switch (level) {
      case 'Beginner':
        color = Color(0xFF4CAF50);
        break;
      case 'Intermediate':
        color = Color(0xFFFF9800);
        break;
      case 'Advanced':
        color = Color(0xFFFF5722);
        break;
      default:
        color = Colors.grey;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        level,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }

  void _showClassDetails(
    BuildContext context,
    Map<String, dynamic> classData,
    AdminController controller,
  ) {
    final capacity = classData['capacity'] as int;
    final enrolled = classData['enrolled'] as int;
    final isFull = enrolled >= capacity;

    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Container(
          width: 500,
          constraints: BoxConstraints(maxHeight: 600),
          child: Column(
            children: [
              // Header
              Container(
                padding: EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF4facfe), Color(0xFF00f2fe)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            classData['name'] as String,
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        IconButton(
                          icon: Icon(Icons.close, color: Colors.white),
                          onPressed: () => Get.back(),
                        ),
                      ],
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.access_time, color: Colors.white, size: 18),
                        SizedBox(width: 6),
                        Text(
                          '${classData['time']} • ${classData['duration']} minutes',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white.withOpacity(0.9),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Content
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Capacity Status
                      Container(
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: isFull
                              ? Colors.red.withOpacity(0.1)
                              : Color(0xFF4CAF50).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isFull ? Colors.red : Color(0xFF4CAF50),
                            width: 2,
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              isFull ? Icons.block : Icons.event_available,
                              color: isFull ? Colors.red : Color(0xFF4CAF50),
                              size: 32,
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    isFull ? 'Class Full' : 'Spots Available',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: isFull
                                          ? Colors.red
                                          : Color(0xFF4CAF50),
                                    ),
                                  ),
                                  Text(
                                    '$enrolled / $capacity enrolled',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 24),

                      // Class Info
                      Text(
                        'Class Information',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey[800],
                        ),
                      ),
                      SizedBox(height: 16),
                      _buildInfoRow(
                        Icons.person,
                        'Instructor',
                        classData['instructor'] as String,
                      ),
                      _buildInfoRow(
                        Icons.category,
                        'Category',
                        classData['category'] as String,
                      ),
                      _buildInfoRow(
                        Icons.signal_cellular_alt,
                        'Level',
                        classData['level'] as String,
                      ),
                      _buildInfoRow(
                        Icons.timer,
                        'Duration',
                        '${classData['duration']} minutes',
                      ),
                      _buildInfoRow(
                        Icons.event_seat,
                        'Capacity',
                        '$capacity participants',
                      ),
                      SizedBox(height: 24),

                      // Class Description
                      Text(
                        'About This Class',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey[800],
                        ),
                      ),
                      SizedBox(height: 12),
                      Text(
                        'Join this exciting ${classData['category'].toString().toLowerCase()} class led by ${classData['instructor']}. Perfect for ${classData['level'].toString().toLowerCase()} level participants looking to improve their fitness.',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Actions
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(24),
                    bottomRight: Radius.circular(24),
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: isFull
                            ? null
                            : () {
                                Get.back();
                                Get.snackbar(
                                  'Success',
                                  'Booking confirmed for ${classData['name']}',
                                  snackPosition: SnackPosition.BOTTOM,
                                  backgroundColor: Color(0xFF4CAF50),
                                  colorText: Colors.white,
                                );
                              },
                        icon: Icon(Icons.event_available),
                        label: Text(isFull ? 'Class Full' : 'Book This Class'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isFull
                              ? Colors.grey
                              : Color(0xFF4facfe),
                          padding: EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 12),
                    OutlinedButton.icon(
                      onPressed: () {
                        Get.back();
                        Get.snackbar(
                          'Info',
                          'Edit class feature coming soon',
                          snackPosition: SnackPosition.BOTTOM,
                        );
                      },
                      icon: Icon(Icons.edit),
                      label: Text('Edit'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Color(0xFF4facfe),
                        side: BorderSide(color: Color(0xFF4facfe)),
                        padding: EdgeInsets.symmetric(
                          vertical: 12,
                          horizontal: 20,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Color(0xFF4facfe).withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: Color(0xFF4facfe), size: 20),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[800],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showAddClassDialog(BuildContext context, AdminController controller) {
    Get.snackbar(
      'Feature Coming Soon',
      'Add class functionality will be available soon',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Color(0xFF4facfe),
      colorText: Colors.white,
    );
  }
}
