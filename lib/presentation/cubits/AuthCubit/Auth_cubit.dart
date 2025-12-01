import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:meta/meta.dart';
import 'package:talabat/core/errors/ErrorinAuth.dart';
import 'package:talabat/data/repositories/Auth_repository_im.dart';

import '../../../data/datasources/remote/FirebaseAuthdatasource.dart';
import '../../../data/models/UserModel.dart';
import '../../../domain/repositories/AuthRepository.dart';
import '../../../domain/repositories/AuthRepository.dart';

part 'Auth_state.dart';

class LoginCubit extends Cubit<AuthStateState> {
  AuthRepsitory repo;

  LoginCubit(this.repo) : super(AuthInitial());

  Future<UserModel?> SignIn(String email, String password) async {
    emit(AuthLoading());
    try {
      var user = await repo.SignIn(email, password);
      emit(AuthAuthenticated(user));
      return user;
    } on FirebaseAuthException catch(e) {
      // أي خطأ من Firebase يتحول لـ AuthError
      emit(FalierAuth(handleAuthFirebase(e)));
      return null;
    } catch(e) {
      // أي Exception تاني غير Firebase
      emit(FalierAuth(AuthError("Service Error")));
      return null;
    }
  }


  Future<UserModel?> SignUp(String email, String Password) async {
    emit(AuthLoading());
    try {
      var user = await repo.SignUp(email, Password);
      emit(AuthAuthenticated(user));
      return user;
    } on FirebaseAuthException catch(e){
        emit(FalierAuth(handleAuthFirebase(e)));
        return null;
    }
    catch (e) {
      // أي Exception تاني غير Firebase
      emit(FalierAuth(AuthError("An unexpected error occurred")));
      return null;
    }
  }

  Future<void> SignOut() async{
    emit(AuthLoading());
    await repo.SignOut();
    emit(AuthUnAuthenticated());
  }
}
