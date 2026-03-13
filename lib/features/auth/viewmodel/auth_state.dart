class AuthState {}
class authInitial extends AuthState{}
class AuthLoading extends AuthState{}
class AuthSucess extends AuthState{}
class AuthError extends AuthState{
  String message;
  AuthError({required this.message});

}
class IsPaswword extends AuthState{
}
class LogOut extends AuthState{}
