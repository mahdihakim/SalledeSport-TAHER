import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/admin_controller.dart';

/// Role Management (RBAC) Page
class RoleManagementPage extends StatelessWidget {
  const RoleManagementPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AdminController>();

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // App Bar with Gradient
          SliverAppBar(
            expandedHeight: 120,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: const Text(
                'Role Management',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFFF5722), Color(0xFFFFC107)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),
            ),
          ),

          // Content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Stats Row
                  Obx(
                    () => Row(
                      children: [
                        Expanded(
                          child: _buildStatCard(
                            'Total Roles',
                            '${controller.roles.length}',
                            Icons.security,
                            const Color(0xFFFF5722),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildStatCard(
                            'Total Users',
                            '${controller.roles.fold<int>(0, (sum, role) => sum + (role['users'] as int))}',
                            Icons.people,
                            const Color(0xFF2196F3),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildStatCard(
                            'Permissions',
                            '${controller.permissions.length}',
                            Icons.vpn_key,
                            const Color(0xFF4CAF50),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Roles Grid
                  const Text(
                    'System Roles',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  Obx(() {
                    final roles = controller.roles;
                    return GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: _getCrossAxisCount(context),
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                        childAspectRatio: 1.2,
                      ),
                      itemCount: roles.length,
                      itemBuilder: (context, index) {
                        final role = roles[index];
                        return _buildRoleCard(context, controller, role);
                      },
                    );
                  }),
                  const SizedBox(height: 24),

                  // Permissions Matrix
                  const Text(
                    'Permissions Matrix',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  _buildPermissionsMatrix(controller),
                  const SizedBox(height: 24),

                  // Role Hierarchy
                  const Text(
                    'Role Hierarchy',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  _buildRoleHierarchy(controller),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAssignRoleDialog(context, controller),
        icon: const Icon(Icons.person_add),
        label: const Text('Assign Role'),
        backgroundColor: const Color(0xFFFF5722),
      ),
    );
  }

  int _getCrossAxisCount(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width > 1200) return 4;
    if (width > 800) return 2;
    return 1;
  }

  Widget _buildStatCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(title, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
        ],
      ),
    );
  }

  Widget _buildRoleCard(
    BuildContext context,
    AdminController controller,
    Map<String, dynamic> role,
  ) {
    final color = Color(role['color']);
    final permissions = role['permissions'] as List<dynamic>;
    final hasAllPermissions = permissions.contains('all');

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () => _showRoleDetails(context, controller, role),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [color, color.withOpacity(0.7)],
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.shield,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  const Spacer(),
                  PopupMenuButton<String>(
                    icon: Icon(Icons.more_vert, color: Colors.grey[600]),
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                        value: 'edit',
                        child: Row(
                          children: [
                            Icon(Icons.edit, size: 18),
                            SizedBox(width: 8),
                            Text('Edit Role'),
                          ],
                        ),
                      ),
                      const PopupMenuItem(
                        value: 'permissions',
                        child: Row(
                          children: [
                            Icon(Icons.vpn_key, size: 18),
                            SizedBox(width: 8),
                            Text('Manage Permissions'),
                          ],
                        ),
                      ),
                      if (role['id'] != 'admin')
                        const PopupMenuItem(
                          value: 'delete',
                          child: Row(
                            children: [
                              Icon(Icons.delete, size: 18, color: Colors.red),
                              SizedBox(width: 8),
                              Text(
                                'Delete Role',
                                style: TextStyle(color: Colors.red),
                              ),
                            ],
                          ),
                        ),
                    ],
                    onSelected: (value) {
                      if (value == 'permissions') {
                        _showManagePermissionsDialog(context, controller, role);
                      }
                    },
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                role['name'],
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                role['description'],
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const Spacer(),
              const Divider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.people, size: 16, color: Colors.grey[600]),
                      const SizedBox(width: 4),
                      Text(
                        '${role['users']} users',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      hasAllPermissions
                          ? 'All Access'
                          : '${permissions.length} perms',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: color,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPermissionsMatrix(AdminController controller) {
    return Card(
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.all(16),
        child: Obx(() {
          final roles = controller.roles;
          final permissions = controller.permissions;

          return DataTable(
            headingRowColor: WidgetStateProperty.all(Colors.grey[100]),
            columns: [
              const DataColumn(
                label: Text(
                  'Permission',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              for (var role in roles)
                DataColumn(
                  label: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.shield, color: Color(role['color']), size: 20),
                      const SizedBox(height: 4),
                      Text(
                        role['name'],
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
            ],
            rows: permissions.where((perm) => perm['key'] != 'all').map((
              permission,
            ) {
              final permKey = permission['key'] as String;
              return DataRow(
                cells: [
                  DataCell(
                    Row(
                      children: [
                        Icon(_getPermissionIcon(permKey), size: 16),
                        const SizedBox(width: 8),
                        Text(_formatPermission(permKey)),
                      ],
                    ),
                  ),
                  for (var role in roles)
                    DataCell(
                      _hasPermission(role, permKey)
                          ? const Icon(Icons.check_circle, color: Colors.green)
                          : Icon(Icons.cancel, color: Colors.red[300]),
                    ),
                ],
              );
            }).toList(),
          );
        }),
      ),
    );
  }

  bool _hasPermission(Map<String, dynamic> role, String permission) {
    final permissions = role['permissions'] as List<dynamic>;
    return permissions.contains('all') || permissions.contains(permission);
  }

  IconData _getPermissionIcon(String permission) {
    if (permission.contains('view')) return Icons.visibility;
    if (permission.contains('manage')) return Icons.settings;
    if (permission.contains('send')) return Icons.send;
    if (permission.contains('book')) return Icons.calendar_today;
    return Icons.vpn_key;
  }

  String _formatPermission(String permission) {
    return permission
        .split('_')
        .map((word) => word[0].toUpperCase() + word.substring(1))
        .join(' ');
  }

  Widget _buildRoleHierarchy(AdminController controller) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Obx(() {
          final roles = controller.roles;
          return Column(
            children: [
              for (int i = 0; i < roles.length; i++) ...[
                Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Color(roles[i]['color']),
                            Color(roles[i]['color']).withOpacity(0.7),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        Icons.shield,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            roles[i]['name'],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            '${roles[i]['users']} users • ${(roles[i]['permissions'] as List).contains('all') ? 'Full Access' : '${(roles[i]['permissions'] as List).length} permissions'}',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Color(roles[i]['color']).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        'Level ${i + 1}',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Color(roles[i]['color']),
                        ),
                      ),
                    ),
                  ],
                ),
                if (i < roles.length - 1)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      children: [
                        const SizedBox(width: 20),
                        Icon(
                          Icons.arrow_downward,
                          color: Colors.grey[400],
                          size: 20,
                        ),
                      ],
                    ),
                  ),
              ],
            ],
          );
        }),
      ),
    );
  }

  void _showRoleDetails(
    BuildContext context,
    AdminController controller,
    Map<String, dynamic> role,
  ) {
    final color = Color(role['color']);
    final permissions = role['permissions'] as List<dynamic>;

    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          constraints: const BoxConstraints(maxWidth: 500),
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [color, color.withOpacity(0.7)],
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.shield,
                      color: Colors.white,
                      size: 32,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          role['name'],
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '${role['users']} users assigned',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Divider(),
              const SizedBox(height: 16),

              // Description
              Text(
                role['description'],
                style: TextStyle(color: Colors.grey[700]),
              ),
              const SizedBox(height: 24),

              // Permissions
              const Text(
                'Permissions:',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 12),
              if (permissions.contains('all'))
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.star, color: color),
                      const SizedBox(width: 8),
                      const Expanded(
                        child: Text(
                          'Full System Access (All Permissions)',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                )
              else
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: permissions.map((perm) {
                    return Chip(
                      avatar: Icon(_getPermissionIcon(perm), size: 16),
                      label: Text(
                        _formatPermission(perm),
                        style: const TextStyle(fontSize: 12),
                      ),
                      backgroundColor: color.withOpacity(0.1),
                    );
                  }).toList(),
                ),
              const SizedBox(height: 24),

              // Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Get.back(),
                      child: const Text('Close'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Get.back();
                        _showManagePermissionsDialog(context, controller, role);
                      },
                      style: ElevatedButton.styleFrom(backgroundColor: color),
                      child: const Text('Manage'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showManagePermissionsDialog(
    BuildContext context,
    AdminController controller,
    Map<String, dynamic> role,
  ) {
    final selectedPermissions = RxList<String>(
      List<String>.from(role['permissions'] as List<dynamic>),
    );

    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          constraints: const BoxConstraints(maxWidth: 600),
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Manage Permissions - ${role['name']}',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              const Text('Select permissions for this role:'),
              const SizedBox(height: 16),
              Container(
                constraints: const BoxConstraints(maxHeight: 400),
                child: SingleChildScrollView(
                  child: Obx(
                    () => Column(
                      children: controller.permissions.map((permission) {
                        final permKey = permission['key'] as String;
                        final isSelected = selectedPermissions.contains(
                          permKey,
                        );
                        return CheckboxListTile(
                          title: Text(_formatPermission(permKey)),
                          subtitle: Text(
                            _getPermissionDescription(permKey),
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey[600],
                            ),
                          ),
                          value: isSelected,
                          onChanged: (value) {
                            if (value == true) {
                              if (!selectedPermissions.contains(permKey)) {
                                selectedPermissions.add(permKey);
                              }
                            } else {
                              selectedPermissions.remove(permission);
                            }
                          },
                          dense: true,
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Get.back(),
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        role['permissions'] = selectedPermissions.toList();
                        Get.back();
                        Get.snackbar(
                          'Success',
                          'Permissions updated for ${role['name']}',
                          snackPosition: SnackPosition.BOTTOM,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(role['color']),
                      ),
                      child: const Text('Save Changes'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getPermissionDescription(String permission) {
    switch (permission) {
      case 'all':
        return 'Complete system access';
      case 'view_members':
        return 'Can view member profiles';
      case 'manage_members':
        return 'Can add, edit, delete members';
      case 'view_coaches':
        return 'Can view coach profiles';
      case 'manage_coaches':
        return 'Can add, edit, delete coaches';
      case 'view_schedule':
        return 'Can view class schedule';
      case 'manage_schedule':
        return 'Can create and modify classes';
      case 'book_classes':
        return 'Can book classes for members';
      case 'manage_classes':
        return 'Can manage class bookings';
      case 'view_analytics':
        return 'Can view analytics dashboard';
      case 'manage_payments':
        return 'Can process payments';
      case 'send_notifications':
        return 'Can send notifications to users';
      case 'manage_roles':
        return 'Can manage roles and permissions';
      default:
        return 'System permission';
    }
  }

  void _showAssignRoleDialog(BuildContext context, AdminController controller) {
    final selectedRole = Rx<String?>(null);
    final searchController = TextEditingController();

    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          constraints: const BoxConstraints(maxWidth: 500),
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Assign Role to User',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: searchController,
                decoration: const InputDecoration(
                  labelText: 'Search User',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                  hintText: 'Enter user name or email',
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Select Role:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Obx(
                () => Column(
                  children: controller.roles.map((role) {
                    final color = Color(role['color']);
                    return RadioListTile<String>(
                      title: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: color.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Icon(Icons.shield, color: color, size: 16),
                          ),
                          const SizedBox(width: 8),
                          Text(role['name']),
                        ],
                      ),
                      subtitle: Text(role['description']),
                      value: role['id'],
                      groupValue: selectedRole.value,
                      onChanged: (value) => selectedRole.value = value,
                      dense: true,
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Get.back(),
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Obx(
                      () => ElevatedButton(
                        onPressed: selectedRole.value == null
                            ? null
                            : () {
                                controller.assignRoleToUser(
                                  'user_id',
                                  selectedRole.value!,
                                );
                                Get.back();
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFF5722),
                        ),
                        child: const Text('Assign Role'),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
