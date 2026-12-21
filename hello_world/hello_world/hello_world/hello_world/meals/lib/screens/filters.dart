
import 'package:flutter/material.dart';
import 'package:meals/provider/filter_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:meals/screens/tabs.dart';
// import 'package:meals/widgets/main_drawer.dart';



class FiltersScreen extends ConsumerWidget {
  const FiltersScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeFilters = ref.watch(filterProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Filters'),
      ),
      // drawer: MainDrawer(onSelectScreen: (identifier){
      //     Navigator.of(context).pop();
      //     if(identifier == 'meals'){
      //       Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (ctx) => const TabsScreen(),),);
      //     }
        
      // },),
      
        body:Column(
          children: [
            SwitchListTile(
              value: activeFilters[Filter.glutenFree]!,
              onChanged: (newValue) {
                ref.read(filterProvider.notifier).setFilters(Filter.glutenFree, newValue
                );
              },
              title:  Text(
                'Gluten-free',
                style: Theme.of(context).textTheme.titleLarge!.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
                ),
              subtitle:  Text(
                'Only include gluten-free meals.',
                style: Theme.of(context).textTheme.labelMedium!.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),),
                activeColor: Theme.of(context).colorScheme.tertiary,
                contentPadding:  const EdgeInsets.only(left: 34, right: 22),
            ),
             SwitchListTile(
               value: activeFilters[Filter.lactoseFree]!,
              onChanged: (newValue) {
                ref.read(filterProvider.notifier).setFilters(Filter.lactoseFree, newValue
                );
              },
              title:  Text(
                'Lactose-free',
                style: Theme.of(context).textTheme.titleLarge!.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
                ),
              subtitle:  Text(
                'Only include lactose-free meals.',
                style: Theme.of(context).textTheme.labelMedium!.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),),
                activeColor: Theme.of(context).colorScheme.tertiary,
                contentPadding:  const EdgeInsets.only(left: 34, right: 22),
            ),
             SwitchListTile(
               value: activeFilters[Filter.vegetarian]!,
              onChanged: (newValue) {
                ref.read(filterProvider.notifier).setFilters(Filter.vegetarian, newValue
                );
              },
              title:  Text(
                'Vegetarian',
                style: Theme.of(context).textTheme.titleLarge!.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
                ),
              subtitle:  Text(
                'Only include vegetarian meals.',
                style: Theme.of(context).textTheme.labelMedium!.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),),
                activeColor: Theme.of(context).colorScheme.tertiary,
                contentPadding:  const EdgeInsets.only(left: 34, right: 22),
            ),
             SwitchListTile(
               value: activeFilters[Filter.vegan]!,
              onChanged: (newValue) {
                ref.read(filterProvider.notifier).setFilters(Filter.vegan, newValue
                );
              },
              title:  Text(
                'Vegan',
                style: Theme.of(context).textTheme.titleLarge!.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
                ),
              subtitle:  Text(
                'Only include vegan meals.',
                style: Theme.of(context).textTheme.labelMedium!.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),),
                activeColor: Theme.of(context).colorScheme.tertiary,
                contentPadding:  const EdgeInsets.only(left: 34, right: 22),
            ),
          ],
        ),
    );
  }
}
