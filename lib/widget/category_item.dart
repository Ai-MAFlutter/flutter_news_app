import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_application/cubits/news_cubit.dart';
import 'package:news_application/screen/news_screen.dart';

class CategoryItem extends StatelessWidget {
  final String category;
  final String name;
  final IconData iconShape;
  final Color cardColor;

  const CategoryItem({
    super.key,
    required this.iconShape,
    required this.name,
    required this.cardColor,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(50)),
      width: 150,
      height: 200,
      child: GestureDetector(
        onTap: () {
          context.read<NewsCubit>().fetchNews(category);
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => NewsScreen(category: category),
            ),
          );
        },
        child: Card(
          color: cardColor,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(iconShape, size: 50, color: Colors.white),
              Text(
                name,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
