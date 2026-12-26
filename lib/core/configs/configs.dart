abstract final class AppConfig() {
  static const _hosts = <String>{
    'https://odo24.ru', // основной
    'https://1427507-cd27842.tw1.ru', // резервный
  };

  static const Set<String> baseHosts = _hosts;
  static String get baseHost => _hosts.first;
  static const email = 'odo24@yandex.ru';
  static const gitlabURL = 'https://github.com/mil-ast/odo24_mobile';
  static const siteURL = 'https://odo24.ru';

  static String publicCarURL(String token) => '$siteURL/car/$token';
  static const donateURL = 'https://pay.cloudtips.ru/p/b3b8a6c6';
  static const sendEmailDuration = Duration(seconds: 30);
}
