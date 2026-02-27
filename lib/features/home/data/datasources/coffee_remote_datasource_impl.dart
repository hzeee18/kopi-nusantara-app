import 'package:dio/dio.dart';
import '../models/coffee_model.dart';
import 'coffee_remote_datasource.dart';

class CoffeeRemoteDataSourceImpl implements CoffeeRemoteDataSource {
  CoffeeRemoteDataSourceImpl();

  @override
  Future<List<CoffeeModel>> getCoffeeList() async {
    try {
      await Future.delayed(const Duration(seconds: 1));

      final List<Map<String, dynamic>> dummyData = [
        {'id': '1', 'name': 'ICED AMERICANO', 'category': 'Black Coffee', "imageUrl": ""},
        {'id': '2', 'name': 'CAPPUCINO LATTE', 'category': 'Winter Special', "imageUrl": ""},
        {'id': '3', 'name': 'SILKY CAFEAU LAIT', 'category': 'Decaff', "imageUrl": ""},
        {'id': '4', 'name': 'ICED CHOCOLATE', 'category': 'Chocolate', "imageUrl": ""},
      ];

      return dummyData.map((json) => CoffeeModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw Exception('Gagal mengambil data kopi: ${e.message}');
    } catch (e) {
      throw Exception('Terjadi kesalahan: $e');
    }
  }

  @override
  Future<CoffeeModel> getCoffeeDetail(String id) async {
    try {
      await Future.delayed(const Duration(milliseconds: 800));

      final coffeeList = await getCoffeeList();
      final coffee = coffeeList.firstWhere(
        (coffee) => coffee.id == id,
        orElse: () => throw Exception('Kopi tidak ditemukan'),
      );

      return coffee;
    } on DioException catch (e) {
      throw Exception('Gagal mengambil detail kopi: ${e.message}');
    } catch (e) {
      throw Exception('Terjadi kesalahan: $e');
    }
  }
}
