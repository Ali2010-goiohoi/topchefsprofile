import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:untitled24/core/utils/app_colors.dart';

import '../managers/auth_view_model.dart';
import '../managers/category_view_model.dart';
import '../managers/recipe_view_model.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<AuthViewModel>().fetchUser(9); // User id
      context.read<CategoryViewModel>().fetchCategories();
      context.read<RecipeViewModel>().fetchRecipes();
    });
  }

  void _showProfileSheet(BuildContext context) {
    final user = context.read<AuthViewModel>().user;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SizedBox(
          height: MediaQuery.of(context).size.height * 0.8,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  if (user != null)
                    CircleAvatar(
                      radius: 50,
                      backgroundImage: NetworkImage(user.profilePhoto),
                    ),
                  const SizedBox(height: 16),
                  if (user != null)
                    Text(
                      "${user.firstName} ${user.lastName}",
                      style: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  if (user != null)
                    Text(user.username,
                        style: const TextStyle(color: Colors.grey)),
                  const SizedBox(height: 24),

                  if (user != null)
                    Text(
                      user.presentation,
                      style: const TextStyle(fontSize: 16),
                      textAlign: TextAlign.center,
                    ),
                  const SizedBox(height: 24),

                  if (user != null)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            Text("${user.recipesCount}",
                                style: const TextStyle(
                                    fontSize: 18, fontWeight: FontWeight.bold)),
                            const Text("Recipes"),
                          ],
                        ),
                        Column(
                          children: [
                            Text("${user.followerCount}",
                                style: const TextStyle(
                                    fontSize: 18, fontWeight: FontWeight.bold)),
                            const Text("Followers"),
                          ],
                        ),
                        Column(
                          children: [
                            Text("${user.followingCount}",
                                style: const TextStyle(
                                    fontSize: 18, fontWeight: FontWeight.bold)),
                            const Text("Following"),
                          ],
                        ),
                      ],
                    ),
                  const SizedBox(height: 24),

                  ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.edit),
                    label: const Text("Edit Profile"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final authVM = context.watch<AuthViewModel>();
    final categoryVM = context.watch<CategoryViewModel>();
    final recipeVM = context.watch<RecipeViewModel>();

    return Scaffold(
      backgroundColor: AppColors.backgroundBeige,
      appBar: AppBar(
        leading: Icon(Icons.arrow_back, size: 30, color: AppColors.redPinkMain),
        title: const Text(
          "@Neil_tran",
          style: TextStyle(
              color: AppColors.redPinkMain, fontWeight: FontWeight.w800),
        ),
        backgroundColor: AppColors.backgroundBeige,
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: AppColors.redPinkMain),
            onPressed: () => _showProfileSheet(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (authVM.isLoading)
              const Center(child: CircularProgressIndicator())
            else if (authVM.user != null)
              Row(
                children: [
                  CircleAvatar(
                    radius: 35,
                    backgroundImage: NetworkImage(authVM.user!.profilePhoto),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${authVM.user!.firstName} ${authVM.user!.lastName}",
                        style: const TextStyle(
                            color: AppColors.redPinkMain,
                            fontSize: 23,
                            fontWeight: FontWeight.w900),
                      ),
                      Text(authVM.user!.username,
                          style: const TextStyle(color: AppColors.redPinkMain,fontWeight: FontWeight.w500,fontSize: 15)),
                    ],
                  )
                ],
              ),

            const SizedBox(height: 24),

            const Text("Categories",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),

            if (categoryVM.isLoading)
              const Center(child: CircularProgressIndicator())
            else
              SizedBox(
                height: 110,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: categoryVM.categories.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    final category = categoryVM.categories[index];
                    return Container(
                      width: 100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.orange.shade100,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.network(category.image,
                              height: 50, fit: BoxFit.cover),
                          const SizedBox(height: 8),
                          Text(category.title,
                              style:
                              const TextStyle(fontWeight: FontWeight.w500)),
                        ],
                      ),
                    );
                  },
                ),
              ),

            const SizedBox(height: 24),

            const Text("Recipes",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),

            if (recipeVM.isLoading)
              const Center(child: CircularProgressIndicator())
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: recipeVM.recipes.length,
                itemBuilder: (context, index) {
                  final recipe = recipeVM.recipes[index];
                  return Card(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      leading: Image.network(recipe.photo,
                          width: 60, fit: BoxFit.cover),
                      title: Text(recipe.title),
                      subtitle: Text(
                          "${recipe.difficulty} • ${recipe.timeRequired} min • ⭐ ${recipe.rating}"),
                      onTap: () {},
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}
