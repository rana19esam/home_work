import '../models/user_model.dart';

abstract class AuthRepository {
  Future<UserModel> login(LoginRequest request);
  Future<bool> register(RegisterRequest request);
  Future<bool> sendPasswordResetCode(String identifier);
  Future<bool> resetPassword({
    required String otp,
    required String newPassword,
  });
}

class AuthRepositoryImpl implements AuthRepository {
  @override
  Future<UserModel> login(LoginRequest request) async {
    await Future.delayed(const Duration(seconds: 2));
    if (request.password == "Wrong123") {
      throw Exception("بيانات الدخول غير صحيحة، يرجى التأكد.");
    }
    return UserModel(
      id: "USR-9982",
      fullName: "طالب نموذجي (Riverpod)",
      academicId: "441001234",
      email: request.identifier.contains('@') ? request.identifier : "student@university.edu.sa",
    );
  }

  @override
  Future<bool> register(RegisterRequest request) async {
    await Future.delayed(const Duration(seconds: 2));
    return true;
  }

  @override
  Future<bool> sendPasswordResetCode(String identifier) async {
    await Future.delayed(const Duration(seconds: 2));
    return true;
  }

  @override
  Future<bool> resetPassword({required String otp, required String newPassword}) async {
    await Future.delayed(const Duration(seconds: 2));
    return true;
  }
}