import 'package:delivio_delivery_man/features/porfits/data/models/profits_response.dart';
import '../../../../core/networking/api_service.dart';

class ProfitsRepo {
  final ApiService _apiService;

  ProfitsRepo(this._apiService);

  Future<List<ProfitItem>> fetchProfits() async {
    try {
      final response = await _apiService.getProfits();
      print(response);
      if (response.status == true) {
        print("Profits fetched successfully");
        return response.data; // This should be List<ProfitItem>
      } else {
        print("Error: ${response.meta?.message ?? 'Unknown error'}");
        return [];
      }
    } catch (e) {
      print("Error fetching profits: $e");
      return [];
    }
  }
}