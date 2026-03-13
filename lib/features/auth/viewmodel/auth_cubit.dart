import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_application_1/core/localstorage/localstorage.dart';
import 'package:flutter_application_1/features/auth/viewmodel/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthCubit extends Cubit<AuthState> {
  bool isSelected=false;
  AuthCubit() : super(authInitial());

  Future<void> login(String email, String password) async {
    emit(AuthLoading());

    try {
      final credential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);

      if (credential.user != null) {
        await LocalStorage.saveData("email", credential.user!.email);
        await LocalStorage.saveData("id", credential.user!.uid);
      }

      emit(AuthSucess());

    } on FirebaseAuthException catch (e) {
      emit(AuthError(message: e.message ?? "Authentication Error"));

    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }
Future<void> signup(String email, String password) async {
  emit(AuthLoading());
  try {
    final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: email, 
      password: password);

    if (credential.user != null) {
      await LocalStorage.saveData("email", credential.user!.email);
      await LocalStorage.saveData("id", credential.user!.uid);
    }
    emit(AuthSucess()); 
  } on FirebaseAuthException catch (e) {

    emit(AuthError(message: "${e}"
      
    ));
  } catch (e) {
    emit(AuthError(message: e.toString()));
  }
}

void isSel(){
  isSelected=!isSelected;
  emit(IsPaswword());
  
}

void logOut()async{
    await FirebaseAuth.instance.signOut();
    await LocalStorage.clearData();
    emit(LogOut());

}
}