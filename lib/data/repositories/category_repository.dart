
import '../../core/api_client.dart';
import '../models/category_model.dart';

class CategoryRepository {
  final ApiClient apiClient;

  CategoryRepository(this.apiClient);

  Future<List<Category>> getCategories() async {
    final response = await apiClient.get("/categories/list");
    final List data = response.data;
    return data.map((e) => Category.fromJson(e)).toList();
  }

  Future<Category> getCategoryDetail(int id) async {
    final response = await apiClient.get("/categories/detail/$id");
    return Category.fromJson(response.data);
  }
}
