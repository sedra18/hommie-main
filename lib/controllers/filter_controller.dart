
import 'package:get/get.dart';

class FilterController extends GetxController {
 
  var city = ''.obs;
  var governorate = ''.obs;

 
  var minPrice = 'No min'.obs;
  var maxPrice = 'No max'.obs;
  var minRooms = 'No min'.obs;
  var maxRooms = 'No max'.obs;
  var minSize = 'No min'.obs;
  var maxSize = 'No max'.obs;


  void applyFilters() {
    print('Applying filters:');
    print('City: $city, Governorate: $governorate');
    print('Price: $minPrice - $maxPrice');
    print('Rooms: $minRooms - $maxRooms');
    print('Size: $minSize - $maxSize');

  }

  void clearFilters() {
    city.value = '';
    governorate.value = '';
    minPrice.value = 'No min';
    maxPrice.value = 'No max';
    minRooms.value = 'No min';
    maxRooms.value = 'No max';
    minSize.value = 'No min';
    maxSize.value = 'No max';
  }
}