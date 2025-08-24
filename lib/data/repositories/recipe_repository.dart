
import '../../core/api_client.dart';
import '../models/recipe_model.dart';

class RecipeRepository {
  final ApiClient apiClient;

  RecipeRepository(this.apiClient);

  Future<List<Recipe>> getRecipes({int? categoryId}) async {
    final response = await apiClient.get(
      "/recipes/list",
      query: categoryId != null ? {"categoryId": categoryId} : null,
    );
    final List data = response.data;
    return data.map((e) => Recipe.fromJson(e)).toList();
  }

  Future<Recipe> getRecipeDetail(int id) async {
    final response = await apiClient.get("/recipes/detail/$id");
    return Recipe.fromJson(response.data);
  }
}
