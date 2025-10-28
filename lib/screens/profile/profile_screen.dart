import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_dialog.dart';
import '../../core/constants.dart';
import '../../providers/auth_provider.dart';
import '../../providers/order_provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    final authProvider = context.read<AuthProvider>();
    if (authProvider.currentUser != null) {
      context.read<OrderProvider>().subscribeToUserOrders(authProvider.currentUser!.uid);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/home'),
        ),
      ),
      body: Consumer<AuthProvider>(
        builder: (context, authProvider, _) {
          final user = authProvider.currentUser;

          if (user == null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.person_outline, size: 100, color: Colors.grey),
                  const SizedBox(height: 16),
                  const Text('Please log in to view your profile'),
                  const SizedBox(height: 24),
                  AppButton(
                    text: 'Sign In',
                    onPressed: () => context.go('/login'),
                    width: 200,
                  ),
                ],
              ),
            );
          }

          return SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(AppConstants.defaultPadding * 2),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 50,
                        backgroundColor: AppConstants.primaryGreen,
                        child: Text(
                          user.displayName.isNotEmpty
                              ? user.displayName[0].toUpperCase()
                              : 'U',
                          style: const TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        user.displayName,
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        user.email,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: Colors.grey,
                            ),
                      ),
                      if (user.isAdmin) ...[
                        const SizedBox(height: 8),
                        Chip(
                          label: const Text('Admin'),
                          backgroundColor: AppConstants.primaryGreen,
                          labelStyle: const TextStyle(color: Colors.white),
                        ),
                      ],
                    ],
                  ),
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.shopping_bag_outlined),
                  title: const Text('My Orders'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {},
                ),
                Consumer<OrderProvider>(
                  builder: (context, orderProvider, _) {
                    if (orderProvider.userOrders.isEmpty) {
                      return const Padding(
                        padding: EdgeInsets.all(AppConstants.defaultPadding),
                        child: Text('No orders yet'),
                      );
                    }

                    return ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: orderProvider.userOrders.length,
                      itemBuilder: (context, index) {
                        final order = orderProvider.userOrders[index];
                        return Card(
                          margin: const EdgeInsets.symmetric(
                            horizontal: AppConstants.defaultPadding,
                            vertical: 8,
                          ),
                          child: ListTile(
                            title: Text('Order #${order.id.substring(0, 8)}'),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  DateFormat('MMM dd, yyyy').format(order.createdAt),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  AppConstants.formatCurrency(order.totalAmount),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: AppConstants.primaryGreen,
                                  ),
                                ),
                              ],
                            ),
                            trailing: Chip(
                              label: Text(order.status),
                              backgroundColor: AppConstants.getStatusColor(order.status)
                                  .withValues(alpha: 0.2),
                              labelStyle: TextStyle(
                                color: AppConstants.getStatusColor(order.status),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
                const SizedBox(height: 24),
                Padding(
                  padding: const EdgeInsets.all(AppConstants.defaultPadding),
                  child: AppButton(
                    text: 'Sign Out',
                    icon: Icons.logout,
                    onPressed: () async {
                      final confirmed = await showConfirmDialog(
                        context: context,
                        title: 'Sign Out',
                        message: 'Are you sure you want to sign out?',
                        confirmText: 'Sign Out',
                      );

                      if (confirmed == true && context.mounted) {
                        await context.read<AuthProvider>().signOut();
                        if (context.mounted) {
                          context.go('/login');
                        }
                      }
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
