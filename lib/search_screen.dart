
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpodlearning/search_provider.dart';

class SearchScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Center(

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: 'Search',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
              onChanged: (value) {
                ref.read(searchProvider.notifier).Search(value);
              },
            ),
             Consumer(builder: (context, ref, child) {
              final search =ref.watch(searchProvider);
              return Text(search.Search);
            }),
            Consumer(builder: (context, ref, child) {
              final isChange =ref.watch((searchProvider).select((state)=>state.onChange));
             return Switch(value:isChange, onChanged:(value){
               ref.read(searchProvider.notifier).onChange(value);
             } );
            }),

          ],
        ),
      ),
    );
  }
}