import 'package:equatable/equatable.dart';

abstract class ProductEvent extends Equatable {
  const ProductEvent();

  @override
  List<Object?> get props => [];
}

class LoadProducts extends ProductEvent {
  final int? limit;
  
  const LoadProducts({this.limit});

  @override
  List<Object?> get props => [limit];
}

class SearchProducts extends ProductEvent {
  final String query;
  
  const SearchProducts(this.query);

  @override
  List<Object?> get props => [query];
}

class RefreshProducts extends ProductEvent {
  const RefreshProducts();
}

class ClearProducts extends ProductEvent {
  const ClearProducts();
}