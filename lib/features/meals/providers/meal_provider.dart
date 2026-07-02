import 'package:flutter/material.dart';

import '../models/meal_model.dart';
import '../models/category_model.dart';
import '../services/meal_api_service.dart';



class MealProvider extends ChangeNotifier {


  final MealApiService _service;


  MealProvider(this._service);




  List<MealModel> _meals = [];


  List<MealModel> get meals => _meals;





  List<CategoryModel> _categories = [];


  List<CategoryModel> get categories => _categories;





  String? _selectedCategory;


  String? get selectedCategory =>
      _selectedCategory;





  bool _isLoading = false;


  bool get isLoading =>
      _isLoading;





  String? _error;


  String? get error =>
      _error;






  Future<void> fetchMeals() async {


    try {


      _isLoading = true;

      _error = null;


      notifyListeners();




      _meals =
          await _service.getMeals();




    } catch (e) {


      _error = e.toString();



    } finally {


      _isLoading = false;


      notifyListeners();

    }

  }








  Future<void> fetchCategories() async {


    try {


      _categories =
          await _service.getCategories();



      notifyListeners();



    } catch (e) {


      _error = e.toString();


      notifyListeners();

    }

  }









  Future<void> filterByCategory(
    String category,
  ) async {


    try {


      _isLoading = true;

      _error = null;


      _selectedCategory = category;



      notifyListeners();




      _meals =
          await _service.getMealsByCategory(
            category,
          );




    } catch (e) {


      _error = e.toString();



    } finally {


      _isLoading = false;


      notifyListeners();

    }

  }









  Future<void> searchMeals(
    String query,
  ) async {



    if (query.trim().isEmpty) {


      await fetchMeals();


      return;

    }





    try {


      _isLoading = true;

      _error = null;



      notifyListeners();




      _meals =
          await _service.searchMeals(
            query,
          );




    } catch (e) {


      _error = e.toString();



    } finally {


      _isLoading = false;


      notifyListeners();

    }

  }









  Future<MealModel?> getMealDetails(
    String id,
  ) async {


    try {


      return await _service.getMealDetails(
        id,
      );



    } catch (e) {


      _error = e.toString();


      notifyListeners();


      return null;

    }

  }









  Future<void> clearFilter() async {


    _selectedCategory = null;


    await fetchMeals();

  }


}