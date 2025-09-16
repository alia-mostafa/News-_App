import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/feature/home/presentation/controller/cubit/home_cubit.dart';
import 'package:news_app/feature/home/presentation/widget/image_item_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  static const routeName = 'HomeScreen';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff202020),
      appBar: AppBar(
        backgroundColor: const Color(0xff1877F2),
        title: const Text(
          'News App',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state is GetArticleLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is GetArticleSuccess) {
            return ListView.builder(
              itemCount: state.articles.length,
              itemBuilder: (context, index) {
                final article = state.articles[index];
                return ImageItemWidget(
                  image: article.urlToImage ?? dummyImage,
                  title: article.title ?? "No Title",
                );
              },
            );
          } else if (state is GetArticleError) {
            return Center(
              child: Text(
                state.message ?? "Error loading data",
                style: const TextStyle(color: Colors.white),
              ),
            );
          }
          return Center(
            child: ElevatedButton(
              onPressed: () {
                context.read<HomeCubit>().getArticles(); 
              },
              child: const Text("Load News"),
            ),
          );
        },
      ),
    );
  }
}

String dummyImage =
    'https://images.theconversation.com/files/651621/original/file-20250226-32-jxjhmy.jpg?ixlib=rb-4.1.0&rect=0%2C0%2C5991%2C3997&q=20&auto=format&w=320&fit=clip&dpr=2&usm=12&cs=strip';
