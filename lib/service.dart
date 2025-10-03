import 'dart:convert';

import 'package:intern_task/skill%20model.dart';

class SkillService {
  // Future<List<Skill>> fetchSkillsFromApi() async {
  //   final resp = await http.get(Uri.parse('https://your.api/skills'));
  //   if (resp.statusCode == 200) {
  //     final List data = json.decode(resp.body);
  //     return data.map((e) => Skill.fromJson(e)).toList();
  //   } else {
  //     throw Exception('Failed to load skills');
  //   }
  // }

  Future<List<Skill>> fetchSkillsSample() async {
    const sampleJson = '''
    [
      {"name": "Dribbling", "level": "Basic", "image": ""},
      {"name": "Passing", "level": "Basic", "image": ""},
      {"name": "Shooting", "level": "Basic", "image": ""},
      {"name": "Positioning", "level": "Basic", "image": ""},
      {"name": "Ball Control", "level": "Basic", "image": ""},
      {"name": "Heading", "level": "Basic", "image": ""},
      {"name": "Tackling", "level": "Basic", "image": ""},
      {"name": "Juggling", "level": "Basic", "image": ""},

      {"name": "Vault", "level": "Intermediate", "image": ""},
      {"name": "Sprints", "level": "Intermediate", "image": ""},
      {"name": "Agility Ladder", "level": "Intermediate", "image": ""},
      {"name": "Feints", "level": "Intermediate", "image": ""},
      {"name": "Through Balls", "level": "Intermediate", "image": ""},
      {"name": "Crossing", "level": "Intermediate", "image": ""},
      {"name": "Set Pieces", "level": "Intermediate", "image": ""},
      {"name": "Marker Awareness", "level": "Intermediate", "image": ""},

      {"name": "Agility", "level": "Advanced", "image": ""},
      {"name": "Tactical Vision", "level": "Advanced", "image": ""},
      {"name": "Precision Shooting", "level": "Advanced", "image": ""},
      {"name": "Counter-Attack", "level": "Advanced", "image": ""},
      {"name": "Press Resistance", "level": "Advanced", "image": ""},
      {"name": "High-Tempo Passing", "level": "Advanced", "image": ""},
      {"name": "Spatial Awareness", "level": "Advanced", "image": ""},
      {"name": "Advanced Dribbling", "level": "Advanced", "image": ""}
    ]
    ''';

    await Future.delayed(const Duration(milliseconds: 300));
    final data = json.decode(sampleJson) as List<dynamic>;
    return data.map((e) => Skill.fromJson(e as Map<String, dynamic>)).toList();
  }
}