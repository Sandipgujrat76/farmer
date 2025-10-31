part of 'app_pages.dart';

abstract class Routes {
  Routes._();
  static const HOME = _Paths.HOME;
  static const SPLASH = _Paths.SPLASH;
  static const LANGUAGE = _Paths.LANGUAGE;
  static const LOGIN = _Paths.LOGIN;
  static const VERIFY_OTP = _Paths.VERIFY_OTP;
  static const RESET_PASSWORD = _Paths.RESET_PASSWORD;
  static const INPUT_PHONENO = _Paths.INPUT_PHONENO;
  static const SUCCESS_PAGE = _Paths.SUCCESS_PAGE;
  static const SCAN_QR = _Paths.SCAN_QR;
  static const VERIFY_AADHAR = _Paths.VERIFY_AADHAR;
  static const AADHAR_OTP = _Paths.AADHAR_OTP;
  static const VERIFY_PAN = _Paths.VERIFY_PAN;
  static const ADD_BANK = _Paths.ADD_BANK;
  static const ADD_EMAIL = _Paths.ADD_EMAIL;
  static const ADD_EMAIL_OTP = _Paths.ADD_EMAIL_OTP;
  static const COMPLETE_ONBOARDING = _Paths.COMPLETE_ONBOARDING;
  static const DASHBOARD = _Paths.DASHBOARD;
  static const STAT = _Paths.STAT;
  static const NOTIFICATION = _Paths.NOTIFICATION;
  static const SETTINGS = _Paths.SETTINGS;
  static const ACCOUNT = _Paths.ACCOUNT;
  static const MY_PROFILE = _Paths.MY_PROFILE;
  static const FAQ = _Paths.FAQ;
  static const CONTACT_US = _Paths.CONTACT_US;
  static const VIEW_INVOICE = _Paths.VIEW_INVOICE;
  static const CREATE_PRODUCE = _Paths.CREATE_PRODUCE;
}

abstract class _Paths {
  _Paths._();
  static const HOME = '/home';
  static const SPLASH = '/splash';
  static const LANGUAGE = '/language';
  static const LOGIN = '/auth_services';
  static const VERIFY_OTP = '/verify-otp';
  static const RESET_PASSWORD = '/reset-password';
  static const INPUT_PHONENO = '/input-phoneno';
  static const SUCCESS_PAGE = '/success-page';
  static const SCAN_QR = '/scan-qr';
  static const VERIFY_AADHAR = '/verify-aadhar';
  static const AADHAR_OTP = '/aadhar-otp';
  static const VERIFY_PAN = '/verify-pan';
  static const ADD_BANK = '/add-bank';
  static const ADD_EMAIL = '/add-email';
  static const ADD_EMAIL_OTP = '/add-email-otp';
  static const COMPLETE_ONBOARDING = '/complete-onboarding';
  static const FORGET_PASSWORD = '/forgot-password';
  static const DASHBOARD = '/dashboard';
  static const STAT = '/stat';
  static const NOTIFICATION = '/notification';
  static const SETTINGS = '/settings';
  static const ACCOUNT = '/account';
  static const MY_PROFILE = '/my-profile';
  static const FAQ = '/faq';
  static const CONTACT_US = '/contact-us';
  static const VIEW_INVOICE = '/view-invoice';
  static const CREATE_PRODUCE = '/create-produce';
}
