import 'package:flutter/material.dart';
import '../models/profile_fitur.dart';
import '../widget/bottom_bar.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  static const routName = '/profilePage';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;
    return Scaffold(
      extendBody: true,
      backgroundColor: theme.surface,
      bottomNavigationBar: BottomBar(),
      appBar: AppBar(backgroundColor: Colors.lightBlue[50], toolbarHeight: 0),
      body: SafeArea(child: Column(children: [_appBar(theme), _konten(theme)])),
    );
  }

  Expanded _konten(ColorScheme theme) {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.fromLTRB(16, 8, 16, 0),
        child: Material(
          color: Colors.transparent,
          child: ListView.separated(
            physics: BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics(),
            ),
            itemCount: fitur.length,
            separatorBuilder: (_, __) => const Divider(
              height: 1,
              thickness: .5,
              indent: 56,
              endIndent: 16,
              color: Colors.black12,
            ),
            itemBuilder: (context, index) {
              final item = fitur[index];
              return _buildItem(item, theme);
            },
          ),
        ),
      ),
    );
  }

  Container _appBar(ColorScheme theme) {
    return Container(
      height: 110,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.lightBlue[50]!, Colors.blue[100]!],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(30)),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Hallo,',
                style: TextStyle(fontSize: 15, color: Colors.black54),
              ),
              Text(
                'Naufal Khalawani',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: theme.primary,
                ),
              ),
            ],
          ),
          const Spacer(),
          CircleAvatar(
            radius: 26,
            backgroundColor: Colors.blue[100],
            child: CircleAvatar(
              radius: 23,
              backgroundColor: theme.primary,
              child: const Icon(
                Icons.person_outline_rounded,
                color: Colors.white,
                size: 26,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildItem(ProfileFitur item, ColorScheme theme) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        child: Row(
          children: [
            Icon(item.icon, color: theme.primary, size: 26),
            const SizedBox(width: 18),
            Expanded(
              child: Text(item.title, style: const TextStyle(fontSize: 16)),
            ),
            const Icon(Icons.chevron_right_rounded, color: Colors.black26),
          ],
        ),
      ),
    );
  }
}
