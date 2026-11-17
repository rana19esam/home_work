import '../../domain/repositories/pin_repository.dart';
import '../datasources/pin_local_datasource.dart';

class PinRepositoryImpl implements PinRepository {
  final PinLocalDataSource dataSource;

  PinRepositoryImpl(this.dataSource);

  @override
  Future<void> savePin(String pin) => dataSource.savePin(pin);

  @override
  String? getPin() => dataSource.getPin();
}
