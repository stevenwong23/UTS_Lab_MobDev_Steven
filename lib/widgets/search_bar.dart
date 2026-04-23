import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/news_provider.dart';

class SearchBarWidget extends StatelessWidget {
  const SearchBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<NewsProvider>();

    return TextField(
      style: const TextStyle(color: Colors.black87),
      decoration: InputDecoration(
        hintText: "Search news...",
        hintStyle: const TextStyle(color: Colors.grey),

        prefixIcon: const Icon(Icons.search, color: Colors.grey),

        filled: true,
        fillColor: Colors.white,

        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Colors.blue),
        ),

        // tombol clear (lebih berguna daripada icon tune)
        suffixIcon: IconButton(
          icon: const Icon(Icons.close, color: Colors.grey),
          onPressed: () {
            provider.search('');
          },
        ),
      ),
      onChanged: provider.search,
    );
  }
}