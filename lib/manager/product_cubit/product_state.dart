import 'package:flutter/cupertino.dart';
import '../../product_app/model/products_model.dart';

@immutable
sealed class ProductState {}

final class ProductInitial extends ProductState {}

final class ProductLoading extends ProductState {}

final class ProductSuccess extends ProductState {
  final List<ProductsModel> products;

  ProductSuccess(this.products);
}

final class ProductError extends ProductState {
  final String error;

  ProductError(this.error);
}
