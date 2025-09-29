import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:vdemo/data/api/constant_api.dart';
import 'package:vdemo/data/models/user_model.dart';
import 'package:vdemo/data/repositories/api_service.dart';

import 'user_event.dart';
import 'user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final Box _userBox = Hive.box('userBox'); // Hive box for caching

  UserBloc() : super(UserInitial()) {
    on<FetchUsers>((event, emit) async {
      emit(UserLoading());
      try {
        List<UserModel> users = [];
        if (_userBox.containsKey('users')) {
          final cachedData = _userBox.get('users') as List;
          users = cachedData
              .map((e) => UserModel.fromJson(Map<String, dynamic>.from(e)))
              .toList();
          emit(UserLoaded(users));
        }

        final response = await ApiService().getRequest(ConstantAPI.UserList);
        final data = response as List;
        users = data.map((e) => UserModel.fromJson(e)).toList();
        _userBox.put('users', users.map((e) => e.toJson()).toList());
        emit(UserLoaded(users));
      } catch (e) {
        if (_userBox.containsKey('users')) {
          final cachedData = _userBox.get('users') as List;
          final users = cachedData
              .map((e) => UserModel.fromJson(Map<String, dynamic>.from(e)))
              .toList();
          emit(UserLoaded(users));
        } else {
          emit(UserError(e.toString()));
        }
      }
    });
  }
}
