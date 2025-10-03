import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intern_task/service.dart';
import 'package:intern_task/skill%20model.dart';

class SkillsScreen extends StatefulWidget {
  const SkillsScreen({super.key});

  @override
  State<SkillsScreen> createState() => _SkillsScreenState();
}

class _SkillsScreenState extends State<SkillsScreen> {
  final SkillService _service = SkillService();
  late Future<List<Skill>> _futureSkills;

  @override
  void initState() {
    super.initState();
    _futureSkills = _service.fetchSkillsSample();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Skills by Level',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
        backgroundColor: Colors.teal,
      ),
      body: FutureBuilder<List<Skill>>(
        future: _futureSkills,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else {
            final skills = snapshot.data ?? [];
            // Group skills and maintain desired order: Basic -> Intermediate -> Advanced
            final basic = skills.where((s) => s.level.toLowerCase() == 'basic').toList();
            final intermediate = skills.where((s) => s.level.toLowerCase() == 'intermediate').toList();
            final advanced = skills.where((s) => s.level.toLowerCase() == 'advanced').toList();

            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _LevelSection(title: 'Basic', items: basic),
                  _LevelSection(title: 'Intermediate', items: intermediate),
                  _LevelSection(title: 'Advanced', items: advanced),
                  const SizedBox(height: 24),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}

class _LevelSection extends StatelessWidget {
  final String title;
  final List<Skill> items;

  const _LevelSection({
    required this.title,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    final pageKey = PageStorageKey('horizontal-$title');

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 6.0),
            child: Text(
              title,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
            ),
          ),
          SizedBox(
            height: 170,
            child: items.isEmpty
                ? Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Text('No skills in $title', style: Theme.of(context).textTheme.bodyMedium),
            )
                : ListView.separated(
              key: pageKey,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              scrollDirection: Axis.horizontal,
              itemCount: items.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final skill = items[index];
                return _SkillCard(skill: skill);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _SkillCard extends StatelessWidget {
  final Skill skill;
  const _SkillCard({required this.skill});

  @override
  Widget build(BuildContext context) {
    const cardWidth = 150.0;

    return SizedBox(
      width: cardWidth,
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        clipBehavior: Clip.hardEdge,
        child: InkWell(
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(skill.name)));
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Image area
              Expanded(
                child: Container(
                  color: Colors.grey[200],
                  child: skill.image.isEmpty
                      ? Image.asset(
                    "assets/images/placeholder.jpg", // put your local asset here
                    fit: BoxFit.cover,
                    width: double.infinity,
                  )
                      : Image.network(
                    skill.image,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return const Center(
                          child: CircularProgressIndicator(strokeWidth: 2));
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return Image.asset(
                        "assets/images/placeholder.png", // fallback if network fails
                        fit: BoxFit.cover,
                        width: double.infinity,
                      );
                    },
                  ),

                ),
              ),
              // Name area
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  skill.name,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
