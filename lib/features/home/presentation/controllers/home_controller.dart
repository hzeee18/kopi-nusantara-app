import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/logging/logger.dart';
import '../../domain/entities/coffee_entity.dart';
import '../../domain/usecases/get_coffee_list_usecase.dart';
import 'home_state.dart';

class HomeController extends StateNotifier<HomeState> {
  final GetCoffeeListUseCase getCoffeeListUseCase;
  final Logger _logger;

  HomeController({required this.getCoffeeListUseCase, required Logger logger})
      : _logger = logger,
        super(HomeInitial()) {
    fetchCoffees();
  }

  List<CoffeeEntity> coffees = [];
  List<CoffeeEntity> filteredCoffees = [];
  String _selectedCategory = 'Popular';

  String get selectedCategory => _selectedCategory;

  static const List<String> categories = ['Popular', 'Black Coffee', 'Winter Special', 'Decaff', 'Chocolate'];

  Future<void> fetchCoffees() async {
    try {
      _logger.d('Mengambil daftar kopi');
      state = HomeLoading();
      final result = await getCoffeeListUseCase();
      result.fold(
        (error) {
          _logger.e('Gagal mengambil daftar kopi', data: {'error': error});
          state = HomeError(error);
        },
        (data) {
          _logger.i('Daftar kopi berhasil dimuat', data: {'count': data.length});
          coffees = data;
          filteredCoffees = data;
          state = HomeLoaded(data);
        },
      );
    } catch (e) {
      _logger.e('Exception saat fetchCoffees', error: e);
      state = HomeError(e.toString());
    }
  }

  void filterByCategory(String category) {
    _logger.d('Filter kategori', data: {'category': category});
    _selectedCategory = category;
    if (category == 'Popular') {
      filteredCoffees = coffees;
    } else {
      filteredCoffees = coffees
          .where((coffee) => coffee.category == category)
          .toList();
    }
    _logger.d('Hasil filter', data: {'count': filteredCoffees.length});
    state = HomeLoaded(filteredCoffees);
  }

  void searchCoffees(String query) {
    if (query.isEmpty) {
      filteredCoffees = coffees;
    } else {
      filteredCoffees = coffees
          .where((coffee) =>
              coffee.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    _logger.d('Search kopi', data: {'query': query, 'results': filteredCoffees.length});
    state = HomeLoaded(filteredCoffees);
  }
}
