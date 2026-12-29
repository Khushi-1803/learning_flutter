import 'package:flutter/material.dart';
//import 'package:meals/data/dummy_data.dart';
//import 'package:meals/models/meal.dart';
import 'package:meals/screens/categories.dart';
import 'package:meals/screens/filters.dart';
import 'package:meals/screens/meals.dart';
import 'package:meals/widgets/main_drawer.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals/provider/favourite_provider.dart';
import 'package:meals/provider/filter_provider.dart';

const kInitialFilters = {
  Filter.glutenFree: false,
  Filter.lactoseFree: false,
  Filter.vegetarian: false,
  Filter.vegan: false,
};

class TabsScreen extends ConsumerStatefulWidget {
  const TabsScreen({super.key});

  

  @override
  ConsumerState<TabsScreen> createState() => _TabsscreenState();
}

class _TabsscreenState extends ConsumerState<TabsScreen> {

int _selectPageIndex = 0;
//final List<Meal> _favouriteMeals = [];



// void _toggleMealFavouriteStatus(Meal meal) {
//   final isExisting = _favouriteMeals.contains(meal);

//   if(isExisting){
//     setState(() {
//       _favouriteMeals.remove(meal);
//       _showInfoMessage('Favourite meal is removed');
//     });
//   }else{
//     setState(() {
//       _favouriteMeals.add(meal);
//        _showInfoMessage('Favourite meal is added');
//     });
//   }

// }

void _selectPage(int index){
  setState(() {
    _selectPageIndex = index;
  });
}

void _setScreen(String identifier)async{
     Navigator.of(context).pop();
    if(identifier == 'filters'){
      await Navigator.of(context).push<Map<Filter,bool>>(MaterialPageRoute(builder: (ctx) => const FiltersScreen(),),);
     
    }
    
  }

  @override
  Widget build(BuildContext context) {
    final availableMeals = ref.watch(filterMealsProvider);
    Widget activePage =  CategoriesScreen(availableMeals: availableMeals,);
    
    var activePageTitle = "Categories";

    if(_selectPageIndex == 1){
      final favouriteMeals = ref.watch(favouriteMealsProvider);
      activePage =  MealsScreen(
      meals: favouriteMeals,
);
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(activePageTitle),
      ),

      drawer:  MainDrawer(onSelectScreen: _setScreen),

      body: activePage, 
      bottomNavigationBar:  BottomNavigationBar(
        onTap: _selectPage,
        currentIndex: _selectPageIndex ,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.set_meal), label: "Categories"),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: "Favourites"),
        ]
      ),
    );
  }
}