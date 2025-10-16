import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubits/auth_cubit.dart';
import '../models/address.dart';
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil'),
      ),
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthUnauthenticated) {
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (_) => const LoginScreen()),
              (route) => false,
            );
          }
        },
        builder: (context, state) {
          if (state is AuthAuthenticated) {
            final user = state.user;

            return SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(32),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Theme.of(context).primaryColor,
                          Theme.of(context).primaryColor.withOpacity(0.7),
                        ],
                      ),
                    ),
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.person,
                            size: 60,
                            color: Colors.blue,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          user.name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          user.email,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Hesap Bilgileri',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Card(
                          child: Column(
                            children: [
                              _buildInfoTile(
                                icon: Icons.person,
                                title: 'Ad Soyad',
                                subtitle: user.name,
                              ),
                              const Divider(height: 1),
                              _buildInfoTile(
                                icon: Icons.email,
                                title: 'Email',
                                subtitle: user.email,
                              ),
                              const Divider(height: 1),
                              _buildInfoTile(
                                icon: Icons.phone,
                                title: 'Telefon',
                                subtitle: user.phone,
                              ),
                              const Divider(height: 1),
                              _buildInfoTile(
                                icon: Icons.location_on,
                                title: 'Adres',
                                subtitle: user.address?.toString() ?? 'Adres bilgisi girilmemiş',
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        const Text(
                          'Ayarlar',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Card(
                          child: Column(
                            children: [
                              _buildMenuTile(
                                icon: Icons.edit_location,
                                title: 'Adres Güncelle',
                                onTap: () {
                                  _showAddressUpdateDialog(context, user.address);
                                },
                              ),
                              const Divider(height: 1),
                              _buildMenuTile(
                                icon: Icons.notifications,
                                title: 'Bildirimler',
                                onTap: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Bu özellik yakında eklenecek'),
                                    ),
                                  );
                                },
                              ),
                              const Divider(height: 1),
                              _buildMenuTile(
                                icon: Icons.language,
                                title: 'Dil',
                                trailing: const Text('Türkçe'),
                                onTap: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Bu özellik yakında eklenecek'),
                                    ),
                                  );
                                },
                              ),
                              const Divider(height: 1),
                              _buildMenuTile(
                                icon: Icons.help_outline,
                                title: 'Yardım',
                                onTap: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Bu özellik yakında eklenecek'),
                                    ),
                                  );
                                },
                              ),
                              const Divider(height: 1),
                              _buildMenuTile(
                                icon: Icons.info_outline,
                                title: 'Hakkında',
                                onTap: () {
                                  showAboutDialog(
                                    context: context,
                                    applicationName: 'Fly App',
                                    applicationVersion: '1.0.0',
                                    applicationIcon: const Icon(
                                      Icons.flight_takeoff,
                                      size: 48,
                                      color: Colors.blue,
                                    ),
                                    children: [
                                      const Text(
                                        'Uçak bileti rezervasyon uygulaması',
                                      ),
                                    ],
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              showDialog(
                                context: context,
                                builder: (ctx) => AlertDialog(
                                  title: const Text('Çıkış Yap'),
                                  content: const Text(
                                    'Çıkış yapmak istediğinizden emin misiniz?',
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.of(ctx).pop(),
                                      child: const Text('İptal'),
                                    ),
                                    ElevatedButton(
                                      onPressed: () {
                                        Navigator.of(ctx).pop();
                                        context.read<AuthCubit>().logout();
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.red,
                                        foregroundColor: Colors.white,
                                      ),
                                      child: const Text('Çıkış Yap'),
                                    ),
                                  ],
                                ),
                              );
                            },
                            icon: const Icon(Icons.logout),
                            label: const Text('Çıkış Yap'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }

          return const Center(
            child: CircularProgressIndicator(),
          );
        },
      ),
    );
  }

  Widget _buildInfoTile({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.blue.shade50,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: Colors.blue),
      ),
      title: Text(
        title,
        style: TextStyle(
          color: Colors.grey.shade600,
          fontSize: 12,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildMenuTile({
    required IconData icon,
    required String title,
    Widget? trailing,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.blue),
      title: Text(title),
      trailing: trailing ?? const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }

  void _showAddressUpdateDialog(BuildContext context, Address? currentAddress) {
    final TextEditingController labelController = TextEditingController(
      text: currentAddress?.addressLabel ?? '',
    );
    final TextEditingController streetController = TextEditingController(
      text: currentAddress?.street ?? '',
    );
    final TextEditingController cityController = TextEditingController(
      text: currentAddress?.city ?? '',
    );
    final TextEditingController countryController = TextEditingController(
      text: currentAddress?.country ?? '',
    );

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Adres Güncelle'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: labelController,
                decoration: const InputDecoration(
                  labelText: 'Adres Etiketi (İsteğe bağlı)',
                  hintText: 'Örn: Ev, İş',
                  border: OutlineInputBorder(),
                ),
                maxLength: 50,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: streetController,
                decoration: const InputDecoration(
                  labelText: 'Sokak/Cadde*',
                  hintText: 'Sokak veya cadde adı',
                  border: OutlineInputBorder(),
                ),
                maxLines: 2,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: cityController,
                decoration: const InputDecoration(
                  labelText: 'Şehir*',
                  hintText: 'Şehir adı',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: countryController,
                decoration: const InputDecoration(
                  labelText: 'Ülke*',
                  hintText: 'Ülke adı',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('İptal'),
          ),
          ElevatedButton(
            onPressed: () {
              final street = streetController.text.trim();
              final city = cityController.text.trim();
              final country = countryController.text.trim();

              if (street.isEmpty || city.isEmpty || country.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Lütfen tüm zorunlu alanları doldurun'),
                    backgroundColor: Colors.red,
                  ),
                );
                return;
              }

              final newAddress = Address(
                addressLabel: labelController.text.trim().isEmpty
                    ? null
                    : labelController.text.trim(),
                street: street,
                city: city,
                country: country,
              );

              Navigator.of(ctx).pop();
              context.read<AuthCubit>().updateAddress(newAddress);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Adres güncelleniyor...'),
                ),
              );
            },
            child: const Text('Güncelle'),
          ),
        ],
      ),
    );
  }
}
