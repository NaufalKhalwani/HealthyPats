import 'package:flutter/material.dart';
import '../models/animals.dart';
import '../widget/bottom_bar.dart';

class GroomingPage extends StatefulWidget {
  const GroomingPage({super.key});
  static const routName = '/grooming';

  @override
  State<GroomingPage> createState() => _GroomingPageState();
}

class _GroomingPageState extends State<GroomingPage> {
  int _selectedFilter = 0; // 0 = All, 1..n = animals index

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: theme.surface,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: const Text(
          'Grooming Time?',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border_rounded),
            onPressed: () {},
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _HeroBanner()),
          SliverPersistentHeader(
            pinned: true,
            delegate: _FilterHeaderDelegate(_selectedFilter, (i) {
              setState(() => _selectedFilter = i);
            }),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
            ).copyWith(bottom: 20),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: .75,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) => _ServiceCard(theme, index),
                childCount: jasa.length,
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomBar(),
    );
  }
}

class _HeroBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: Container(
        margin: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          image: const DecorationImage(
            image: AssetImage('assets/image/grooming.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: LinearGradient(
              colors: [Colors.transparent, theme.primary.withOpacity(.7)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // const Text(
              //   'Catrine',
              //   style: TextStyle(
              //     color: Colors.white,
              //     fontSize: 24,
              //     fontWeight: FontWeight.bold,
              //   ),
              // ),
              // const SizedBox(height: 4),
              // const Text(
              //   'Grooming tomorrow at 07:00 AM',
              //   style: TextStyle(color: Colors.white70, fontSize: 14),
              // ),
              // const SizedBox(height: 12),
              // FilledButton(
              //   onPressed: () {},
              //   style: FilledButton.styleFrom(
              //     backgroundColor: theme.onPrimary,
              //     foregroundColor: theme.primary,
              //     shape: RoundedRectangleBorder(
              //       borderRadius: BorderRadius.circular(18),
              //     ),
              //   ),
              //   child: const Text('See details'),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}

/* ------------- Filter Chips Header --------------- */
class _FilterHeaderDelegate extends SliverPersistentHeaderDelegate {
  final int selected;
  final ValueChanged<int> onTap;

  _FilterHeaderDelegate(this.selected, this.onTap);

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: animals.length + 1,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final isAll = index == 0;
          final label = isAll ? 'All' : animals[index - 1].name;
          final isSelected = selected == index;
          return ChoiceChip(
            label: Text(label),
            selected: isSelected,
            onSelected: (_) => onTap(index),
            showCheckmark: false,
            labelStyle: TextStyle(
              color: isSelected ? Colors.white : null,
              fontWeight: FontWeight.w600,
            ),
            selectedColor: Theme.of(context).colorScheme.primary,
            backgroundColor: Theme.of(context).colorScheme.surfaceVariant,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          );
        },
      ),
    );
  }

  @override
  double get maxExtent => 60;
  @override
  double get minExtent => 60;
  @override
  bool shouldRebuild(covariant _FilterHeaderDelegate oldDelegate) =>
      selected != oldDelegate.selected;
}

class _ServiceCard extends StatelessWidget {
  final ColorScheme theme;
  final int index;
  const _ServiceCard(this.theme, this.index);

  @override
  Widget build(BuildContext context) {
    final item = jasa[index];
    return Material(
      elevation: 2,
      borderRadius: BorderRadius.circular(18),
      color: theme.surface,
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () {},
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(18),
              ),
              child: Image.asset(item.image, height: 130, fit: BoxFit.cover),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Spacer(),
                    Text(
                      'Named service',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.star, color: Colors.amber, size: 14),
                        const SizedBox(width: 2),
                        Text('4.9', style: TextStyle(fontSize: 12)),
                        const Spacer(),
                        Text(
                          '\$99.9',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: theme.primary,
                          ),
                        ),
                        SizedBox(width: 5),
                        Icon(Icons.add_shopping_cart_outlined, size: 12),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
