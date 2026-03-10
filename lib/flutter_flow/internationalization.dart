import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _kLocaleStorageKey = '__locale_key__';

class FFLocalizations {
  FFLocalizations(this.locale);

  final Locale locale;

  static FFLocalizations of(BuildContext context) =>
      Localizations.of<FFLocalizations>(context, FFLocalizations)!;

  static List<String> languages() => ['zh_Hant', 'zh_Hans', 'en'];

  static late SharedPreferences _prefs;
  static Future initialize() async =>
      _prefs = await SharedPreferences.getInstance();
  static Future storeLocale(String locale) =>
      _prefs.setString(_kLocaleStorageKey, locale);
  static Locale? getStoredLocale() {
    final locale = _prefs.getString(_kLocaleStorageKey);
    return locale != null && locale.isNotEmpty ? createLocale(locale) : null;
  }

  String get languageCode => locale.toString();
  String? get languageShortCode =>
      _languagesWithShortCode.contains(locale.toString())
          ? '${locale.toString()}_short'
          : null;
  int get languageIndex => languages().contains(languageCode)
      ? languages().indexOf(languageCode)
      : 0;

  String getText(String key) =>
      (kTranslationsMap[key] ?? {})[locale.toString()] ?? '';

  String getVariableText({
    String? zh_HantText = '',
    String? zh_HansText = '',
    String? enText = '',
  }) =>
      [zh_HantText, zh_HansText, enText][languageIndex] ?? '';

  static const Set<String> _languagesWithShortCode = {
    'ar',
    'az',
    'ca',
    'cs',
    'da',
    'de',
    'dv',
    'en',
    'es',
    'et',
    'fi',
    'fr',
    'gr',
    'he',
    'hi',
    'hu',
    'it',
    'km',
    'ku',
    'mn',
    'ms',
    'no',
    'pt',
    'ro',
    'ru',
    'rw',
    'sv',
    'th',
    'uk',
    'vi',
  };
}

/// Used if the locale is not supported by GlobalMaterialLocalizations.
class FallbackMaterialLocalizationDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const FallbackMaterialLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<MaterialLocalizations> load(Locale locale) async =>
      SynchronousFuture<MaterialLocalizations>(
        const DefaultMaterialLocalizations(),
      );

  @override
  bool shouldReload(FallbackMaterialLocalizationDelegate old) => false;
}

/// Used if the locale is not supported by GlobalCupertinoLocalizations.
class FallbackCupertinoLocalizationDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const FallbackCupertinoLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      SynchronousFuture<CupertinoLocalizations>(
        const DefaultCupertinoLocalizations(),
      );

  @override
  bool shouldReload(FallbackCupertinoLocalizationDelegate old) => false;
}

class FFLocalizationsDelegate extends LocalizationsDelegate<FFLocalizations> {
  const FFLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<FFLocalizations> load(Locale locale) =>
      SynchronousFuture<FFLocalizations>(FFLocalizations(locale));

  @override
  bool shouldReload(FFLocalizationsDelegate old) => false;
}

Locale createLocale(String language) => language.contains('_')
    ? Locale.fromSubtags(
        languageCode: language.split('_').first,
        scriptCode: language.split('_').last,
      )
    : Locale(language);

bool _isSupportedLocale(Locale locale) {
  final language = locale.toString();
  return FFLocalizations.languages().contains(
    language.endsWith('_')
        ? language.substring(0, language.length - 1)
        : language,
  );
}

