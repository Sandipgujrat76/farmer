import 'package:get/get.dart';

import '../modules/auth/aadhar_otp/bindings/aadhar_otp_binding.dart';
import '../modules/auth/aadhar_otp/views/aadhar_otp_view.dart';
import '../modules/auth/add_bank/bindings/add_bank_binding.dart';
import '../modules/auth/add_bank/views/add_bank_view.dart';
import '../modules/auth/add_email/bindings/add_email_binding.dart';
import '../modules/auth/add_email/views/add_email_view.dart';
import '../modules/auth/add_email_otp/bindings/add_email_otp_binding.dart';
import '../modules/auth/add_email_otp/views/add_email_otp_view.dart';
import '../modules/auth/complete_onboarding/bindings/complete_onboarding_binding.dart';
import '../modules/auth/complete_onboarding/views/complete_onboarding_view.dart';
import '../modules/auth/input_phoneno/bindings/input_phoneno_binding.dart';
import '../modules/auth/input_phoneno/views/input_phoneno_view.dart';
import '../modules/auth/language/bindings/language_binding.dart';
import '../modules/auth/language/views/language_view.dart';
import '../modules/auth/login/bindings/login_binding.dart';
import '../modules/auth/login/views/login_view.dart';
import '../modules/auth/reset_password/bindings/reset_password_binding.dart';
import '../modules/auth/reset_password/views/reset_password_view.dart';
import '../modules/auth/scan_qr/bindings/scan_qr_binding.dart';
import '../modules/auth/scan_qr/views/scan_qr_view.dart';
import '../modules/auth/splash/bindings/splash_binding.dart';
import '../modules/auth/splash/views/splash_view.dart';
import '../modules/auth/success_page/bindings/success_page_binding.dart';
import '../modules/auth/success_page/views/success_page_view.dart';
import '../modules/auth/verify_aadhar/bindings/verify_aadhar_binding.dart';
import '../modules/auth/verify_aadhar/views/verify_aadhar_view.dart';
import '../modules/auth/verify_otp/bindings/verify_otp_binding.dart';
import '../modules/auth/verify_otp/views/verify_otp_view.dart';
import '../modules/auth/verify_pan/bindings/verify_pan_binding.dart';
import '../modules/auth/verify_pan/views/verify_pan_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/main/account/bindings/account_binding.dart';
import '../modules/main/account/views/account_view.dart';
import '../modules/main/contact_us/bindings/contact_us_binding.dart';
import '../modules/main/contact_us/views/contact_us_view.dart';
import '../modules/main/create_produce/bindings/create_produce_binding.dart';
import '../modules/main/create_produce/views/create_produce_view.dart';
import '../modules/main/dashboard/bindings/dashboard_binding.dart';
import '../modules/main/dashboard/views/dashboard_view.dart';
import '../modules/main/faq/bindings/faq_binding.dart';
import '../modules/main/faq/views/faq_view.dart';
import '../modules/main/my_profile/bindings/my_profile_binding.dart';
import '../modules/main/my_profile/views/my_profile_view.dart';
import '../modules/main/notification/bindings/notification_binding.dart';
import '../modules/main/notification/views/notification_view.dart';
import '../modules/main/settings/bindings/settings_binding.dart';
import '../modules/main/settings/views/settings_view.dart';
import '../modules/main/stat/bindings/stat_binding.dart';
import '../modules/main/stat/views/stat_view.dart';
import '../modules/main/view_invoice/bindings/view_invoice_binding.dart';
import '../modules/main/view_invoice/views/view_invoice_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.SPLASH,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: _Paths.LANGUAGE,
      page: () => const LanguageView(),
      binding: LanguageBinding(),
    ),
    GetPage(
      name: _Paths.LOGIN,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: _Paths.VERIFY_OTP,
      page: () => const VerifyOtpView(),
      binding: VerifyOtpBinding(),
    ),
    GetPage(
      name: _Paths.RESET_PASSWORD,
      page: () => const ResetPasswordView(),
      binding: ResetPasswordBinding(),
    ),
    GetPage(
      name: _Paths.INPUT_PHONENO,
      page: () => const InputPhonenoView(),
      binding: InputPhonenoBinding(),
    ),
    GetPage(
      name: _Paths.SUCCESS_PAGE,
      page: () => const SuccessPageView(),
      binding: SuccessPageBinding(),
    ),
    GetPage(
      name: _Paths.SCAN_QR,
      page: () => const ScanQrView(),
      binding: ScanQrBinding(),
    ),
    GetPage(
      name: _Paths.VERIFY_AADHAR,
      page: () => const VerifyAadharView(),
      binding: VerifyAadharBinding(),
    ),
    GetPage(
      name: _Paths.AADHAR_OTP,
      page: () => const AadharOtpView(),
      binding: AadharOtpBinding(),
    ),
    GetPage(
      name: _Paths.VERIFY_PAN,
      page: () => const VerifyPanView(),
      binding: VerifyPanBinding(),
    ),
    GetPage(
      name: _Paths.ADD_BANK,
      page: () => const AddBankView(),
      binding: AddBankBinding(),
    ),
    GetPage(
      name: _Paths.ADD_EMAIL,
      page: () => const AddEmailView(),
      binding: AddEmailBinding(),
    ),
    GetPage(
      name: _Paths.ADD_EMAIL_OTP,
      page: () => const AddEmailOtpView(),
      binding: AddEmailOtpBinding(),
    ),
    GetPage(
      name: _Paths.COMPLETE_ONBOARDING,
      page: () => const CompleteOnboardingView(),
      binding: CompleteOnboardingBinding(),
    ),
    GetPage(
      name: _Paths.DASHBOARD,
      page: () => const DashboardView(),
      binding: DashboardBinding(),
    ),
    GetPage(
      name: _Paths.STAT,
      page: () => const StatView(),
      binding: StatBinding(),
    ),
    GetPage(
      name: _Paths.NOTIFICATION,
      page: () => const NotificationView(),
      binding: NotificationBinding(),
    ),
    GetPage(
      name: _Paths.SETTINGS,
      page: () => const SettingsView(),
      binding: SettingsBinding(),
    ),
    GetPage(
      name: _Paths.ACCOUNT,
      page: () => const AccountView(),
      binding: AccountBinding(),
    ),
    GetPage(
      name: _Paths.MY_PROFILE,
      page: () => const MyProfileView(),
      binding: MyProfileBinding(),
    ),
    GetPage(
      name: _Paths.FAQ,
      page: () => const FaqView(),
      binding: FaqBinding(),
    ),
    GetPage(
      name: _Paths.CONTACT_US,
      page: () => const ContactUsView(),
      binding: ContactUsBinding(),
    ),
    GetPage(
      name: _Paths.VIEW_INVOICE,
      page: () => const ViewInvoiceView(),
      binding: ViewInvoiceBinding(),
    ),
    GetPage(
      name: _Paths.CREATE_PRODUCE,
      page: () => const CreateProduceView(),
      binding: CreateProduceBinding(),
    ),
  ];
}
