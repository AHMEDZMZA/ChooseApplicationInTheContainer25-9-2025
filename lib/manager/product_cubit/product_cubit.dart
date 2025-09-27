import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled1/manager/product_cubit/product_state.dart';

import '../../../service/api_service.dart';
import '../../product_app/model/products_model.dart';

class ProductCubit extends Cubit<ProductState> {
  ProductCubit() : super(ProductInitial());

  getProduct() async {
    emit(ProductLoading());
    try {
      List<ProductsModel> products = await ApiService().getProduct();
      emit(ProductSuccess(products));
    } catch (e) {
      emit(ProductError(e.toString()));
    }
  }
}