final kTranslationsMap = <Map<String, Map<String, String>>>[
  // a1
  {
    'zqww1nwk': {
      'zh_Hant': '进去看看',
      'en': '',
      'zh_Hans': '',
    },
    'msx2673z': {
      'zh_Hant': '她知全女陪伴社区',
      'en': '',
      'zh_Hans': '',
    },
    'b56g14k2': {
      'zh_Hant': '一个只属于她们的地方',
      'en': '',
      'zh_Hans': '',
    },
    'npzdq6jp': {
      'zh_Hant': 'Home',
      'en': '',
      'zh_Hans': '',
    },
  },
  // a2
  {
    'm3eu3wq2': {
      'zh_Hant': '欢迎你来到她知',
      'en': '',
      'zh_Hans': '',
    },
    'a4914apo': {
      'zh_Hant': '登录后加入她们',
      'en': '',
      'zh_Hans': '',
    },
    'iz3xdymi': {
      'zh_Hant': '请输入邮箱',
      'en': '',
      'zh_Hans': '',
    },
    'aouhigk0': {
      'zh_Hant': '设置密码',
      'en': '',
      'zh_Hans': '',
    },
    'jht0qk9p': {
      'zh_Hant': '请选择身份',
      'en': '',
      'zh_Hans': '',
    },
    'qyy6lvq4': {
      'zh_Hant': 'Search...',
      'en': '',
      'zh_Hans': '',
    },
    'uouugrm2': {
      'zh_Hant': '女宝',
      'en': '',
      'zh_Hans': '',
    },
    'r9eztwtc': {
      'zh_Hant': '其它',
      'en': '',
      'zh_Hans': '',
    },
    '9vqtp3od': {
      'zh_Hant': '进入',
      'en': '',
      'zh_Hans': '',
    },
    '73a5z62m': {
      'zh_Hant': '请输入手机号 is required',
      'en': '',
      'zh_Hans': '',
    },
    's75sni48': {
      'zh_Hant': 'Please choose an option from the dropdown',
      'en': '',
      'zh_Hans': '',
    },
    'qeu7msbg': {
      'zh_Hant': '设置密码 is required',
      'en': '',
      'zh_Hans': '',
    },
    'ni1xfowj': {
      'zh_Hant': 'Please choose an option from the dropdown',
      'en': '',
      'zh_Hans': '',
    },
    '04absdui': {
      'zh_Hant': '输入验证码 is required',
      'en': '',
      'zh_Hans': '',
    },
    'x57etvkl': {
      'zh_Hant': 'Please choose an option from the dropdown',
      'en': '',
      'zh_Hans': '',
    },
    '8d26q0d1': {
      'zh_Hant': '我已阅读并同意《用户协议》 《隐私政策》《未成年人个人信息保护规则》',
      'en': '',
      'zh_Hans': '',
    },
    '41wfg5at': {
      'zh_Hant': 'Home',
      'en': '',
      'zh_Hans': '',
    },
  },
  // a3sy
  {
    '5fwirlh4': {
      'zh_Hant': '关注',
      'en': '',
      'zh_Hans': '',
    },
    'oo653f4i': {
      'zh_Hant': '昵称',
      'en': '',
      'zh_Hans': '',
    },
    't2aye4a9': {
      'zh_Hant': '标题',
      'en': '',
      'zh_Hans': '',
    },
    '4mb2r7qc': {
      'zh_Hant': '昵称',
      'en': '',
      'zh_Hans': '',
    },
    '7wqg43h8': {
      'zh_Hant': '标题',
      'en': '',
      'zh_Hans': '',
    },
    '64trsc1s': {
      'zh_Hant': '推荐',
      'en': '',
      'zh_Hans': '',
    },
    'oonvyv65': {
      'zh_Hant': '我在',
      'en': '',
      'zh_Hans': '',
    },
    'zbmyuab4': {
      'zh_Hant': '你都可以同我讲',
      'en': '',
      'zh_Hans': '',
    },
    'glleim7e': {
      'zh_Hant': '——————————',
      'en': '',
      'zh_Hans': '',
    },
    'f2xnnvac': {
      'zh_Hant': '标题',
      'en': '',
      'zh_Hans': '',
    },
    'onq3aus4': {
      'zh_Hant': '标题',
      'en': '',
      'zh_Hans': '',
    },
    'dcwdq59n': {
      'zh_Hant': '标题',
      'en': '',
      'zh_Hans': '',
    },
    '6jhlfnmv': {
      'zh_Hant': '安利',
      'en': '',
      'zh_Hans': '',
    },
    'z7sc0reo': {
      'zh_Hant': '好货不怕试',
      'en': '',
      'zh_Hans': '',
    },
    'fdapsgqt': {
      'zh_Hant': '数十件商品免费试用，不喜欢直接扔',
      'en': '',
      'zh_Hans': '',
    },
    'hql55k5i': {
      'zh_Hant': '好物安利频道',
      'en': '',
      'zh_Hans': '',
    },
    'm3tnyy34': {
      'zh_Hant': '标题',
      'en': '',
      'zh_Hans': '',
    },
    '1d3gufzq': {
      'zh_Hant': '搜索',
      'en': '',
      'zh_Hans': '',
    },
    'ibzj0mep': {
      'zh_Hant': 'Home',
      'en': '',
      'zh_Hans': '',
    },
  },
  // e1wd
  {
    'ckq1xzio': {
      'zh_Hant': '编辑资料',
      'en': '',
      'zh_Hans': '',
    },
    'xk3ze1ea': {
      'zh_Hant': '关注',
      'en': '',
      'zh_Hans': '',
    },
    '6gnd0ltn': {
      'zh_Hant': '圈子',
      'en': '',
      'zh_Hans': '',
    },
    'bi26dgii': {
      'zh_Hant': '获赞',
      'en': '',
      'zh_Hans': '',
    },
    's0b0fofk': {
      'zh_Hant': '粉丝',
      'en': '',
      'zh_Hans': '',
    },
    'jgjogd4d': {
      'zh_Hant': '10',
      'en': '',
      'zh_Hans': '',
    },
    's3ay4xgz': {
      'zh_Hant': '10',
      'en': '',
      'zh_Hans': '',
    },
    '28mkmgez': {
      'zh_Hant': '10',
      'en': '',
      'zh_Hans': '',
    },
    'bhdnw9zn': {
      'zh_Hant': '10',
      'en': '',
      'zh_Hans': '',
    },
    'z4jqilxx': {
      'zh_Hant': '嗨~今天过得怎么样？',
      'en': '',
      'zh_Hans': '',
    },
    'byq1gwjc': {
      'zh_Hant': '帖子',
      'en': '',
      'zh_Hans': '',
    },
    'rk3ta3qf': {
      'zh_Hant': '公开',
      'en': '',
      'zh_Hans': '',
    },
    '7x0u1yh2': {
      'zh_Hant': '私密',
      'en': '',
      'zh_Hans': '',
    },
    '67ee6u02': {
      'zh_Hant': '草稿箱',
      'en': '',
      'zh_Hans': '',
    },
    'ipijyr8z': {
      'zh_Hant': '昵称',
      'en': '',
      'zh_Hans': '',
    },
    'exr9a99s': {
      'zh_Hant': '标题',
      'en': '',
      'zh_Hans': '',
    },
    '1oscts8g': {
      'zh_Hant': '圈子',
      'en': '',
      'zh_Hans': '',
    },
    'zzyfubcw': {
      'zh_Hant': '圈子名称*****',
      'en': '',
      'zh_Hans': '',
    },
    'nlc4u3du': {
      'zh_Hant': '进去看看',
      'en': '',
      'zh_Hans': '',
    },
    'pot99g76': {
      'zh_Hant': '收藏',
      'en': '',
      'zh_Hans': '',
    },
    'ek58ua8j': {
      'zh_Hant': '昵称',
      'en': '',
      'zh_Hans': '',
    },
    'lyrnkd9l': {
      'zh_Hant': '标题',
      'en': '',
      'zh_Hans': '',
    },
    'ghc4obip': {
      'zh_Hant': '喜欢',
      'en': '',
      'zh_Hans': '',
    },
    'eexbf7d1': {
      'zh_Hant': '昵称',
      'en': '',
      'zh_Hans': '',
    },
    '50347x7t': {
      'zh_Hant': '标题',
      'en': '',
      'zh_Hans': '',
    },
    'swf0efou': {
      'zh_Hant': '搜索',
      'en': '',
      'zh_Hans': '',
    },
    'iokjr016': {
      'zh_Hant': 'Home',
      'en': '',
      'zh_Hans': '',
    },
  },
  // e2bjzl
  {
    '4rtnyja3': {
      'zh_Hant': '编辑资料',
      'en': '',
      'zh_Hans': '',
    },
    '3qc60ue5': {
      'zh_Hant': '保存',
      'en': '',
      'zh_Hans': '',
    },
    'nhii8dey': {
      'zh_Hant': '更换头像',
      'en': '',
      'zh_Hans': '',
    },
    'p6c76t3r': {
      'zh_Hant': '昵称：',
      'en': '',
      'zh_Hans': '',
    },
    'no6eybeu': {
      'zh_Hant': '她知号：',
      'en': '',
      'zh_Hans': '',
    },
    'c4kzmzmc': {
      'zh_Hant': '随机',
      'en': '',
      'zh_Hans': '',
    },
    'q1n4ssoe': {
      'zh_Hant': '简介：',
      'en': '',
      'zh_Hans': '',
    },
    'ujazaqqf': {
      'zh_Hant': '更改密码：',
      'en': '',
      'zh_Hans': '',
    },
    'wmogl1ji': {
      'zh_Hant': '输入新密码',
      'en': '',
      'zh_Hans': '',
    },
    'kvyii2od': {
      'zh_Hant': '性别',
      'en': '',
      'zh_Hans': '',
    },
    '43uk3ee9': {
      'zh_Hant': '生日',
      'en': '',
      'zh_Hans': '',
    },
    'zls6m961': {
      'zh_Hant': '认证',
      'en': '',
      'zh_Hans': '',
    },
    'ldb8w47g': {
      'zh_Hant': '退出登录',
      'en': '',
      'zh_Hans': '',
    },
    'w930yuwj': {
      'zh_Hant': '注销账号',
      'en': '',
      'zh_Hans': '',
    },
    '0rt5b2o5': {
      'zh_Hant': 'Home',
      'en': '',
      'zh_Hans': '',
    },
  },
  // a21jjjr
  {
    'rwfjmz5l': {
      'zh_Hant': '欢迎来到她知！',
      'en': '',
      'zh_Hans': '',
    },
    'h1jqdzpv': {
      'zh_Hant': '温馨提示：她知旨为女性创造社区环境，男性及其他不支持进入哦！\n女宝请勾选第一个选项{女宝}，第二个选项暂未允许进入哦！',
      'en': '',
      'zh_Hans': '',
    },
    '6i0aq3v1': {
      'zh_Hant': '发生错误！',
      'en': '',
      'zh_Hans': '',
    },
    'h1k13i30': {
      'zh_Hant': 'Home',
      'en': '',
      'zh_Hans': '',
    },
  },
  // test
  {
    'zla1gz24': {
      'zh_Hant': 'Button',
      'en': '',
      'zh_Hans': '',
    },
    '2khenat6': {
      'zh_Hant': 'Page Title',
      'en': '',
      'zh_Hans': '',
    },
    'xk0z2cuj': {
      'zh_Hant': 'Home',
      'en': '',
      'zh_Hans': '',
    },
  },
  // A21
  {
    '4pj87l92': {
      'zh_Hant': '欢迎你来到她知',
      'en': '',
      'zh_Hans': '',
    },
    'xy6b8zds': {
      'zh_Hant': '登录后加入她们',
      'en': '',
      'zh_Hans': '',
    },
    '5irsycz8': {
      'zh_Hant': '设置密码',
      'en': '',
      'zh_Hans': '',
    },
    '9viz1yhd': {
      'zh_Hant': '请选择身份',
      'en': '',
      'zh_Hans': '',
    },
    '7k7dfzyv': {
      'zh_Hant': 'Search...',
      'en': '',
      'zh_Hans': '',
    },
    'ly9lzq65': {
      'zh_Hant': '女宝',
      'en': '',
      'zh_Hans': '',
    },
    'mjid9qos': {
      'zh_Hant': '其它',
      'en': '',
      'zh_Hans': '',
    },
    'j5ezp87i': {
      'zh_Hant': '进入',
      'en': '',
      'zh_Hans': '',
    },
    'jzw6n4x0': {
      'zh_Hant': '请输入手机号 is required',
      'en': '',
      'zh_Hans': '',
    },
    'e2oupmw4': {
      'zh_Hant': 'Please choose an option from the dropdown',
      'en': '',
      'zh_Hans': '',
    },
    '5ked75nj': {
      'zh_Hant': '设置密码 is required',
      'en': '',
      'zh_Hans': '',
    },
    'ez4s1k71': {
      'zh_Hant': 'Please choose an option from the dropdown',
      'en': '',
      'zh_Hans': '',
    },
    'mgh93dkv': {
      'zh_Hant': '输入验证码 is required',
      'en': '',
      'zh_Hans': '',
    },
    'f5mfjl2l': {
      'zh_Hant': 'Please choose an option from the dropdown',
      'en': '',
      'zh_Hans': '',
    },
    'q8kewsfx': {
      'zh_Hant': '我已阅读并同意《用户协议》 《隐私政策》《未成年人个人信息保护规则》',
      'en': '',
      'zh_Hans': '',
    },
    'm33l81d7': {
      'zh_Hant': 'Home',
      'en': '',
      'zh_Hans': '',
    },
  },
  // Miscellaneous
  {
    'w49jqkjg': {
      'zh_Hant': '',
      'en': '',
      'zh_Hans': '',
    },
    '3ztr4ztl': {
      'zh_Hant': '',
      'en': '',
      'zh_Hans': '',
    },
    '4ix5vq87': {
      'zh_Hant': '',
      'en': '',
      'zh_Hans': '',
    },
    'dwf7cqnp': {
      'zh_Hant': '',
      'en': '',
      'zh_Hans': '',
    },
    'l3r6fv8o': {
      'zh_Hant': '',
      'en': '',
      'zh_Hans': '',
    },
    'usqny6kw': {
      'zh_Hant': '',
      'en': '',
      'zh_Hans': '',
    },
    'j5ny1wia': {
      'zh_Hant': '',
      'en': '',
      'zh_Hans': '',
    },
    'tvznt58i': {
      'zh_Hant': '',
      'en': '',
      'zh_Hans': '',
    },
    '9n98dqo0': {
      'zh_Hant': '',
      'en': '',
      'zh_Hans': '',
    },
    '2geq287c': {
      'zh_Hant': '',
      'en': '',
      'zh_Hans': '',
    },
    'yxi7jbuv': {
      'zh_Hant': '',
      'en': '',
      'zh_Hans': '',
    },
    '6zjsmpci': {
      'zh_Hant': '',
      'en': '',
      'zh_Hans': '',
    },
    'iomz4wlw': {
      'zh_Hant': '',
      'en': '',
      'zh_Hans': '',
    },
    'xaqdaj9j': {
      'zh_Hant': '',
      'en': '',
      'zh_Hans': '',
    },
    'ojyv6ccs': {
      'zh_Hant': '',
      'en': '',
      'zh_Hans': '',
    },
    'o01vi39u': {
      'zh_Hant': '',
      'en': '',
      'zh_Hans': '',
    },
    '7je46d1u': {
      'zh_Hant': '',
      'en': '',
      'zh_Hans': '',
    },
    'ftib7nj6': {
      'zh_Hant': '',
      'en': '',
      'zh_Hans': '',
    },
    'in3s1y09': {
      'zh_Hant': '',
      'en': '',
      'zh_Hans': '',
    },
    'o7m1epji': {
      'zh_Hant': '',
      'en': '',
      'zh_Hans': '',
    },
    '90nvp8he': {
      'zh_Hant': '',
      'en': '',
      'zh_Hans': '',
    },
    'acjfi26k': {
      'zh_Hant': '',
      'en': '',
      'zh_Hans': '',
    },
    'phr5xnxn': {
      'zh_Hant': '',
      'en': '',
      'zh_Hans': '',
    },
    'g7tnmv7h': {
      'zh_Hant': '',
      'en': '',
      'zh_Hans': '',
    },
    'obns63wk': {
      'zh_Hant': '',
      'en': '',
      'zh_Hans': '',
    },
    'pl15cvyo': {
      'zh_Hant': '',
      'en': '',
      'zh_Hans': '',
    },
    '3wuk4o64': {
      'zh_Hant': '',
      'en': '',
      'zh_Hans': '',
    },
  },
].reduce((a, b) => a..addAll(b));
