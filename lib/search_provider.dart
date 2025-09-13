import 'package:flutter_riverpod/flutter_riverpod.dart';

final searchProvider = StateNotifierProvider<SearchNotifier, SearchState>((ref) {
  return SearchNotifier();
});
class SearchNotifier extends StateNotifier<SearchState> {
  SearchNotifier() : super(SearchState(Search: '', onChange: false));
  void Search(String query) {
    state = state.copyWith(Search: query);

  }
  void onChange(bool value) {
    state = state.copyWith(onChange: value);
  }
}
class SearchState{
  final String Search;
  final bool onChange;
  SearchState({required this.Search,required this.onChange});
  SearchState copyWith({String? Search,bool? onChange}){
    return SearchState(Search: Search ?? '',
      onChange: onChange?? false,
    );
  }
}