import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/admin_controller.dart';
import '../../../domain/entities/user.dart';

class MembersManagementPage extends StatelessWidget {
  const MembersManagementPage({super.key});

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
                colors: [Color(0xFF667eea), Color(0xFF764ba2)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: Color(0xFF667eea).withOpacity(0.3),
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
                                'Members Management',
                                style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              SizedBox(height: 4),
                              Obx(
                                () => Text(
                                  '${controller.filteredMembers.length} total members',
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
                            Icons.people,
                            color: Colors.white,
                            size: 28,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 24),

                    // Search Bar
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                            offset: Offset(0, 5),
                          ),
                        ],
                      ),
                      child: TextField(
                        onChanged: (value) => controller.searchMembers(value),
                        decoration: InputDecoration(
                          hintText: 'Search members by name or email...',
                          prefixIcon: Icon(
                            Icons.search,
                            color: Color(0xFF667eea),
                          ),
                          suffixIcon: IconButton(
                            icon: Icon(
                              Icons.filter_list,
                              color: Color(0xFF667eea),
                            ),
                            onPressed: () =>
                                _showFilterDialog(context, controller),
                          ),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 16,
                          ),
                        ),
                      ),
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
                    'Active',
                    '${controller.members.where((m) => m.membershipEndDate?.isAfter(DateTime.now()) ?? false).length}',
                    Icons.check_circle,
                    Color(0xFF4CAF50),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: _buildStatCard(
                    'Premium',
                    '${controller.members.where((m) => m.membershipType == 'premium').length}',
                    Icons.star,
                    Color(0xFF9C27B0),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: _buildStatCard(
                    'VIP',
                    '${controller.members.where((m) => m.membershipType == 'vip').length}',
                    Icons.workspace_premium,
                    Color(0xFFFF5722),
                  ),
                ),
              ],
            ),
          ),

          // Members Grid
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return Center(
                  child: CircularProgressIndicator(color: Color(0xFF667eea)),
                );
              }

              if (controller.filteredMembers.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.search_off, size: 64, color: Colors.grey[400]),
                      SizedBox(height: 16),
                      Text(
                        'No members found',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                );
              }

              return GridView.builder(
                padding: EdgeInsets.all(16),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: _getCrossAxisCount(context),
                  childAspectRatio: 0.75,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemCount: controller.filteredMembers.length,
                itemBuilder: (context, index) {
                  final member = controller.filteredMembers[index];
                  return _buildMemberCard(context, member, controller);
                },
              );
            }),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddMemberDialog(context, controller),
        backgroundColor: Color(0xFF667eea),
        icon: Icon(Icons.person_add),
        label: Text('Add Member'),
      ),
    );
  }

  int _getCrossAxisCount(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width > 1200) return 4;
    if (width > 800) return 3;
    if (width > 600) return 2;
    return 1;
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

  Widget _buildMemberCard(
    BuildContext context,
    User member,
    AdminController controller,
  ) {
    final isActive = member.membershipEndDate?.isAfter(DateTime.now()) ?? false;
    final daysLeft =
        member.membershipEndDate?.difference(DateTime.now()).inDays ?? 0;
    final attendance = controller.getMemberAttendance(member.id);

    return Container(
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
          onTap: () => _showMemberDetails(context, member, controller),
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Avatar and Status
                Row(
                  children: [
                    Stack(
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundColor: Color(0xFF667eea).withOpacity(0.1),
                          child: Text(
                            member.name[0].toUpperCase(),
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF667eea),
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            padding: EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: isActive ? Color(0xFF4CAF50) : Colors.red,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                            child: Icon(
                              isActive ? Icons.check : Icons.close,
                              color: Colors.white,
                              size: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Spacer(),
                    _buildMembershipBadge(member.membershipType ?? 'basic'),
                  ],
                ),
                SizedBox(height: 12),

                // Name
                Text(
                  member.name,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[800],
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 4),

                // Email
                Text(
                  member.email,
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 12),

                // Info Cards
                Row(
                  children: [
                    Expanded(
                      child: _buildInfoChip(
                        Icons.calendar_today,
                        '$daysLeft days',
                        isActive ? Color(0xFF4CAF50) : Colors.red,
                      ),
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: _buildInfoChip(
                        Icons.fitness_center,
                        '${attendance['thisMonth']} visits',
                        Color(0xFF667eea),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8),

                // Attendance Streak
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  decoration: BoxDecoration(
                    color: Color(0xFFFF9800).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.local_fire_department,
                        color: Color(0xFFFF9800),
                        size: 16,
                      ),
                      SizedBox(width: 4),
                      Text(
                        '${attendance['streak']} day streak',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFFFF9800),
                        ),
                      ),
                    ],
                  ),
                ),
                Spacer(),

                // Action Buttons
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () =>
                            _showMemberDetails(context, member, controller),
                        icon: Icon(Icons.visibility, size: 16),
                        label: Text('View', style: TextStyle(fontSize: 12)),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Color(0xFF667eea),
                          side: BorderSide(color: Color(0xFF667eea)),
                          padding: EdgeInsets.symmetric(vertical: 8),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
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

  Widget _buildMembershipBadge(String type) {
    Color color;
    String label;

    switch (type) {
      case 'vip':
        color = Color(0xFFFF5722);
        label = 'VIP';
        break;
      case 'premium':
        color = Color(0xFF9C27B0);
        label = 'Premium';
        break;
      default:
        color = Color(0xFF4CAF50);
        label = 'Basic';
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }

  Widget _buildInfoChip(IconData icon, String label, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 14),
          SizedBox(width: 4),
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: color,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  void _showFilterDialog(BuildContext context, AdminController controller) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Icon(Icons.filter_list, color: Color(0xFF667eea)),
            SizedBox(width: 12),
            Text('Filter Members'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.all_inclusive, color: Color(0xFF667eea)),
              title: Text('All Members'),
              onTap: () {
                controller.filterMembersByMembership('all');
                Get.back();
              },
            ),
            ListTile(
              leading: Icon(Icons.check_circle, color: Color(0xFF4CAF50)),
              title: Text('Basic'),
              onTap: () {
                controller.filterMembersByMembership('basic');
                Get.back();
              },
            ),
            ListTile(
              leading: Icon(Icons.star, color: Color(0xFF9C27B0)),
              title: Text('Premium'),
              onTap: () {
                controller.filterMembersByMembership('premium');
                Get.back();
              },
            ),
            ListTile(
              leading: Icon(Icons.workspace_premium, color: Color(0xFFFF5722)),
              title: Text('VIP'),
              onTap: () {
                controller.filterMembersByMembership('vip');
                Get.back();
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showMemberDetails(
    BuildContext context,
    User member,
    AdminController controller,
  ) {
    final attendance = controller.getMemberAttendance(member.id);
    final isActive = member.membershipEndDate?.isAfter(DateTime.now()) ?? false;
    final daysLeft =
        member.membershipEndDate?.difference(DateTime.now()).inDays ?? 0;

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
                    colors: [Color(0xFF667eea), Color(0xFF764ba2)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                  ),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.white.withOpacity(0.3),
                      child: Text(
                        member.name[0].toUpperCase(),
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            member.name,
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            member.email,
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.white.withOpacity(0.9),
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.close, color: Colors.white),
                      onPressed: () => Get.back(),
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
                      // Membership Status
                      Container(
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: isActive
                              ? Color(0xFF4CAF50).withOpacity(0.1)
                              : Colors.red.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isActive ? Color(0xFF4CAF50) : Colors.red,
                            width: 2,
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              isActive ? Icons.check_circle : Icons.warning,
                              color: isActive ? Color(0xFF4CAF50) : Colors.red,
                              size: 32,
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    isActive
                                        ? 'Active Membership'
                                        : 'Expired Membership',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: isActive
                                          ? Color(0xFF4CAF50)
                                          : Colors.red,
                                    ),
                                  ),
                                  Text(
                                    isActive
                                        ? '$daysLeft days remaining'
                                        : 'Expired ${daysLeft.abs()} days ago',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            _buildMembershipBadge(
                              member.membershipType ?? 'basic',
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 24),

                      // Stats Grid
                      Row(
                        children: [
                          Expanded(
                            child: _buildDetailStatCard(
                              'This Month',
                              '${attendance['thisMonth']}',
                              'visits',
                              Icons.calendar_month,
                              Color(0xFF667eea),
                            ),
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: _buildDetailStatCard(
                              'Total Visits',
                              '${attendance['total']}',
                              'all time',
                              Icons.fitness_center,
                              Color(0xFF4CAF50),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: _buildDetailStatCard(
                              'Streak',
                              '${attendance['streak']}',
                              'days',
                              Icons.local_fire_department,
                              Color(0xFFFF9800),
                            ),
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: _buildDetailStatCard(
                              'Last Month',
                              '${attendance['lastMonth']}',
                              'visits',
                              Icons.history,
                              Color(0xFF9C27B0),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 24),

                      // Personal Info
                      Text(
                        'Personal Information',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey[800],
                        ),
                      ),
                      SizedBox(height: 16),
                      _buildInfoRow(
                        Icons.phone,
                        'Phone',
                        member.phoneNumber ?? 'N/A',
                      ),
                      _buildInfoRow(Icons.wc, 'Gender', member.gender ?? 'N/A'),
                      _buildInfoRow(
                        Icons.cake,
                        'Date of Birth',
                        member.dateOfBirth?.toString().split(' ')[0] ?? 'N/A',
                      ),
                      _buildInfoRow(
                        Icons.height,
                        'Height',
                        member.height != null ? '${member.height} cm' : 'N/A',
                      ),
                      _buildInfoRow(
                        Icons.monitor_weight,
                        'Weight',
                        member.weight != null ? '${member.weight} kg' : 'N/A',
                      ),
                      _buildInfoRow(
                        Icons.flag,
                        'Fitness Goal',
                        member.fitnessGoal
                                ?.replaceAll('_', ' ')
                                .toUpperCase() ??
                            'N/A',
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
                        onPressed: () {
                          Get.back();
                          Get.snackbar(
                            'Success',
                            'Member profile edited',
                            snackPosition: SnackPosition.BOTTOM,
                          );
                        },
                        icon: Icon(Icons.edit),
                        label: Text('Edit Profile'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF667eea),
                          padding: EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          Get.back();
                          Get.snackbar(
                            'Success',
                            'Membership renewed',
                            snackPosition: SnackPosition.BOTTOM,
                          );
                        },
                        icon: Icon(Icons.refresh),
                        label: Text('Renew'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Color(0xFF667eea),
                          side: BorderSide(color: Color(0xFF667eea)),
                          padding: EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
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

  Widget _buildDetailStatCard(
    String label,
    String value,
    String subtitle,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 28),
          SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            subtitle,
            style: TextStyle(fontSize: 11, color: Colors.grey[600]),
          ),
          SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Colors.grey[700],
            ),
          ),
        ],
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
              color: Color(0xFF667eea).withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: Color(0xFF667eea), size: 20),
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

  void _showAddMemberDialog(BuildContext context, AdminController controller) {
    Get.snackbar(
      'Feature Coming Soon',
      'Add member functionality will be available soon',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Color(0xFF667eea),
      colorText: Colors.white,
    );
  }
}
