import '../../entities/main_entity/query_request_model.dart';
import '../../services/account_services/query_service.dart';

class SendContactMailUseCase {
  final ContactMailService service;

  SendContactMailUseCase(this.service);

  Future<bool> execute(ContactMailRequest request) {
    return service.sendContactMail(request);
  }
}
