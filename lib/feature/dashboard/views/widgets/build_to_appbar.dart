import 'package:flutter/material.dart';
import 'package:fruit_dashboard/utils/app_images.dart';

class BuildToAppBar extends StatelessWidget {
  const BuildToAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 10),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: const TextSpan(
                    children: [
                      TextSpan(
                        text: 'ALWADI ',
                        style: TextStyle(
                          color: Color(0xFF222222),
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.3,
                        ),
                      ),
                      TextSpan(
                        text: 'GO',
                        style: TextStyle(
                          color: Color(0xFFF57C00),
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Overview',
                  style: TextStyle(color: Color(0xFF7A7F80), fontSize: 13),
                ),
              ],
            ),
          ),
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 255, 241, 230),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: const Color.fromARGB(255, 249, 223, 197),
              ),
            ),
            child: IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.notifications_none_rounded,
                color: Color(0xFF222222),
                size: 22,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFF57C00), width: 1.6),
            ),
            child: ClipOval(
              child: Image.asset(
                'assets/images/profile_alwadi_2.png',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.person, color: Color(0xFFF57C00));
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
