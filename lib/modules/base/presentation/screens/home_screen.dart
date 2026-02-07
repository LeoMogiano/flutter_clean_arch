import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_app/core/i18n/strings.g.dart';
import 'package:my_app/modules/base/application/bloc/home_bloc.dart';
import 'package:my_app/modules/base/domain/entity/book.dart';
import 'package:sizer/sizer.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _tapCount = 0;
  bool _showMessage = false;

  void _handleTap() {
    setState(() {
      _tapCount++;
      if (_tapCount >= 10) {
        _showMessage = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final blocState = context.watch<HomeBloc>().state;
    final t = Translations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: GestureDetector(
          onTap: _handleTap,
          child: Text(t.login.button),
        ),
      ),
      body: Column(
        children: [
          if (_showMessage)
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text('You found the hidden message! 🎉'),
            )
          else
            Expanded(
              child: switch (blocState) {
                HomeInitial() => Center(
                  child: Text(
                    'Welcome to the Book App!',
                    style: TextStyle(fontSize: 24.sp),
                  ),
                ),
                HomeLoading() => const Center(child: CircularProgressIndicator()),
                HomeLoaded(:final books) => BookList(books),
                _ => const Center(child: Text('Unknown state')),
              },
            ),
        ],
      ),
    );
  }
}

class BookList extends StatelessWidget {
  const BookList(this.books, {super.key});
  final List<Book> books;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      clipBehavior: Clip.none,
      slivers: [
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) {
              final book = books[index];
              return ListTile(
                key: ValueKey(book.id),
                title: Text(
                  book.title,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18.sp),
                ),
                subtitle: book.thumbnailUrl != null
                    ? CachedNetworkImage(
                        height: 20.h,
                        imageUrl: book.thumbnailUrl!,
                        placeholder: (context, url) => const Center(
                          child: CircularProgressIndicator(),
                        ),
                        errorWidget: (context, url, error) => const Icon(Icons.error),
                      )
                    : null,
              );
            },
            childCount: books.length,
          ),
        ),
      ],
    );
  }
}
