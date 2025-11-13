import 'package:flutter/material.dart';
import 'package:toku/components/category_item.dart';
import 'package:toku/screens/colors.dart';
import 'package:toku/screens/family_members.dart';
import 'package:toku/screens/numbers_page.dart';
import 'package:toku/screens/phrases_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 247, 237, 204),
      appBar: AppBar(
        backgroundColor: const Color(0xff6B4226),
        title: const Text(
          'Toku',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Column(
        children: [
          category(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) {
                  return const Numberspage();
                }),
              );
            },
            text: 'Numbers',
            color: const Color(0xffEF9235),
          ),
          category(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) {
                  return const FamilyMembersPage();
                }),
              );
            },
            text: 'FamilyMembers',
            color: const Color(0xff458B00),
          ),
          category(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) {
                  return const Colorspage();
                }),
              );
            },
            text: 'Colors',
            color: const Color.fromARGB(242, 106, 48, 124),
          ),
          category(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) {
                  return const PhrasesPage();
                }),
              );
            },
            text: 'Phrases',
            color: const Color.fromARGB(255, 90, 179, 231),
          ),
        ],
      ),
    );
  }
}
