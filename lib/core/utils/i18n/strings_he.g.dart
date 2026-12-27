///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

part of 'strings.g.dart';

// Path: <root>
typedef TranslationsHe = Translations; // ignore: unused_element
class Translations with BaseTranslations<AppLocale, Translations> {
	/// Returns the current translations of the given [context].
	///
	/// Usage:
	/// final t = Translations.of(context);
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.he,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <he>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	dynamic operator[](String key) => _meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations
	late final Translations$app$he app = Translations$app$he.internal(_root);
	late final Translations$nav$he nav = Translations$nav$he.internal(_root);
	late final Translations$common$he common = Translations$common$he.internal(_root);
	late final Translations$connection$he connection = Translations$connection$he.internal(_root);
	late final Translations$dashboard$he dashboard = Translations$dashboard$he.internal(_root);
	late final Translations$hub$he hub = Translations$hub$he.internal(_root);
	late final Translations$device$he device = Translations$device$he.internal(_root);
	late final Translations$boiler$he boiler = Translations$boiler$he.internal(_root);
	late final Translations$climate$he climate = Translations$climate$he.internal(_root);
	late final Translations$light$he light = Translations$light$he.internal(_root);
	late final Translations$cover$he cover = Translations$cover$he.internal(_root);
	late final Translations$timers$he timers = Translations$timers$he.internal(_root);
	late final Translations$weekdays$he weekdays = Translations$weekdays$he.internal(_root);
	late final Translations$scenes$he scenes = Translations$scenes$he.internal(_root);
	late final Translations$widgets$he widgets = Translations$widgets$he.internal(_root);
	late final Translations$settings$he settings = Translations$settings$he.internal(_root);
	late final Translations$deviceImport$he deviceImport = Translations$deviceImport$he.internal(_root);
	late final Translations$backend$he backend = Translations$backend$he.internal(_root);
	late final Translations$share$he share = Translations$share$he.internal(_root);
	late final Translations$programs$he programs = Translations$programs$he.internal(_root);
	late final Translations$energy$he energy = Translations$energy$he.internal(_root);
}

// Path: app
class Translations$app$he {
	Translations$app$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'easyRemote'
	String get name => 'easyRemote';
}

// Path: nav
class Translations$nav$he {
	Translations$nav$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'בית'
	String get home => 'בית';

	/// he: 'פעולות חכמות'
	String get scenes => 'פעולות חכמות';

	/// he: 'ווידג'טים'
	String get widgets => 'ווידג\'טים';

	/// he: 'הגדרות'
	String get settings => 'הגדרות';
}

// Path: common
class Translations$common$he {
	Translations$common$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'שמירה'
	String get save => 'שמירה';

	/// he: 'ביטול'
	String get cancel => 'ביטול';

	/// he: 'מחיקה'
	String get delete => 'מחיקה';

	/// he: 'הוספה'
	String get add => 'הוספה';

	/// he: 'סיום'
	String get done => 'סיום';

	/// he: 'עריכה'
	String get edit => 'עריכה';

	/// he: 'נסה שוב'
	String get retry => 'נסה שוב';

	/// he: 'סגירה'
	String get close => 'סגירה';

	/// he: 'חיפוש'
	String get search => 'חיפוש';

	/// he: 'פועל'
	String get on => 'פועל';

	/// he: 'כבוי'
	String get off => 'כבוי';

	/// he: 'לא זמין'
	String get unavailable => 'לא זמין';

	/// he: '$n ד׳'
	String minutesShort({required Object n}) => '${n} ד׳';

	/// he: 'משהו השתבש: $message'
	String error({required Object message}) => 'משהו השתבש: ${message}';

	/// he: 'ללא'
	String get none => 'ללא';

	/// he: 'הבא'
	String get next => 'הבא';

	/// he: 'חזרה'
	String get back => 'חזרה';

	/// he: 'פתיחה'
	String get open => 'פתיחה';
}

// Path: connection
class Translations$connection$he {
	Translations$connection$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'חיבור ל-Home Assistant'
	String get title => 'חיבור ל-Home Assistant';

	/// he: 'השרת שלך, הבית שלך. בלי ענן, בלי פרסומות.'
	String get subtitle => 'השרת שלך, הבית שלך. בלי ענן, בלי פרסומות.';

	/// he: 'כתובת מרוחקת (רשות)'
	String get remoteUrl => 'כתובת מרוחקת (רשות)';

	/// he: 'https://home.tailnet.ts.net'
	String get remoteHint => 'https://home.tailnet.ts.net';

	/// he: 'Long-Lived Access Token'
	String get token => 'Long-Lived Access Token';

	/// he: 'פרופיל ← אבטחה ← צור טוקן'
	String get tokenHint => 'פרופיל ← אבטחה ← צור טוקן';

	/// he: 'התחברות'
	String get connect => 'התחברות';

	/// he: 'בודק חיבור…'
	String get testing => 'בודק חיבור…';

	/// he: 'מחובר · מקומי'
	String get connectedLocal => 'מחובר · מקומי';

	/// he: 'מחובר · מרחוק'
	String get connectedRemote => 'מחובר · מרחוק';

	/// he: 'מתחבר…'
	String get connecting => 'מתחבר…';

	/// he: 'לא מחובר'
	String get offline => 'לא מחובר';

	/// he: 'הטוקן נדחה'
	String get authFailed => 'הטוקן נדחה';

	late final Translations$connection$errors$he errors = Translations$connection$errors$he.internal(_root);

	/// he: 'מה צריך: Home Assistant שפועל בבית, והטלפון מחובר לאותה רשת Wi-Fi.'
	String get intro => 'מה צריך: Home Assistant שפועל בבית, והטלפון מחובר לאותה רשת Wi-Fi.';

	/// he: 'איך מוצאים את זה?'
	String get help => 'איך מוצאים את זה?';

	/// he: 'הכתובת המרוחקת (רשות)'
	String get remoteHelpTitle => 'הכתובת המרוחקת (רשות)';

	List<String> get remoteHelp => [
		'צריך אותה רק כדי לשלוט בבית כשאתה מחוץ לבית. אפשר להשאיר ריק ולהוסיף אחר כך.',
		'Tailscale: הכתובת של השרת ב-Tailscale, למשל http://100.64.0.5:8123 או https://homeassistant.tailnet-name.ts.net',
		'Cloudflare Tunnel: הדומיין שהגדרת, למשל https://home.example.com',
		'Nabu Casa (Home Assistant Cloud): הגדרות ← Home Assistant Cloud ← שליטה מרחוק, הכתובת שמסתיימת ב-ui.nabu.casa',
		'האפליקציה תמיד מנסה קודם את הכתובת המקומית, ועוברת למרוחקת רק כשהמקומית לא עונה.',
	];

	/// he: 'מחפש את Home Assistant ברשת הביתית…'
	String get searching => 'מחפש את Home Assistant ברשת הביתית…';

	/// he: 'נמצא אצלך בבית'
	String get chooseServer => 'נמצא אצלך בבית';

	/// he: 'לא מצאנו את Home Assistant ברשת. ודא שהטלפון מחובר ל-Wi-Fi של הבית, או הזן את הכתובת.'
	String get notFound => 'לא מצאנו את Home Assistant ברשת. ודא שהטלפון מחובר ל-Wi-Fi של הבית, או הזן את הכתובת.';

	/// he: 'חפש שוב'
	String get searchAgain => 'חפש שוב';

	/// he: 'הזנת כתובת ידנית'
	String get manualEntry => 'הזנת כתובת ידנית';

	/// he: 'כתובת השרת'
	String get serverAddress => 'כתובת השרת';

	/// he: 'החשבון שלך ב-Home Assistant'
	String get signInTitle => 'החשבון שלך ב-Home Assistant';

	/// he: 'אותו שם משתמש וסיסמה שאתה נכנס איתם ל-Home Assistant. הסיסמה לא נשמרת: האפליקציה יוצרת לעצמה מפתח גישה ושומרת רק אותו.'
	String get signInHint => 'אותו שם משתמש וסיסמה שאתה נכנס איתם ל-Home Assistant. הסיסמה לא נשמרת: האפליקציה יוצרת לעצמה מפתח גישה ושומרת רק אותו.';

	/// he: 'שם משתמש'
	String get username => 'שם משתמש';

	/// he: 'סיסמה'
	String get password => 'סיסמה';

	/// he: 'החלפה'
	String get change => 'החלפה';

	/// he: 'אימות דו-שלבי'
	String get codeTitle => 'אימות דו-שלבי';

	/// he: 'הזן את הקוד מאפליקציית האימות'
	String get codeHint => 'הזן את הקוד מאפליקציית האימות';

	/// he: 'קוד'
	String get code => 'קוד';

	/// he: 'אימות'
	String get verify => 'אימות';

	/// he: 'מתחבר…'
	String get signingIn => 'מתחבר…';

	/// he: 'יש לי כבר טוקן'
	String get haveToken => 'יש לי כבר טוקן';

	/// he: 'התחברות עם טוקן'
	String get tokenGuideTitle => 'התחברות עם טוקן';

	/// he: 'ארבעה צעדים, פחות מדקה.'
	String get tokenGuideSubtitle => 'ארבעה צעדים, פחות מדקה.';

	List<String> get tokenSteps => [
		'לחץ על \'פתח את דף האבטחה\'. ייפתח דף המשתמש שלך ב-Home Assistant (אם צריך, התחבר).',
		'גלול לתחתית הדף, ל\'אסימוני גישה ארוכי טווח\', ולחץ \'צור אסימון\'.',
		'תן שם, למשל easyRemote, ולחץ אישור. העתק את הקוד שמופיע: הוא מוצג פעם אחת בלבד.',
		'חזור לכאן. הקוד יודבק אוטומטית, ואם לא, לחץ \'הדבק\'.',
	];

	/// he: 'פתח את דף האבטחה'
	String get openSecurity => 'פתח את דף האבטחה';

	/// he: 'הדבק'
	String get paste => 'הדבק';

	/// he: 'הטוקן הודבק מהלוח'
	String get tokenPasted => 'הטוקן הודבק מהלוח';

	/// he: 'מתקדם'
	String get advanced => 'מתקדם';

	/// he: 'בהתחברות עם שם משתמש, הכתובת המרוחקת (Nabu Casa או דומיין שהוגדר ב-Home Assistant) מתמלאת לבד.'
	String get remoteAuto => 'בהתחברות עם שם משתמש, הכתובת המרוחקת (Nabu Casa או דומיין שהוגדר ב-Home Assistant) מתמלאת לבד.';

	/// he: 'כתובת מקומית'
	String get localUrl => 'כתובת מקומית';

	/// he: 'מחובר · Smart Life'
	String get connectedCloud => 'מחובר · Smart Life';

	/// he: 'אין לי Home Assistant'
	String get noServer => 'אין לי Home Assistant';

	/// he: 'התחברות ישירה לחשבון Smart Life, דרך הענן של Tuya'
	String get noServerHint => 'התחברות ישירה לחשבון Smart Life, דרך הענן של Tuya';

	late final Translations$connection$tuya$he tuya = Translations$connection$tuya$he.internal(_root);
}

// Path: dashboard
class Translations$dashboard$he {
	Translations$dashboard$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'הבית שלי'
	String get title => 'הבית שלי';

	/// he: 'מועדפים'
	String get favorites => 'מועדפים';

	/// he: 'חדר חדש'
	String get addRoom => 'חדר חדש';

	/// he: 'שם החדר'
	String get roomName => 'שם החדר';

	/// he: 'שינוי שם'
	String get renameRoom => 'שינוי שם';

	/// he: 'מחיקת החדר'
	String get deleteRoom => 'מחיקת החדר';

	/// he: 'עוד אין כאן מכשירים'
	String get empty => 'עוד אין כאן מכשירים';

	/// he: 'הוסף קיצור למכשיר או כרטיס שלט IR'
	String get emptyHint => 'הוסף קיצור למכשיר או כרטיס שלט IR';

	/// he: 'הוספת כרטיס'
	String get addCard => 'הוספת כרטיס';

	/// he: 'קיצור ישיר'
	String get directCard => 'קיצור ישיר';

	/// he: 'הקשה פותחת את המכשיר מיד'
	String get directCardHint => 'הקשה פותחת את המכשיר מיד';

	/// he: 'כרטיס שלט IR'
	String get hubCard => 'כרטיס שלט IR';

	/// he: 'מקבץ את כל המכשירים שהשלט שולט בהם'
	String get hubCardHint => 'מקבץ את כל המכשירים שהשלט שולט בהם';

	/// he: 'בחירת מכשיר'
	String get pickDevice => 'בחירת מכשיר';

	/// he: 'בחירת שלט IR'
	String get pickHub => 'בחירת שלט IR';

	/// he: 'לאיזה חדר?'
	String get pickRoom => 'לאיזה חדר?';

	/// he: '$n מכשירים'
	String devicesCount({required Object n}) => '${n} מכשירים';

	/// he: 'הסרה מהמסך'
	String get removeCard => 'הסרה מהמסך';

	/// he: 'גרור כדי לסדר · הקש × כדי להסיר'
	String get editHint => 'גרור כדי לסדר · הקש × כדי להסיר';
}

// Path: hub
class Translations$hub$he {
	Translations$hub$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'מכשירים בשלט'
	String get children => 'מכשירים בשלט';

	/// he: 'עוד לא שויכו מכשירים לשלט הזה'
	String get noChildren => 'עוד לא שויכו מכשירים לשלט הזה';

	/// he: 'הוספת מכשיר'
	String get addDevice => 'הוספת מכשיר';

	/// he: 'שיוך מכשיר קיים'
	String get linkExisting => 'שיוך מכשיר קיים';

	/// he: 'מזגן SmartIR, טלוויזיה, מאוורר…'
	String get linkExistingHint => 'מזגן SmartIR, טלוויזיה, מאוורר…';

	/// he: 'צימוד Zigbee'
	String get zigbeePair => 'צימוד Zigbee';

	/// he: 'פותח את zigbee2mqtt לצימוד ל-4 דקות'
	String get zigbeePairHint => 'פותח את zigbee2mqtt לצימוד ל-4 דקות';

	/// he: 'מצב צימוד פעיל ל-4 דקות'
	String get zigbeeStarted => 'מצב צימוד פעיל ל-4 דקות';

	/// he: 'הוספת מכשיר Matter'
	String get matterPair => 'הוספת מכשיר Matter';

	/// he: 'הזן את קוד הצימוד מהמכשיר'
	String get matterPairHint => 'הזן את קוד הצימוד מהמכשיר';

	/// he: 'קוד Matter'
	String get matterCode => 'קוד Matter';

	/// he: 'הצימוד נשלח לשרת'
	String get matterStarted => 'הצימוד נשלח לשרת';

	/// he: 'הסרת שיוך'
	String get unlink => 'הסרת שיוך';
}

// Path: device
class Translations$device$he {
	Translations$device$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'טיימר'
	String get timer => 'טיימר';

	/// he: 'הגדרות'
	String get settings => 'הגדרות';

	/// he: 'שונה לאחרונה $time'
	String lastChanged({required Object time}) => 'שונה לאחרונה ${time}';

	late final Translations$device$kinds$he kinds = Translations$device$kinds$he.internal(_root);

	/// he: 'תצוגה כ…'
	String get displayAs => 'תצוגה כ…';
}

// Path: boiler
class Translations$boiler$he {
	Translations$boiler$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'נותרו'
	String get remaining => 'נותרו';

	/// he: 'כבוי'
	String get off => 'כבוי';

	/// he: 'פועל'
	String get running => 'פועל';

	/// he: 'פועל ללא טיימר'
	String get onNoTimer => 'פועל ללא טיימר';

	/// he: 'זרם'
	String get current => 'זרם';

	/// he: 'הספק'
	String get power => 'הספק';

	/// he: 'כיבוי'
	String get stop => 'כיבוי';

	/// he: 'הדלקה'
	String get turnOn => 'הדלקה';

	/// he: 'חיישני צריכה'
	String get linkSensors => 'חיישני צריכה';

	/// he: 'חיישן זרם (A)'
	String get currentSensor => 'חיישן זרם (A)';

	/// he: 'חיישן הספק (W)'
	String get powerSensor => 'חיישן הספק (W)';

	/// he: 'היסטוריה'
	String get history => 'היסטוריה';

	/// he: 'אין פעילות ב-24 השעות האחרונות'
	String get historyEmpty => 'אין פעילות ב-24 השעות האחרונות';

	/// he: 'פעל $duration'
	String historyOn({required Object duration}) => 'פעל ${duration}';

	/// he: 'תזמונים'
	String get schedules => 'תזמונים';

	/// he: 'חיישן צריכה (kWh)'
	String get energySensor => 'חיישן צריכה (kWh)';
}

// Path: climate
class Translations$climate$he {
	Translations$climate$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'טמפרטורה רצויה'
	String get target => 'טמפרטורה רצויה';

	/// he: 'בחדר עכשיו $value°'
	String current({required Object value}) => 'בחדר עכשיו ${value}°';

	/// he: 'מצב'
	String get mode => 'מצב';

	/// he: 'מהירות מאוורר'
	String get fan => 'מהירות מאוורר';

	/// he: 'נדנוד'
	String get swing => 'נדנוד';

	/// he: 'פריסט'
	String get preset => 'פריסט';

	late final Translations$climate$modes$he modes = Translations$climate$modes$he.internal(_root);
	late final Translations$climate$fanModes$he fanModes = Translations$climate$fanModes$he.internal(_root);
}

// Path: light
class Translations$light$he {
	Translations$light$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'בהירות'
	String get brightness => 'בהירות';

	/// he: 'גוון לבן'
	String get colorTemp => 'גוון לבן';

	/// he: 'חם'
	String get warm => 'חם';

	/// he: 'קר'
	String get cold => 'קר';
}

// Path: cover
class Translations$cover$he {
	Translations$cover$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'פתיחה'
	String get open => 'פתיחה';

	/// he: 'סגירה'
	String get close => 'סגירה';

	/// he: 'עצירה'
	String get stop => 'עצירה';

	/// he: 'מיקום'
	String get position => 'מיקום';

	/// he: 'פתוח'
	String get opened => 'פתוח';

	/// he: 'סגור'
	String get closed => 'סגור';

	/// he: '$n% פתוח'
	String percentOpen({required Object n}) => '${n}% פתוח';
}

// Path: timers
class Translations$timers$he {
	Translations$timers$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'טיימר ותזמון'
	String get title => 'טיימר ותזמון';

	/// he: 'טיימרים פעילים'
	String get existing => 'טיימרים פעילים';

	/// he: 'אין טיימרים למכשיר הזה'
	String get none => 'אין טיימרים למכשיר הזה';

	/// he: 'מתי להדליק'
	String get modeOn => 'מתי להדליק';

	/// he: 'מתי לכבות'
	String get modeOff => 'מתי לכבות';

	/// he: 'הדלקה וכיבוי'
	String get modeWindow => 'הדלקה וכיבוי';

	/// he: 'בשעה'
	String get at => 'בשעה';

	/// he: 'הדלקה ב-'
	String get startAt => 'הדלקה ב-';

	/// he: 'כיבוי ב-'
	String get endAt => 'כיבוי ב-';

	/// he: 'שעה'
	String get clock => 'שעה';

	/// he: 'בעוד…'
	String get countdown => 'בעוד…';

	/// he: 'לפי משך'
	String get useDuration => 'לפי משך';

	/// he: 'לפי שעת סיום'
	String get useEndTime => 'לפי שעת סיום';

	/// he: 'משך'
	String get duration => 'משך';

	/// he: 'פעם אחת'
	String get once => 'פעם אחת';

	/// he: 'חוזר'
	String get repeat => 'חוזר';

	/// he: 'כל יום'
	String get everyDay => 'כל יום';

	/// he: 'יצירת טיימר'
	String get create => 'יצירת טיימר';

	/// he: 'הטיימר נשמר בשרת'
	String get created => 'הטיימר נשמר בשרת';

	/// he: 'הדלקה ב-$time'
	String summaryOn({required Object time}) => 'הדלקה ב-${time}';

	/// he: 'כיבוי ב-$time'
	String summaryOff({required Object time}) => 'כיבוי ב-${time}';

	/// he: '$start – $end'
	String summaryWindow({required Object start, required Object end}) => '${start} – ${end}';

	/// he: 'פעם אחת · $date'
	String onceOn({required Object date}) => 'פעם אחת · ${date}';

	/// he: 'בעוד $n דקות'
	String inMinutes({required Object n}) => 'בעוד ${n} דקות';

	/// he: 'בעוד $h:$m שעות'
	String inHours({required Object h, required Object m}) => 'בעוד ${h}:${m} שעות';

	/// he: 'טיימרים'
	String get pageTitle => 'טיימרים';

	/// he: 'כל הטיימרים בבית, מכל המכשירים'
	String get pageSubtitle => 'כל הטיימרים בבית, מכל המכשירים';

	/// he: 'רצים עכשיו'
	String get running => 'רצים עכשיו';

	/// he: 'מתוזמנים'
	String get scheduled => 'מתוזמנים';

	/// he: 'אין טיימרים פעילים'
	String get emptyAll => 'אין טיימרים פעילים';

	/// he: 'אפשר לקבוע טיימר במסך של כל מכשיר'
	String get emptyAllHint => 'אפשר לקבוע טיימר במסך של כל מכשיר';

	/// he: 'נכבה בעוד $time'
	String endsIn({required Object time}) => 'נכבה בעוד ${time}';

	/// he: 'עצור'
	String get stop => 'עצור';

	/// he: 'מהטלפון'
	String get onPhone => 'מהטלפון';
}

// Path: weekdays
class Translations$weekdays$he {
	Translations$weekdays$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'ב׳'
	String get k1 => 'ב׳';

	/// he: 'ג׳'
	String get k2 => 'ג׳';

	/// he: 'ד׳'
	String get k3 => 'ד׳';

	/// he: 'ה׳'
	String get k4 => 'ה׳';

	/// he: 'ו׳'
	String get k5 => 'ו׳';

	/// he: 'ש׳'
	String get k6 => 'ש׳';

	/// he: 'א׳'
	String get k7 => 'א׳';
}

// Path: scenes
class Translations$scenes$he {
	Translations$scenes$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'פעולות חכמות'
	String get title => 'פעולות חכמות';

	/// he: 'עוד אין פעולות חכמות'
	String get empty => 'עוד אין פעולות חכמות';

	/// he: 'למשל: בבוקר להדליק אור, לחמם את הסלון ולהפעיל בוילר לשעה'
	String get emptyHint => 'למשל: בבוקר להדליק אור, לחמם את הסלון ולהפעיל בוילר לשעה';

	/// he: 'פעולה חדשה'
	String get create => 'פעולה חדשה';

	/// he: 'עריכת פעולה'
	String get edit => 'עריכת פעולה';

	/// he: 'שם הפעולה'
	String get name => 'שם הפעולה';

	/// he: 'בוקר טוב'
	String get nameHint => 'בוקר טוב';

	/// he: 'מתי'
	String get trigger => 'מתי';

	/// he: 'ידני בלבד'
	String get manual => 'ידני בלבד';

	/// he: 'בשעה קבועה'
	String get atTime => 'בשעה קבועה';

	/// he: 'מה לעשות'
	String get actions => 'מה לעשות';

	/// he: 'הוספת פעולה'
	String get addAction => 'הוספת פעולה';

	/// he: 'הוסף לפחות פעולה אחת'
	String get noActions => 'הוסף לפחות פעולה אחת';

	/// he: 'הפעלה'
	String get run => 'הפעלה';

	/// he: 'הפעולה הופעלה'
	String get ran => 'הפעולה הופעלה';

	/// he: 'נשמר בשרת'
	String get saved => 'נשמר בשרת';

	/// he: 'למחוק את "$name"?'
	String deleteConfirm({required Object name}) => 'למחוק את "${name}"?';

	/// he: '$n פעולות'
	String actionsCount({required Object n}) => '${n} פעולות';

	/// he: 'הפעלה ידנית'
	String get manualTrigger => 'הפעלה ידנית';

	late final Translations$scenes$types$he types = Translations$scenes$types$he.internal(_root);

	/// he: 'מה לעשות עם $name?'
	String pickAction({required Object name}) => 'מה לעשות עם ${name}?';

	/// he: 'ללא שינוי'
	String get keepCurrent => 'ללא שינוי';

	late final Translations$scenes$summary$he summary = Translations$scenes$summary$he.internal(_root);

	/// he: 'נוצר באפליקציית Smart Life'
	String get fromSmartLife => 'נוצר באפליקציית Smart Life';
}

// Path: widgets
class Translations$widgets$he {
	Translations$widgets$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'ווידג'טים למסך הבית'
	String get title => 'ווידג\'טים למסך הבית';

	/// he: 'הווידג'טים פועלים ישירות מול השרת, גם כשהאפליקציה סגורה'
	String get subtitle => 'הווידג\'טים פועלים ישירות מול השרת, גם כשהאפליקציה סגורה';

	/// he: 'ווידג'ט רשימה'
	String get list => 'ווידג\'ט רשימה';

	/// he: 'עד 8 מכשירים · רשימה רגילה או צפופה (2 בשורה)'
	String get listHint => 'עד 8 מכשירים · רשימה רגילה או צפופה (2 בשורה)';

	/// he: 'ווידג'ט ריבועים גדולים'
	String get grid => 'ווידג\'ט ריבועים גדולים';

	/// he: 'עד 6 כרטיסים, 2 בשורה'
	String get gridHint => 'עד 6 כרטיסים, 2 בשורה';

	/// he: 'ווידג'ט מכשיר בודד'
	String get single => 'ווידג\'ט מכשיר בודד';

	/// he: 'שליטה מלאה בבוילר: טבעת, ספירה לאחור ו-4 קיצורים'
	String get singleHint => 'שליטה מלאה בבוילר: טבעת, ספירה לאחור ו-4 קיצורים';

	/// he: 'בחירת מכשירים'
	String get pick => 'בחירת מכשירים';

	/// he: 'בחירת מכשיר'
	String get pickOne => 'בחירת מכשיר';

	/// he: '$n/$max נבחרו'
	String selected({required Object n, required Object max}) => '${n}/${max} נבחרו';

	/// he: 'הווידג'טים עודכנו'
	String get synced => 'הווידג\'טים עודכנו';

	/// he: 'הוסף את הווידג'ט מתפריט הווידג'טים של מסך הבית'
	String get howTo => 'הוסף את הווידג\'ט מתפריט הווידג\'טים של מסך הבית';

	/// he: 'כפתורים מהירים'
	String get shortcuts => 'כפתורים מהירים';

	/// he: 'ווידג'טים של 1x1 שפועלים ישירות מהטלפון, בלי שרת בבית'
	String get shortcutsHint => 'ווידג\'טים של 1x1 שפועלים ישירות מהטלפון, בלי שרת בבית';

	/// he: 'הרתחת מים · Tami4 Edge'
	String get tami4 => 'הרתחת מים · Tami4 Edge';

	/// he: 'כפתור שמתחיל הרתחה בבר'
	String get tami4Hint => 'כפתור שמתחיל הרתחה בבר';

	/// he: 'Refresh token של חשבון Tami4'
	String get tami4Token => 'Refresh token של חשבון Tami4';

	/// he: 'הטוקן נשמר במכשיר בלבד ונשלח רק לשרתים של שטראוס. שטראוס מחליפה אותו מדי פעם, והווידג'ט מתעדכן לבד.'
	String get tami4TokenNote => 'הטוקן נשמר במכשיר בלבד ונשלח רק לשרתים של שטראוס. שטראוס מחליפה אותו מדי פעם, והווידג\'ט מתעדכן לבד.';

	/// he: 'הדלקת טלוויזיה · LG webOS'
	String get tv => 'הדלקת טלוויזיה · LG webOS';

	/// he: 'Wake-on-LAN ברשת הביתית'
	String get tvHint => 'Wake-on-LAN ברשת הביתית';

	/// he: 'כתובת MAC של הטלוויזיה'
	String get tvMac => 'כתובת MAC של הטלוויזיה';

	/// he: 'יש להפעיל בטלוויזיה את "הפעלה דרך Wi-Fi", והטלפון צריך להיות על אותה רשת.'
	String get tvMacNote => 'יש להפעיל בטלוויזיה את "הפעלה דרך Wi-Fi", והטלפון צריך להיות על אותה רשת.';

	/// he: 'כתובת MAC לא תקינה'
	String get tvMacInvalid => 'כתובת MAC לא תקינה';

	/// he: 'מוגדר'
	String get configured => 'מוגדר';

	/// he: 'לא מוגדר'
	String get notConfigured => 'לא מוגדר';

	/// he: 'שדה חובה'
	String get valueRequired => 'שדה חובה';
}

// Path: settings
class Translations$settings$he {
	Translations$settings$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'הגדרות'
	String get title => 'הגדרות';

	/// he: 'שרת'
	String get server => 'שרת';

	/// he: 'מצב'
	String get status => 'מצב';

	/// he: 'חדרים'
	String get rooms => 'חדרים';

	/// he: 'אודות'
	String get about => 'אודות';

	/// he: 'easyRemote — קוד פתוח, בלי פרסומות, בלי ענן. מדבר ישירות עם ה-Home Assistant שלך.'
	String get aboutText => 'easyRemote — קוד פתוח, בלי פרסומות, בלי ענן. מדבר ישירות עם ה-Home Assistant שלך.';

	/// he: 'התנתקות'
	String get disconnect => 'התנתקות';

	/// he: 'עריכת פרטי שרת'
	String get editServer => 'עריכת פרטי שרת';
}

// Path: deviceImport
class Translations$deviceImport$he {
	Translations$deviceImport$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'ייבוא מכשירים קיימים'
	String get title => 'ייבוא מכשירים קיימים';

	/// he: 'ייבוא מכשירים'
	String get button => 'ייבוא מכשירים';

	/// he: 'הבא את המכשירים שכבר מוגדרים אצלך. הם נכנסים ל-Home Assistant דרך האינטגרציות הרשמיות, ומשם לאפליקציה.'
	String get subtitle => 'הבא את המכשירים שכבר מוגדרים אצלך. הם נכנסים ל-Home Assistant דרך האינטגרציות הרשמיות, ומשם לאפליקציה.';

	/// he: 'נדרש טוקן של משתמש מנהל (Administrator) ב-Home Assistant.'
	String get adminNote => 'נדרש טוקן של משתמש מנהל (Administrator) ב-Home Assistant.';

	late final Translations$deviceImport$sources$he sources = Translations$deviceImport$sources$he.internal(_root);
	late final Translations$deviceImport$steps$he steps = Translations$deviceImport$steps$he.internal(_root);

	/// he: 'קוד צימוד Matter'
	String get matterCode => 'קוד צימוד Matter';

	/// he: '1234-567-8901'
	String get matterCodeHint => '1234-567-8901';

	/// he: 'המשך'
	String get kContinue => 'המשך';

	/// he: 'סרקתי, המשך'
	String get scanned => 'סרקתי, המשך';

	/// he: 'מתחבר לשרת…'
	String get working => 'מתחבר לשרת…';

	/// he: 'ההגדרה הסתיימה. מחפש את המכשירים החדשים…'
	String get detecting => 'ההגדרה הסתיימה. מחפש את המכשירים החדשים…';

	/// he: 'נמצאו $n מכשירים חדשים'
	String foundTitle({required Object n}) => 'נמצאו ${n} מכשירים חדשים';

	/// he: 'ההגדרה הסתיימה, אבל עוד לא הופיעו מכשירים חדשים. הם יופיעו ברשימת המכשירים כשהשרת יסיים לטעון אותם.'
	String get noneFound => 'ההגדרה הסתיימה, אבל עוד לא הופיעו מכשירים חדשים. הם יופיעו ברשימת המכשירים כשהשרת יסיים לטעון אותם.';

	/// he: 'הוספה ל"$room"'
	String addToDashboard({required Object room}) => 'הוספה ל"${room}"';

	/// he: 'המכשירים נוספו לדשבורד'
	String get added => 'המכשירים נוספו לדשבורד';

	late final Translations$deviceImport$fields$he fields = Translations$deviceImport$fields$he.internal(_root);
	late final Translations$deviceImport$errors$he errors = Translations$deviceImport$errors$he.internal(_root);
	late final Translations$deviceImport$aborts$he aborts = Translations$deviceImport$aborts$he.internal(_root);

	/// he: 'ודא שהאינטגרציה Matter (ו-Matter Server) מותקנת ב-Home Assistant'
	String get matterMissing => 'ודא שהאינטגרציה Matter (ו-Matter Server) מותקנת ב-Home Assistant';
}

// Path: backend
class Translations$backend$he {
	Translations$backend$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'המכשיר הזה לא תומך בטיימר כיבוי דרך Smart Life'
	String get timerUnsupported => 'המכשיר הזה לא תומך בטיימר כיבוי דרך Smart Life';

	/// he: 'Smart Life (ענן Tuya)'
	String get smartLife => 'Smart Life (ענן Tuya)';

	/// he: 'חשבון'
	String get account => 'חשבון';

	/// he: 'Tuya לא מאפשרת לשלוט במזגנים כי שירות ה-IR לא מופעל בפרויקט. ב-platform.tuya.com: Cloud ← Cloud Services ← חפש IR Control Hub Open Service ← Subscribe (חינם). אחר כך בפרויקט: Service API ← Go to Authorize ← סמן אותו ← OK. ודא גם שהרשאת המכשירים היא Controllable ולא Read.'
	String get irMissing => 'Tuya לא מאפשרת לשלוט במזגנים כי שירות ה-IR לא מופעל בפרויקט. ב-platform.tuya.com: Cloud ← Cloud Services ← חפש IR Control Hub Open Service ← Subscribe (חינם). אחר כך בפרויקט: Service API ← Go to Authorize ← סמן אותו ← OK. ודא גם שהרשאת המכשירים היא Controllable ולא Read.';

	/// he: 'באייפון אי אפשר לתזמן מזגן שנשלט בשלט IR: Tuya לא מריצה טיימר כזה בענן, ואייפון לא מאפשר לאפליקציה לשלוח פקודה בשעה מדויקת ברקע. אפשר ליצור את הטיימר באפליקציית Smart Life.'
	String get irTimerIos => 'באייפון אי אפשר לתזמן מזגן שנשלט בשלט IR: Tuya לא מריצה טיימר כזה בענן, ואייפון לא מאפשר לאפליקציה לשלוח פקודה בשעה מדויקת ברקע. אפשר ליצור את הטיימר באפליקציית Smart Life.';
}

// Path: share
class Translations$share$he {
	Translations$share$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'שיתוף הבית'
	String get title => 'שיתוף הבית';

	/// he: 'שלח הודעה אחת, ומי שיקבל אותה יראה ויפעיל את הבית בדיוק כמוך.'
	String get subtitle => 'שלח הודעה אחת, ומי שיקבל אותה יראה ויפעיל את הבית בדיוק כמוך.';

	/// he: 'מה עובר בשיתוף'
	String get whatTitle => 'מה עובר בשיתוף';

	List<String> get what => [
		'החיבור לבית (Smart Life או Home Assistant)',
		'החדרים והכרטיסים, באותו סדר',
		'סוגי המכשירים וההגדרות שלהם',
		'מה שמוצג בווידג\'טים',
		'תרחישים וטיימרים: משותפים ממילא, כי הם רצים בענן או בשרת',
	];

	/// he: 'ההודעה כוללת את מפתחות הגישה לבית. שלח אותה רק לבני הבית, ואל תפרסם אותה בקבוצות.'
	String get warning => 'ההודעה כוללת את מפתחות הגישה לבית. שלח אותה רק לבני הבית, ואל תפרסם אותה בקבוצות.';

	/// he: 'שליחה בהודעה'
	String get send => 'שליחה בהודעה';

	/// he: 'העתקה'
	String get copy => 'העתקה';

	/// he: 'ההודעה הועתקה'
	String get copied => 'ההודעה הועתקה';

	/// he: 'שינויים בחדרים ובכרטיסים אחרי השיתוף לא עוברים לבד: שתף שוב כדי לעדכן. מצב המכשירים, התרחישים והטיימרים תמיד מסונכרנים.'
	String get updates => 'שינויים בחדרים ובכרטיסים אחרי השיתוף לא עוברים לבד: שתף שוב כדי לעדכן. מצב המכשירים, התרחישים והטיימרים תמיד מסונכרנים.';

	/// he: 'הזמנה לבית שלי ב-easyRemote: 1. התקן את easyRemote 2. העתק את כל ההודעה הזו 3. פתח את האפליקציה ← 'קיבלתי הזמנה לבית''
	String get messageIntro => 'הזמנה לבית שלי ב-easyRemote:\n1. התקן את easyRemote\n2. העתק את כל ההודעה הזו\n3. פתח את האפליקציה ← \'קיבלתי הזמנה לבית\'';

	/// he: 'קיבלתי הזמנה לבית'
	String get joinCta => 'קיבלתי הזמנה לבית';

	/// he: 'מישהו שיתף איתך את הבית שלו'
	String get joinCtaHint => 'מישהו שיתף איתך את הבית שלו';

	/// he: 'הצטרפות לבית'
	String get joinTitle => 'הצטרפות לבית';

	/// he: 'העתק את כל ההודעה שקיבלת וחזור לכאן: היא תודבק לבד. אפשר גם להדביק ידנית.'
	String get joinSubtitle => 'העתק את כל ההודעה שקיבלת וחזור לכאן: היא תודבק לבד. אפשר גם להדביק ידנית.';

	/// he: 'הדבק כאן את ההודעה'
	String get pasteHint => 'הדבק כאן את ההודעה';

	/// he: 'הצטרפות'
	String get join => 'הצטרפות';

	/// he: 'לא נמצא קוד הזמנה תקין בהודעה. בקש מהשולח לשלוח שוב.'
	String get badCode => 'לא נמצא קוד הזמנה תקין בהודעה. בקש מהשולח לשלוח שוב.';
}

// Path: programs
class Translations$programs$he {
	Translations$programs$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'תוכניות קבועות'
	String get section => 'תוכניות קבועות';

	/// he: 'למשל שבת: אילו מזגנים נדלקים ומתכבים, ובאיזו שעה, כל שבוע'
	String get sectionHint => 'למשל שבת: אילו מזגנים נדלקים ומתכבים, ובאיזו שעה, כל שבוע';

	/// he: 'תוכנית חדשה'
	String get create => 'תוכנית חדשה';

	/// he: 'עריכת תוכנית'
	String get edit => 'עריכת תוכנית';

	/// he: 'שבת'
	String get defaultName => 'שבת';

	/// he: 'בחר ימים, ולכל מכשיר שעת הדלקה ושעת כיבוי. התוכנית חוזרת כל שבוע, ואפשר לכבות ולהדליק אותה כולה במתג אחד.'
	String get hint => 'בחר ימים, ולכל מכשיר שעת הדלקה ושעת כיבוי. התוכנית חוזרת כל שבוע, ואפשר לכבות ולהדליק אותה כולה במתג אחד.';

	/// he: 'שם התוכנית'
	String get name => 'שם התוכנית';

	/// he: 'ימים'
	String get days => 'ימים';

	/// he: 'מכשירים ושעות'
	String get devices => 'מכשירים ושעות';

	/// he: 'עוד לא נוספו מכשירים'
	String get noDevices => 'עוד לא נוספו מכשירים';

	/// he: 'הוספת מכשיר'
	String get addDevice => 'הוספת מכשיר';

	/// he: 'הדלקה'
	String get on => 'הדלקה';

	/// he: 'כיבוי'
	String get off => 'כיבוי';

	/// he: 'למחרת'
	String get overnight => 'למחרת';

	/// he: 'שמירה'
	String get save => 'שמירה';

	/// he: 'התוכנית נשמרה'
	String get saved => 'התוכנית נשמרה';

	/// he: 'צריך שם, לפחות יום אחד ולפחות מכשיר אחד'
	String get incomplete => 'צריך שם, לפחות יום אחד ולפחות מכשיר אחד';

	/// he: '$days · $n מכשירים'
	String summary({required Object days, required Object n}) => '${days} · ${n} מכשירים';

	/// he: 'הוספת שעות הדלקה וכיבוי'
	String get addWindow => 'הוספת שעות הדלקה וכיבוי';

	/// he: 'הסרת המכשיר מהתוכנית'
	String get removeDevice => 'הסרת המכשיר מהתוכנית';

	/// he: 'בחירת מכשירים'
	String get pickDevices => 'בחירת מכשירים';
}

// Path: energy
class Translations$energy$he {
	Translations$energy$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'צריכת חשמל'
	String get title => 'צריכת חשמל';

	/// he: 'חשמל'
	String get settingsSection => 'חשמל';

	late final Translations$energy$periods$he periods = Translations$energy$periods$he.internal(_root);
	List<String> get months => [
		'ינואר',
		'פברואר',
		'מרץ',
		'אפריל',
		'מאי',
		'יוני',
		'יולי',
		'אוגוסט',
		'ספטמבר',
		'אוקטובר',
		'נובמבר',
		'דצמבר',
	];

	/// he: 'עד עכשיו'
	String get soFar => 'עד עכשיו';

	/// he: 'סה״כ הבית'
	String get homeTotal => 'סה״כ הבית';

	/// he: 'נתונים חלקיים — ל-Smart Life יש כאן רק את השבוע האחרון'
	String get partial => 'נתונים חלקיים — ל-Smart Life יש כאן רק את השבוע האחרון';

	/// he: 'אין נתוני צריכה'
	String get noData => 'אין נתוני צריכה';

	/// he: 'כדי לראות חודשים ושנים, הפעל בפרויקט שלך ב-Tuya IoT Platform את שירות הסטטיסטיקה (Data Statistics) לחשבון הזה.'
	String get enableStats => 'כדי לראות חודשים ושנים, הפעל בפרויקט שלך ב-Tuya IoT Platform את שירות הסטטיסטיקה (Data Statistics) לחשבון הזה.';

	/// he: 'מחיר לקוט״ש'
	String get price => 'מחיר לקוט״ש';

	/// he: '$value אג׳'
	String priceValue({required Object value}) => '${value} אג׳';

	/// he: 'אגורות לקוט״ש, כולל מע״מ'
	String get priceUnit => 'אגורות לקוט״ש, כולל מע״מ';

	/// he: 'התעריף הביתי מתעדכן בינואר וביולי. מ-1.7.2026: ‏63.52 אג׳.'
	String get priceHint => 'התעריף הביתי מתעדכן בינואר וביולי. מ-1.7.2026: ‏63.52 אג׳.';

	/// he: 'הזן מחיר באגורות, למשל 63.52'
	String get priceInvalid => 'הזן מחיר באגורות, למשל 63.52';

	/// he: 'לכלול בסה״כ'
	String get includeInTotal => 'לכלול בסה״כ';

	/// he: 'לא נכלל בסה״כ'
	String get excluded => 'לא נכלל בסה״כ';

	/// he: 'היום'
	String get today => 'היום';

	/// he: 'החודש'
	String get thisMonth => 'החודש';

	/// he: 'קוט״ש'
	String get kwh => 'קוט״ש';

	/// he: 'אין מכשירים שמודדים צריכה'
	String get empty => 'אין מכשירים שמודדים צריכה';

	/// he: 'מכשירים שמדווחים צריכה (קוט״ש) יופיעו כאן.'
	String get emptyHint => 'מכשירים שמדווחים צריכה (קוט״ש) יופיעו כאן.';

	/// he: '$percent% מהבית'
	String share({required Object percent}) => '${percent}% מהבית';

	/// he: 'תקופה קודמת'
	String get previous => 'תקופה קודמת';

	/// he: 'תקופה הבאה'
	String get next => 'תקופה הבאה';
}

// Path: connection.errors
class Translations$connection$errors$he {
	Translations$connection$errors$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'יש למלא כתובת וטוקן'
	String get notConfigured => 'יש למלא כתובת וטוקן';

	/// he: 'השרת לא ענה באף אחת מהכתובות'
	String get unreachable => 'השרת לא ענה באף אחת מהכתובות';

	/// he: 'הטוקן לא תקין או שפג תוקפו'
	String get unauthorized => 'הטוקן לא תקין או שפג תוקפו';

	/// he: 'החיבור נכשל: $message'
	String generic({required Object message}) => 'החיבור נכשל: ${message}';

	/// he: 'שם משתמש או סיסמה שגויים'
	String get badLogin => 'שם משתמש או סיסמה שגויים';

	/// he: 'הקוד שגוי, נסה שוב'
	String get badCode => 'הקוד שגוי, נסה שוב';

	/// he: 'ה-Access ID או ה-Access Secret שגויים, או שנבחר מרכז נתונים אחר מזה של הפרויקט'
	String get tuyaKeys => 'ה-Access ID או ה-Access Secret שגויים, או שנבחר מרכז נתונים אחר מזה של הפרויקט';

	/// he: 'החיבור ל-Tuya הצליח, אבל לא נמצאו מכשירים. ודא שקישרת את חשבון Smart Life לפרויקט (שלב 4), ושהפרויקט באותו מרכז נתונים כמו החשבון.'
	String get tuyaNoDevices => 'החיבור ל-Tuya הצליח, אבל לא נמצאו מכשירים. ודא שקישרת את חשבון Smart Life לפרויקט (שלב 4), ושהפרויקט באותו מרכז נתונים כמו החשבון.';

	/// he: 'לפרויקט ב-Tuya חסרה הרשאה, או שתקופת הניסיון של IoT Core הסתיימה. בדוק ב-Cloud Services שה-IoT Core פעיל, והארך אם צריך.'
	String get tuyaPermission => 'לפרויקט ב-Tuya חסרה הרשאה, או שתקופת הניסיון של IoT Core הסתיימה. בדוק ב-Cloud Services שה-IoT Core פעיל, והארך אם צריך.';

	/// he: 'Tuya החזירה שגיאה: $message'
	String tuyaGeneric({required Object message}) => 'Tuya החזירה שגיאה: ${message}';

	/// he: 'אין חיבור לענן של Tuya. בדוק את החיבור לאינטרנט.'
	String get tuyaUnreachable => 'אין חיבור לענן של Tuya. בדוק את החיבור לאינטרנט.';
}

// Path: connection.tuya
class Translations$connection$tuya$he {
	Translations$connection$tuya$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'Smart Life בלי שרת'
	String get title => 'Smart Life בלי שרת';

	/// he: 'הגדרה חד-פעמית של כ-10 דקות. את שלב הקישור עושים מול מסך מחשב, ואחר כך הכול עובד מהטלפון.'
	String get subtitle => 'הגדרה חד-פעמית של כ-10 דקות. את שלב הקישור עושים מול מסך מחשב, ואחר כך הכול עובד מהטלפון.';

	List<String> get steps => [
		'במחשב, היכנס ל-platform.tuya.com והירשם בחינם. זה חשבון מפתח נפרד מ-Smart Life.',
		'Cloud ← Development ← Create Cloud Project. שם: easyRemote. Industry: Smart Home. Development Method: Smart Home. Data Center: המרכז של חשבון ה-Smart Life שלך (בישראל בדרך כלל Central Europe). אשר את שירותי ה-API שמוצעים.',
		'בלשונית Overview של הפרויקט מופיעים Access ID ו-Access Secret. שלח אותם לעצמך (למשל בהודעה) כדי להדביק כאן.',
		'לשונית Devices ← Link App Account (לא Link My App) ← Add App Account ← Tuya App Account Authorization: יופיע קוד QR. בטלפון, באפליקציית Smart Life: \'אני\' ← סמל הסריקה בפינה העליונה ← סרוק ← אשר. המכשירים יופיעו אחר כך תחת All Devices.',
		'באותו חלון, ליד Device Management Method לחץ Modify, ושנה את הרשאת המכשירים מ-Read (קריאה בלבד) להרשאת שליטה (Control). אחרת האפליקציה תראה את המכשירים ולא תוכל להפעיל אותם.',
		'יש לך מזגן שנשלט דרך שלט IR חכם (במוצר כתוב 空调)? בלשונית Service API ← Go to Authorize, הוסף את IR Control Hub Open Service.',
		'כדי ליצור תרחישים וטיימרים מהאפליקציה: בלשונית Service API ← Go to Authorize, ודא שמופיע שירות ה-Scene (Scene Linkage). התרחישים רצים בענן של Tuya, גם כשהטלפון כבוי, ומופיעים גם באפליקציית Smart Life.',
		'בחר כאן את מרכז הנתונים, הדבק את שני המפתחות ולחץ התחברות.',
	];

	/// he: 'פתח את Tuya IoT Platform'
	String get openPlatform => 'פתח את Tuya IoT Platform';

	/// he: 'Access ID'
	String get accessId => 'Access ID';

	/// he: 'Access Secret'
	String get accessSecret => 'Access Secret';

	/// he: 'מרכז נתונים'
	String get dataCenter => 'מרכז נתונים';

	late final Translations$connection$tuya$regions$he regions = Translations$connection$tuya$regions$he.internal(_root);

	/// he: 'בלי שרת אפשר לשלוט במכשירים, ליצור תרחישים וטיימרים (רצים בענן של Tuya, גם כשהטלפון כבוי), להשתמש בווידג'טים, להפעיל טיימר כיבוי לבוילר ולשלוט במזגנים דרך שלט IR. היסטוריה וייבוא מכשירים דורשים Home Assistant. מזגנים שנשלטים דרך IR לא נכללים בתרחישים ובטיימרים.'
	String get limits => 'בלי שרת אפשר לשלוט במכשירים, ליצור תרחישים וטיימרים (רצים בענן של Tuya, גם כשהטלפון כבוי), להשתמש בווידג\'טים, להפעיל טיימר כיבוי לבוילר ולשלוט במזגנים דרך שלט IR. היסטוריה וייבוא מכשירים דורשים Home Assistant. מזגנים שנשלטים דרך IR לא נכללים בתרחישים ובטיימרים.';

	/// he: 'הגישה החינמית של Tuya (IoT Core) היא גרסת ניסיון שצריך להאריך מדי כמה חודשים, בלי תשלום: Cloud ← Cloud Services ← IoT Core ← Extend Trial Period.'
	String get renew => 'הגישה החינמית של Tuya (IoT Core) היא גרסת ניסיון שצריך להאריך מדי כמה חודשים, בלי תשלום: Cloud ← Cloud Services ← IoT Core ← Extend Trial Period.';
}

// Path: device.kinds
class Translations$device$kinds$he {
	Translations$device$kinds$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'בוילר'
	String get boiler => 'בוילר';

	/// he: 'מזגן'
	String get climate => 'מזגן';

	/// he: 'תאורה'
	String get light => 'תאורה';

	/// he: 'תריס'
	String get cover => 'תריס';

	/// he: 'מאוורר'
	String get fan => 'מאוורר';

	/// he: 'שקע'
	String get plug => 'שקע';

	/// he: 'מפסק'
	String get switcher => 'מפסק';

	/// he: 'שלט IR'
	String get irHub => 'שלט IR';

	/// he: 'חיישן'
	String get sensor => 'חיישן';

	/// he: 'מכשיר'
	String get generic => 'מכשיר';
}

// Path: climate.modes
class Translations$climate$modes$he {
	Translations$climate$modes$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'חימום'
	String get heat => 'חימום';

	/// he: 'קירור'
	String get cool => 'קירור';

	/// he: 'אוטומטי'
	String get auto => 'אוטומטי';

	/// he: 'חימום/קירור'
	String get heat_cool => 'חימום/קירור';

	/// he: 'ייבוש'
	String get dry => 'ייבוש';

	/// he: 'מאוורר'
	String get fan_only => 'מאוורר';

	/// he: 'כבוי'
	String get off => 'כבוי';
}

// Path: climate.fanModes
class Translations$climate$fanModes$he {
	Translations$climate$fanModes$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'אוטומטי'
	String get auto => 'אוטומטי';

	/// he: 'נמוכה'
	String get low => 'נמוכה';

	/// he: 'בינונית'
	String get medium => 'בינונית';

	/// he: 'גבוהה'
	String get high => 'גבוהה';

	/// he: 'טורבו'
	String get turbo => 'טורבו';

	/// he: 'שקטה'
	String get quiet => 'שקטה';

	/// he: 'רמה $n'
	String level({required Object n}) => 'רמה ${n}';
}

// Path: scenes.types
class Translations$scenes$types$he {
	Translations$scenes$types$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'הדלקה'
	String get turnOn => 'הדלקה';

	/// he: 'כיבוי'
	String get turnOff => 'כיבוי';

	/// he: 'הגדרת מזגן'
	String get setClimate => 'הגדרת מזגן';

	/// he: 'הגדרת תאורה'
	String get setLight => 'הגדרת תאורה';

	/// he: 'פתיחת תריס'
	String get setCover => 'פתיחת תריס';

	/// he: 'הדלקה לזמן קצוב'
	String get onForDuration => 'הדלקה לזמן קצוב';
}

// Path: scenes.summary
class Translations$scenes$summary$he {
	Translations$scenes$summary$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: '$mode · $temp°'
	String climate({required Object mode, required Object temp}) => '${mode} · ${temp}°';

	/// he: 'ל-$n דקות'
	String duration({required Object n}) => 'ל-${n} דקות';

	/// he: '$n% בהירות'
	String brightness({required Object n}) => '${n}% בהירות';

	/// he: '$n% פתוח'
	String position({required Object n}) => '${n}% פתוח';
}

// Path: deviceImport.sources
class Translations$deviceImport$sources$he {
	Translations$deviceImport$sources$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'Tuya / Smart Life'
	String get tuya => 'Tuya / Smart Life';

	/// he: 'כל המכשירים בחשבון Smart Life או Tuya, בבת אחת'
	String get tuyaHint => 'כל המכשירים בחשבון Smart Life או Tuya, בבת אחת';

	/// he: 'Google Home'
	String get googleHome => 'Google Home';

	/// he: 'שיתוף מכשיר Matter. המכשיר נשאר גם ב-Google Home'
	String get googleHomeHint => 'שיתוף מכשיר Matter. המכשיר נשאר גם ב-Google Home';

	/// he: 'Apple Home · Matter'
	String get appleHomeMatter => 'Apple Home · Matter';

	/// he: 'שיתוף מכשיר Matter מאפליקציית הבית'
	String get appleHomeMatterHint => 'שיתוף מכשיר Matter מאפליקציית הבית';

	/// he: 'Apple Home · HomeKit'
	String get appleHomeKit => 'Apple Home · HomeKit';

	/// he: 'מכשיר HomeKit רגיל (לא Matter)'
	String get appleHomeKitHint => 'מכשיר HomeKit רגיל (לא Matter)';
}

// Path: deviceImport.steps
class Translations$deviceImport$steps$he {
	Translations$deviceImport$steps$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	List<String> get tuya => [
		'באפליקציית Smart Life: אני ← הגדרות (⚙) ← חשבון ואבטחה ← User Code',
		'הדבק כאן את הקוד והמשך',
		'סרוק את קוד ה-QR עם Smart Life (כפתור הסריקה בפינה). אם הקוד מוצג על אותו טלפון: צלם מסך ובחר אותו מהאלבום בתוך מסך הסריקה',
		'אשר באפליקציה וחזור לכאן ללחוץ המשך',
	];
	List<String> get googleHome => [
		'באפליקציית Google Home: בחר את המכשיר ← הגדרות (⚙)',
		'אפליקציות ושירותי Matter מקושרים ← קישור אפליקציה או שירות',
		'בחר \'שימוש בקוד צימוד\' והעתק את הקוד',
		'הדבק כאן את הקוד',
	];
	List<String> get appleHomeMatter => [
		'באפליקציית הבית: לחיצה ארוכה על המכשיר ← הגדרות',
		'\'הפעל מצב צימוד\' והעתק את קוד ההגדרה',
		'הדבק כאן את הקוד',
	];
	List<String> get appleHomeKit => [
		'הסר את המכשיר מאפליקציית הבית (מכשיר HomeKit מתחבר לבקר אחד בלבד)',
		'בחר כאן את המכשיר ש-Home Assistant גילה ברשת',
		'הזן את קוד ההגדרה בן 8 הספרות שמודפס על המכשיר',
	];
}

// Path: deviceImport.fields
class Translations$deviceImport$fields$he {
	Translations$deviceImport$fields$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'User Code'
	String get user_code => 'User Code';

	/// he: 'קוד הגדרה'
	String get pairing_code => 'קוד הגדרה';

	/// he: 'מכשיר'
	String get device => 'מכשיר';
}

// Path: deviceImport.errors
class Translations$deviceImport$errors$he {
	Translations$deviceImport$errors$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'ההתחברות עוד לא אושרה. סרוק את הקוד ואשר באפליקציה, ואז נסה שוב'
	String get login_error => 'ההתחברות עוד לא אושרה. סרוק את הקוד ואשר באפליקציה, ואז נסה שוב';

	/// he: 'פרטי ההתחברות שגויים'
	String get invalid_auth => 'פרטי ההתחברות שגויים';

	/// he: 'השרת לא הצליח להתחבר לשירות'
	String get cannot_connect => 'השרת לא הצליח להתחבר לשירות';

	/// he: 'קוד שגוי'
	String get authentication_error => 'קוד שגוי';

	/// he: 'שגיאה: $code'
	String generic({required Object code}) => 'שגיאה: ${code}';
}

// Path: deviceImport.aborts
class Translations$deviceImport$aborts$he {
	Translations$deviceImport$aborts$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'החשבון או המכשיר כבר מחוברים ל-Home Assistant'
	String get already_configured => 'החשבון או המכשיר כבר מחוברים ל-Home Assistant';

	/// he: 'הגדרה כזו כבר פתוחה בשרת. סיים או בטל אותה בממשק של Home Assistant'
	String get already_in_progress => 'הגדרה כזו כבר פתוחה בשרת. סיים או בטל אותה בממשק של Home Assistant';

	/// he: 'לא נמצאו מכשירים ברשת'
	String get no_devices => 'לא נמצאו מכשירים ברשת';

	/// he: 'האינטגרציה לא זמינה בשרת'
	String get integration_missing => 'האינטגרציה לא זמינה בשרת';

	/// he: 'ההגדרה נעצרה: $reason'
	String generic({required Object reason}) => 'ההגדרה נעצרה: ${reason}';
}

// Path: energy.periods
class Translations$energy$periods$he {
	Translations$energy$periods$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'יום'
	String get day => 'יום';

	/// he: 'שבוע'
	String get week => 'שבוע';

	/// he: 'חודש'
	String get month => 'חודש';

	/// he: 'שנה'
	String get year => 'שנה';
}

// Path: connection.tuya.regions
class Translations$connection$tuya$regions$he {
	Translations$connection$tuya$regions$he.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// he: 'Central Europe (אירופה, ישראל)'
	String get centralEurope => 'Central Europe (אירופה, ישראל)';

	/// he: 'Western Europe'
	String get westernEurope => 'Western Europe';

	/// he: 'Western America'
	String get westernAmerica => 'Western America';

	/// he: 'Eastern America'
	String get easternAmerica => 'Eastern America';

	/// he: 'India'
	String get india => 'India';

	/// he: 'Singapore'
	String get singapore => 'Singapore';

	/// he: 'China'
	String get china => 'China';
}

/// The flat map containing all translations for locale <he>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'app.name' => 'easyRemote',
			'nav.home' => 'בית',
			'nav.scenes' => 'פעולות חכמות',
			'nav.widgets' => 'ווידג\'טים',
			'nav.settings' => 'הגדרות',
			'common.save' => 'שמירה',
			'common.cancel' => 'ביטול',
			'common.delete' => 'מחיקה',
			'common.add' => 'הוספה',
			'common.done' => 'סיום',
			'common.edit' => 'עריכה',
			'common.retry' => 'נסה שוב',
			'common.close' => 'סגירה',
			'common.search' => 'חיפוש',
			'common.on' => 'פועל',
			'common.off' => 'כבוי',
			'common.unavailable' => 'לא זמין',
			'common.minutesShort' => ({required Object n}) => '${n} ד׳',
			'common.error' => ({required Object message}) => 'משהו השתבש: ${message}',
			'common.none' => 'ללא',
			'common.next' => 'הבא',
			'common.back' => 'חזרה',
			'common.open' => 'פתיחה',
			'connection.title' => 'חיבור ל-Home Assistant',
			'connection.subtitle' => 'השרת שלך, הבית שלך. בלי ענן, בלי פרסומות.',
			'connection.remoteUrl' => 'כתובת מרוחקת (רשות)',
			'connection.remoteHint' => 'https://home.tailnet.ts.net',
			'connection.token' => 'Long-Lived Access Token',
			'connection.tokenHint' => 'פרופיל ← אבטחה ← צור טוקן',
			'connection.connect' => 'התחברות',
			'connection.testing' => 'בודק חיבור…',
			'connection.connectedLocal' => 'מחובר · מקומי',
			'connection.connectedRemote' => 'מחובר · מרחוק',
			'connection.connecting' => 'מתחבר…',
			'connection.offline' => 'לא מחובר',
			'connection.authFailed' => 'הטוקן נדחה',
			'connection.errors.notConfigured' => 'יש למלא כתובת וטוקן',
			'connection.errors.unreachable' => 'השרת לא ענה באף אחת מהכתובות',
			'connection.errors.unauthorized' => 'הטוקן לא תקין או שפג תוקפו',
			'connection.errors.generic' => ({required Object message}) => 'החיבור נכשל: ${message}',
			'connection.errors.badLogin' => 'שם משתמש או סיסמה שגויים',
			'connection.errors.badCode' => 'הקוד שגוי, נסה שוב',
			'connection.errors.tuyaKeys' => 'ה-Access ID או ה-Access Secret שגויים, או שנבחר מרכז נתונים אחר מזה של הפרויקט',
			'connection.errors.tuyaNoDevices' => 'החיבור ל-Tuya הצליח, אבל לא נמצאו מכשירים. ודא שקישרת את חשבון Smart Life לפרויקט (שלב 4), ושהפרויקט באותו מרכז נתונים כמו החשבון.',
			'connection.errors.tuyaPermission' => 'לפרויקט ב-Tuya חסרה הרשאה, או שתקופת הניסיון של IoT Core הסתיימה. בדוק ב-Cloud Services שה-IoT Core פעיל, והארך אם צריך.',
			'connection.errors.tuyaGeneric' => ({required Object message}) => 'Tuya החזירה שגיאה: ${message}',
			'connection.errors.tuyaUnreachable' => 'אין חיבור לענן של Tuya. בדוק את החיבור לאינטרנט.',
			'connection.intro' => 'מה צריך: Home Assistant שפועל בבית, והטלפון מחובר לאותה רשת Wi-Fi.',
			'connection.help' => 'איך מוצאים את זה?',
			'connection.remoteHelpTitle' => 'הכתובת המרוחקת (רשות)',
			'connection.remoteHelp.0' => 'צריך אותה רק כדי לשלוט בבית כשאתה מחוץ לבית. אפשר להשאיר ריק ולהוסיף אחר כך.',
			'connection.remoteHelp.1' => 'Tailscale: הכתובת של השרת ב-Tailscale, למשל http://100.64.0.5:8123 או https://homeassistant.tailnet-name.ts.net',
			'connection.remoteHelp.2' => 'Cloudflare Tunnel: הדומיין שהגדרת, למשל https://home.example.com',
			'connection.remoteHelp.3' => 'Nabu Casa (Home Assistant Cloud): הגדרות ← Home Assistant Cloud ← שליטה מרחוק, הכתובת שמסתיימת ב-ui.nabu.casa',
			'connection.remoteHelp.4' => 'האפליקציה תמיד מנסה קודם את הכתובת המקומית, ועוברת למרוחקת רק כשהמקומית לא עונה.',
			'connection.searching' => 'מחפש את Home Assistant ברשת הביתית…',
			'connection.chooseServer' => 'נמצא אצלך בבית',
			'connection.notFound' => 'לא מצאנו את Home Assistant ברשת. ודא שהטלפון מחובר ל-Wi-Fi של הבית, או הזן את הכתובת.',
			'connection.searchAgain' => 'חפש שוב',
			'connection.manualEntry' => 'הזנת כתובת ידנית',
			'connection.serverAddress' => 'כתובת השרת',
			'connection.signInTitle' => 'החשבון שלך ב-Home Assistant',
			'connection.signInHint' => 'אותו שם משתמש וסיסמה שאתה נכנס איתם ל-Home Assistant. הסיסמה לא נשמרת: האפליקציה יוצרת לעצמה מפתח גישה ושומרת רק אותו.',
			'connection.username' => 'שם משתמש',
			'connection.password' => 'סיסמה',
			'connection.change' => 'החלפה',
			'connection.codeTitle' => 'אימות דו-שלבי',
			'connection.codeHint' => 'הזן את הקוד מאפליקציית האימות',
			'connection.code' => 'קוד',
			'connection.verify' => 'אימות',
			'connection.signingIn' => 'מתחבר…',
			'connection.haveToken' => 'יש לי כבר טוקן',
			'connection.tokenGuideTitle' => 'התחברות עם טוקן',
			'connection.tokenGuideSubtitle' => 'ארבעה צעדים, פחות מדקה.',
			'connection.tokenSteps.0' => 'לחץ על \'פתח את דף האבטחה\'. ייפתח דף המשתמש שלך ב-Home Assistant (אם צריך, התחבר).',
			'connection.tokenSteps.1' => 'גלול לתחתית הדף, ל\'אסימוני גישה ארוכי טווח\', ולחץ \'צור אסימון\'.',
			'connection.tokenSteps.2' => 'תן שם, למשל easyRemote, ולחץ אישור. העתק את הקוד שמופיע: הוא מוצג פעם אחת בלבד.',
			'connection.tokenSteps.3' => 'חזור לכאן. הקוד יודבק אוטומטית, ואם לא, לחץ \'הדבק\'.',
			'connection.openSecurity' => 'פתח את דף האבטחה',
			'connection.paste' => 'הדבק',
			'connection.tokenPasted' => 'הטוקן הודבק מהלוח',
			'connection.advanced' => 'מתקדם',
			'connection.remoteAuto' => 'בהתחברות עם שם משתמש, הכתובת המרוחקת (Nabu Casa או דומיין שהוגדר ב-Home Assistant) מתמלאת לבד.',
			'connection.localUrl' => 'כתובת מקומית',
			'connection.connectedCloud' => 'מחובר · Smart Life',
			'connection.noServer' => 'אין לי Home Assistant',
			'connection.noServerHint' => 'התחברות ישירה לחשבון Smart Life, דרך הענן של Tuya',
			'connection.tuya.title' => 'Smart Life בלי שרת',
			'connection.tuya.subtitle' => 'הגדרה חד-פעמית של כ-10 דקות. את שלב הקישור עושים מול מסך מחשב, ואחר כך הכול עובד מהטלפון.',
			'connection.tuya.steps.0' => 'במחשב, היכנס ל-platform.tuya.com והירשם בחינם. זה חשבון מפתח נפרד מ-Smart Life.',
			'connection.tuya.steps.1' => 'Cloud ← Development ← Create Cloud Project. שם: easyRemote. Industry: Smart Home. Development Method: Smart Home. Data Center: המרכז של חשבון ה-Smart Life שלך (בישראל בדרך כלל Central Europe). אשר את שירותי ה-API שמוצעים.',
			'connection.tuya.steps.2' => 'בלשונית Overview של הפרויקט מופיעים Access ID ו-Access Secret. שלח אותם לעצמך (למשל בהודעה) כדי להדביק כאן.',
			'connection.tuya.steps.3' => 'לשונית Devices ← Link App Account (לא Link My App) ← Add App Account ← Tuya App Account Authorization: יופיע קוד QR. בטלפון, באפליקציית Smart Life: \'אני\' ← סמל הסריקה בפינה העליונה ← סרוק ← אשר. המכשירים יופיעו אחר כך תחת All Devices.',
			'connection.tuya.steps.4' => 'באותו חלון, ליד Device Management Method לחץ Modify, ושנה את הרשאת המכשירים מ-Read (קריאה בלבד) להרשאת שליטה (Control). אחרת האפליקציה תראה את המכשירים ולא תוכל להפעיל אותם.',
			'connection.tuya.steps.5' => 'יש לך מזגן שנשלט דרך שלט IR חכם (במוצר כתוב 空调)? בלשונית Service API ← Go to Authorize, הוסף את IR Control Hub Open Service.',
			'connection.tuya.steps.6' => 'כדי ליצור תרחישים וטיימרים מהאפליקציה: בלשונית Service API ← Go to Authorize, ודא שמופיע שירות ה-Scene (Scene Linkage). התרחישים רצים בענן של Tuya, גם כשהטלפון כבוי, ומופיעים גם באפליקציית Smart Life.',
			'connection.tuya.steps.7' => 'בחר כאן את מרכז הנתונים, הדבק את שני המפתחות ולחץ התחברות.',
			'connection.tuya.openPlatform' => 'פתח את Tuya IoT Platform',
			'connection.tuya.accessId' => 'Access ID',
			'connection.tuya.accessSecret' => 'Access Secret',
			'connection.tuya.dataCenter' => 'מרכז נתונים',
			'connection.tuya.regions.centralEurope' => 'Central Europe (אירופה, ישראל)',
			'connection.tuya.regions.westernEurope' => 'Western Europe',
			'connection.tuya.regions.westernAmerica' => 'Western America',
			'connection.tuya.regions.easternAmerica' => 'Eastern America',
			'connection.tuya.regions.india' => 'India',
			'connection.tuya.regions.singapore' => 'Singapore',
			'connection.tuya.regions.china' => 'China',
			'connection.tuya.limits' => 'בלי שרת אפשר לשלוט במכשירים, ליצור תרחישים וטיימרים (רצים בענן של Tuya, גם כשהטלפון כבוי), להשתמש בווידג\'טים, להפעיל טיימר כיבוי לבוילר ולשלוט במזגנים דרך שלט IR. היסטוריה וייבוא מכשירים דורשים Home Assistant. מזגנים שנשלטים דרך IR לא נכללים בתרחישים ובטיימרים.',
			'connection.tuya.renew' => 'הגישה החינמית של Tuya (IoT Core) היא גרסת ניסיון שצריך להאריך מדי כמה חודשים, בלי תשלום: Cloud ← Cloud Services ← IoT Core ← Extend Trial Period.',
			'dashboard.title' => 'הבית שלי',
			'dashboard.favorites' => 'מועדפים',
			'dashboard.addRoom' => 'חדר חדש',
			'dashboard.roomName' => 'שם החדר',
			'dashboard.renameRoom' => 'שינוי שם',
			'dashboard.deleteRoom' => 'מחיקת החדר',
			'dashboard.empty' => 'עוד אין כאן מכשירים',
			'dashboard.emptyHint' => 'הוסף קיצור למכשיר או כרטיס שלט IR',
			'dashboard.addCard' => 'הוספת כרטיס',
			'dashboard.directCard' => 'קיצור ישיר',
			'dashboard.directCardHint' => 'הקשה פותחת את המכשיר מיד',
			'dashboard.hubCard' => 'כרטיס שלט IR',
			'dashboard.hubCardHint' => 'מקבץ את כל המכשירים שהשלט שולט בהם',
			'dashboard.pickDevice' => 'בחירת מכשיר',
			'dashboard.pickHub' => 'בחירת שלט IR',
			'dashboard.pickRoom' => 'לאיזה חדר?',
			'dashboard.devicesCount' => ({required Object n}) => '${n} מכשירים',
			'dashboard.removeCard' => 'הסרה מהמסך',
			'dashboard.editHint' => 'גרור כדי לסדר · הקש × כדי להסיר',
			'hub.children' => 'מכשירים בשלט',
			'hub.noChildren' => 'עוד לא שויכו מכשירים לשלט הזה',
			'hub.addDevice' => 'הוספת מכשיר',
			'hub.linkExisting' => 'שיוך מכשיר קיים',
			'hub.linkExistingHint' => 'מזגן SmartIR, טלוויזיה, מאוורר…',
			'hub.zigbeePair' => 'צימוד Zigbee',
			'hub.zigbeePairHint' => 'פותח את zigbee2mqtt לצימוד ל-4 דקות',
			'hub.zigbeeStarted' => 'מצב צימוד פעיל ל-4 דקות',
			'hub.matterPair' => 'הוספת מכשיר Matter',
			'hub.matterPairHint' => 'הזן את קוד הצימוד מהמכשיר',
			'hub.matterCode' => 'קוד Matter',
			'hub.matterStarted' => 'הצימוד נשלח לשרת',
			'hub.unlink' => 'הסרת שיוך',
			'device.timer' => 'טיימר',
			'device.settings' => 'הגדרות',
			'device.lastChanged' => ({required Object time}) => 'שונה לאחרונה ${time}',
			'device.kinds.boiler' => 'בוילר',
			'device.kinds.climate' => 'מזגן',
			'device.kinds.light' => 'תאורה',
			'device.kinds.cover' => 'תריס',
			'device.kinds.fan' => 'מאוורר',
			'device.kinds.plug' => 'שקע',
			'device.kinds.switcher' => 'מפסק',
			'device.kinds.irHub' => 'שלט IR',
			'device.kinds.sensor' => 'חיישן',
			'device.kinds.generic' => 'מכשיר',
			'device.displayAs' => 'תצוגה כ…',
			'boiler.remaining' => 'נותרו',
			'boiler.off' => 'כבוי',
			'boiler.running' => 'פועל',
			'boiler.onNoTimer' => 'פועל ללא טיימר',
			'boiler.current' => 'זרם',
			'boiler.power' => 'הספק',
			'boiler.stop' => 'כיבוי',
			'boiler.turnOn' => 'הדלקה',
			'boiler.linkSensors' => 'חיישני צריכה',
			'boiler.currentSensor' => 'חיישן זרם (A)',
			'boiler.powerSensor' => 'חיישן הספק (W)',
			'boiler.history' => 'היסטוריה',
			'boiler.historyEmpty' => 'אין פעילות ב-24 השעות האחרונות',
			'boiler.historyOn' => ({required Object duration}) => 'פעל ${duration}',
			'boiler.schedules' => 'תזמונים',
			'boiler.energySensor' => 'חיישן צריכה (kWh)',
			'climate.target' => 'טמפרטורה רצויה',
			'climate.current' => ({required Object value}) => 'בחדר עכשיו ${value}°',
			'climate.mode' => 'מצב',
			'climate.fan' => 'מהירות מאוורר',
			'climate.swing' => 'נדנוד',
			'climate.preset' => 'פריסט',
			'climate.modes.heat' => 'חימום',
			'climate.modes.cool' => 'קירור',
			'climate.modes.auto' => 'אוטומטי',
			'climate.modes.heat_cool' => 'חימום/קירור',
			'climate.modes.dry' => 'ייבוש',
			'climate.modes.fan_only' => 'מאוורר',
			'climate.modes.off' => 'כבוי',
			'climate.fanModes.auto' => 'אוטומטי',
			'climate.fanModes.low' => 'נמוכה',
			'climate.fanModes.medium' => 'בינונית',
			'climate.fanModes.high' => 'גבוהה',
			'climate.fanModes.turbo' => 'טורבו',
			'climate.fanModes.quiet' => 'שקטה',
			'climate.fanModes.level' => ({required Object n}) => 'רמה ${n}',
			'light.brightness' => 'בהירות',
			'light.colorTemp' => 'גוון לבן',
			'light.warm' => 'חם',
			'light.cold' => 'קר',
			'cover.open' => 'פתיחה',
			'cover.close' => 'סגירה',
			'cover.stop' => 'עצירה',
			'cover.position' => 'מיקום',
			'cover.opened' => 'פתוח',
			'cover.closed' => 'סגור',
			'cover.percentOpen' => ({required Object n}) => '${n}% פתוח',
			'timers.title' => 'טיימר ותזמון',
			'timers.existing' => 'טיימרים פעילים',
			'timers.none' => 'אין טיימרים למכשיר הזה',
			'timers.modeOn' => 'מתי להדליק',
			'timers.modeOff' => 'מתי לכבות',
			'timers.modeWindow' => 'הדלקה וכיבוי',
			'timers.at' => 'בשעה',
			'timers.startAt' => 'הדלקה ב-',
			'timers.endAt' => 'כיבוי ב-',
			'timers.clock' => 'שעה',
			'timers.countdown' => 'בעוד…',
			'timers.useDuration' => 'לפי משך',
			'timers.useEndTime' => 'לפי שעת סיום',
			'timers.duration' => 'משך',
			'timers.once' => 'פעם אחת',
			'timers.repeat' => 'חוזר',
			'timers.everyDay' => 'כל יום',
			'timers.create' => 'יצירת טיימר',
			'timers.created' => 'הטיימר נשמר בשרת',
			'timers.summaryOn' => ({required Object time}) => 'הדלקה ב-${time}',
			'timers.summaryOff' => ({required Object time}) => 'כיבוי ב-${time}',
			'timers.summaryWindow' => ({required Object start, required Object end}) => '${start} – ${end}',
			'timers.onceOn' => ({required Object date}) => 'פעם אחת · ${date}',
			'timers.inMinutes' => ({required Object n}) => 'בעוד ${n} דקות',
			'timers.inHours' => ({required Object h, required Object m}) => 'בעוד ${h}:${m} שעות',
			'timers.pageTitle' => 'טיימרים',
			'timers.pageSubtitle' => 'כל הטיימרים בבית, מכל המכשירים',
			'timers.running' => 'רצים עכשיו',
			'timers.scheduled' => 'מתוזמנים',
			'timers.emptyAll' => 'אין טיימרים פעילים',
			'timers.emptyAllHint' => 'אפשר לקבוע טיימר במסך של כל מכשיר',
			'timers.endsIn' => ({required Object time}) => 'נכבה בעוד ${time}',
			'timers.stop' => 'עצור',
			'timers.onPhone' => 'מהטלפון',
			'weekdays.k1' => 'ב׳',
			'weekdays.k2' => 'ג׳',
			'weekdays.k3' => 'ד׳',
			'weekdays.k4' => 'ה׳',
			'weekdays.k5' => 'ו׳',
			'weekdays.k6' => 'ש׳',
			'weekdays.k7' => 'א׳',
			'scenes.title' => 'פעולות חכמות',
			'scenes.empty' => 'עוד אין פעולות חכמות',
			'scenes.emptyHint' => 'למשל: בבוקר להדליק אור, לחמם את הסלון ולהפעיל בוילר לשעה',
			'scenes.create' => 'פעולה חדשה',
			'scenes.edit' => 'עריכת פעולה',
			'scenes.name' => 'שם הפעולה',
			'scenes.nameHint' => 'בוקר טוב',
			'scenes.trigger' => 'מתי',
			'scenes.manual' => 'ידני בלבד',
			'scenes.atTime' => 'בשעה קבועה',
			'scenes.actions' => 'מה לעשות',
			'scenes.addAction' => 'הוספת פעולה',
			'scenes.noActions' => 'הוסף לפחות פעולה אחת',
			'scenes.run' => 'הפעלה',
			'scenes.ran' => 'הפעולה הופעלה',
			'scenes.saved' => 'נשמר בשרת',
			'scenes.deleteConfirm' => ({required Object name}) => 'למחוק את "${name}"?',
			'scenes.actionsCount' => ({required Object n}) => '${n} פעולות',
			'scenes.manualTrigger' => 'הפעלה ידנית',
			'scenes.types.turnOn' => 'הדלקה',
			'scenes.types.turnOff' => 'כיבוי',
			'scenes.types.setClimate' => 'הגדרת מזגן',
			'scenes.types.setLight' => 'הגדרת תאורה',
			'scenes.types.setCover' => 'פתיחת תריס',
			'scenes.types.onForDuration' => 'הדלקה לזמן קצוב',
			'scenes.pickAction' => ({required Object name}) => 'מה לעשות עם ${name}?',
			'scenes.keepCurrent' => 'ללא שינוי',
			'scenes.summary.climate' => ({required Object mode, required Object temp}) => '${mode} · ${temp}°',
			'scenes.summary.duration' => ({required Object n}) => 'ל-${n} דקות',
			'scenes.summary.brightness' => ({required Object n}) => '${n}% בהירות',
			'scenes.summary.position' => ({required Object n}) => '${n}% פתוח',
			'scenes.fromSmartLife' => 'נוצר באפליקציית Smart Life',
			'widgets.title' => 'ווידג\'טים למסך הבית',
			'widgets.subtitle' => 'הווידג\'טים פועלים ישירות מול השרת, גם כשהאפליקציה סגורה',
			'widgets.list' => 'ווידג\'ט רשימה',
			'widgets.listHint' => 'עד 8 מכשירים · רשימה רגילה או צפופה (2 בשורה)',
			'widgets.grid' => 'ווידג\'ט ריבועים גדולים',
			'widgets.gridHint' => 'עד 6 כרטיסים, 2 בשורה',
			'widgets.single' => 'ווידג\'ט מכשיר בודד',
			'widgets.singleHint' => 'שליטה מלאה בבוילר: טבעת, ספירה לאחור ו-4 קיצורים',
			'widgets.pick' => 'בחירת מכשירים',
			'widgets.pickOne' => 'בחירת מכשיר',
			'widgets.selected' => ({required Object n, required Object max}) => '${n}/${max} נבחרו',
			'widgets.synced' => 'הווידג\'טים עודכנו',
			'widgets.howTo' => 'הוסף את הווידג\'ט מתפריט הווידג\'טים של מסך הבית',
			'widgets.shortcuts' => 'כפתורים מהירים',
			'widgets.shortcutsHint' => 'ווידג\'טים של 1x1 שפועלים ישירות מהטלפון, בלי שרת בבית',
			'widgets.tami4' => 'הרתחת מים · Tami4 Edge',
			'widgets.tami4Hint' => 'כפתור שמתחיל הרתחה בבר',
			'widgets.tami4Token' => 'Refresh token של חשבון Tami4',
			'widgets.tami4TokenNote' => 'הטוקן נשמר במכשיר בלבד ונשלח רק לשרתים של שטראוס. שטראוס מחליפה אותו מדי פעם, והווידג\'ט מתעדכן לבד.',
			'widgets.tv' => 'הדלקת טלוויזיה · LG webOS',
			'widgets.tvHint' => 'Wake-on-LAN ברשת הביתית',
			'widgets.tvMac' => 'כתובת MAC של הטלוויזיה',
			'widgets.tvMacNote' => 'יש להפעיל בטלוויזיה את "הפעלה דרך Wi-Fi", והטלפון צריך להיות על אותה רשת.',
			'widgets.tvMacInvalid' => 'כתובת MAC לא תקינה',
			'widgets.configured' => 'מוגדר',
			'widgets.notConfigured' => 'לא מוגדר',
			'widgets.valueRequired' => 'שדה חובה',
			'settings.title' => 'הגדרות',
			'settings.server' => 'שרת',
			'settings.status' => 'מצב',
			'settings.rooms' => 'חדרים',
			'settings.about' => 'אודות',
			'settings.aboutText' => 'easyRemote — קוד פתוח, בלי פרסומות, בלי ענן. מדבר ישירות עם ה-Home Assistant שלך.',
			'settings.disconnect' => 'התנתקות',
			'settings.editServer' => 'עריכת פרטי שרת',
			'deviceImport.title' => 'ייבוא מכשירים קיימים',
			'deviceImport.button' => 'ייבוא מכשירים',
			'deviceImport.subtitle' => 'הבא את המכשירים שכבר מוגדרים אצלך. הם נכנסים ל-Home Assistant דרך האינטגרציות הרשמיות, ומשם לאפליקציה.',
			'deviceImport.adminNote' => 'נדרש טוקן של משתמש מנהל (Administrator) ב-Home Assistant.',
			'deviceImport.sources.tuya' => 'Tuya / Smart Life',
			'deviceImport.sources.tuyaHint' => 'כל המכשירים בחשבון Smart Life או Tuya, בבת אחת',
			'deviceImport.sources.googleHome' => 'Google Home',
			'deviceImport.sources.googleHomeHint' => 'שיתוף מכשיר Matter. המכשיר נשאר גם ב-Google Home',
			'deviceImport.sources.appleHomeMatter' => 'Apple Home · Matter',
			'deviceImport.sources.appleHomeMatterHint' => 'שיתוף מכשיר Matter מאפליקציית הבית',
			'deviceImport.sources.appleHomeKit' => 'Apple Home · HomeKit',
			'deviceImport.sources.appleHomeKitHint' => 'מכשיר HomeKit רגיל (לא Matter)',
			'deviceImport.steps.tuya.0' => 'באפליקציית Smart Life: אני ← הגדרות (⚙) ← חשבון ואבטחה ← User Code',
			'deviceImport.steps.tuya.1' => 'הדבק כאן את הקוד והמשך',
			'deviceImport.steps.tuya.2' => 'סרוק את קוד ה-QR עם Smart Life (כפתור הסריקה בפינה). אם הקוד מוצג על אותו טלפון: צלם מסך ובחר אותו מהאלבום בתוך מסך הסריקה',
			'deviceImport.steps.tuya.3' => 'אשר באפליקציה וחזור לכאן ללחוץ המשך',
			'deviceImport.steps.googleHome.0' => 'באפליקציית Google Home: בחר את המכשיר ← הגדרות (⚙)',
			'deviceImport.steps.googleHome.1' => 'אפליקציות ושירותי Matter מקושרים ← קישור אפליקציה או שירות',
			'deviceImport.steps.googleHome.2' => 'בחר \'שימוש בקוד צימוד\' והעתק את הקוד',
			'deviceImport.steps.googleHome.3' => 'הדבק כאן את הקוד',
			'deviceImport.steps.appleHomeMatter.0' => 'באפליקציית הבית: לחיצה ארוכה על המכשיר ← הגדרות',
			'deviceImport.steps.appleHomeMatter.1' => '\'הפעל מצב צימוד\' והעתק את קוד ההגדרה',
			'deviceImport.steps.appleHomeMatter.2' => 'הדבק כאן את הקוד',
			'deviceImport.steps.appleHomeKit.0' => 'הסר את המכשיר מאפליקציית הבית (מכשיר HomeKit מתחבר לבקר אחד בלבד)',
			'deviceImport.steps.appleHomeKit.1' => 'בחר כאן את המכשיר ש-Home Assistant גילה ברשת',
			'deviceImport.steps.appleHomeKit.2' => 'הזן את קוד ההגדרה בן 8 הספרות שמודפס על המכשיר',
			'deviceImport.matterCode' => 'קוד צימוד Matter',
			'deviceImport.matterCodeHint' => '1234-567-8901',
			'deviceImport.kContinue' => 'המשך',
			'deviceImport.scanned' => 'סרקתי, המשך',
			'deviceImport.working' => 'מתחבר לשרת…',
			'deviceImport.detecting' => 'ההגדרה הסתיימה. מחפש את המכשירים החדשים…',
			'deviceImport.foundTitle' => ({required Object n}) => 'נמצאו ${n} מכשירים חדשים',
			'deviceImport.noneFound' => 'ההגדרה הסתיימה, אבל עוד לא הופיעו מכשירים חדשים. הם יופיעו ברשימת המכשירים כשהשרת יסיים לטעון אותם.',
			'deviceImport.addToDashboard' => ({required Object room}) => 'הוספה ל"${room}"',
			'deviceImport.added' => 'המכשירים נוספו לדשבורד',
			'deviceImport.fields.user_code' => 'User Code',
			'deviceImport.fields.pairing_code' => 'קוד הגדרה',
			'deviceImport.fields.device' => 'מכשיר',
			'deviceImport.errors.login_error' => 'ההתחברות עוד לא אושרה. סרוק את הקוד ואשר באפליקציה, ואז נסה שוב',
			'deviceImport.errors.invalid_auth' => 'פרטי ההתחברות שגויים',
			'deviceImport.errors.cannot_connect' => 'השרת לא הצליח להתחבר לשירות',
			'deviceImport.errors.authentication_error' => 'קוד שגוי',
			'deviceImport.errors.generic' => ({required Object code}) => 'שגיאה: ${code}',
			'deviceImport.aborts.already_configured' => 'החשבון או המכשיר כבר מחוברים ל-Home Assistant',
			'deviceImport.aborts.already_in_progress' => 'הגדרה כזו כבר פתוחה בשרת. סיים או בטל אותה בממשק של Home Assistant',
			'deviceImport.aborts.no_devices' => 'לא נמצאו מכשירים ברשת',
			'deviceImport.aborts.integration_missing' => 'האינטגרציה לא זמינה בשרת',
			'deviceImport.aborts.generic' => ({required Object reason}) => 'ההגדרה נעצרה: ${reason}',
			'deviceImport.matterMissing' => 'ודא שהאינטגרציה Matter (ו-Matter Server) מותקנת ב-Home Assistant',
			'backend.timerUnsupported' => 'המכשיר הזה לא תומך בטיימר כיבוי דרך Smart Life',
			'backend.smartLife' => 'Smart Life (ענן Tuya)',
			'backend.account' => 'חשבון',
			'backend.irMissing' => 'Tuya לא מאפשרת לשלוט במזגנים כי שירות ה-IR לא מופעל בפרויקט. ב-platform.tuya.com: Cloud ← Cloud Services ← חפש IR Control Hub Open Service ← Subscribe (חינם). אחר כך בפרויקט: Service API ← Go to Authorize ← סמן אותו ← OK. ודא גם שהרשאת המכשירים היא Controllable ולא Read.',
			'backend.irTimerIos' => 'באייפון אי אפשר לתזמן מזגן שנשלט בשלט IR: Tuya לא מריצה טיימר כזה בענן, ואייפון לא מאפשר לאפליקציה לשלוח פקודה בשעה מדויקת ברקע. אפשר ליצור את הטיימר באפליקציית Smart Life.',
			'share.title' => 'שיתוף הבית',
			'share.subtitle' => 'שלח הודעה אחת, ומי שיקבל אותה יראה ויפעיל את הבית בדיוק כמוך.',
			'share.whatTitle' => 'מה עובר בשיתוף',
			'share.what.0' => 'החיבור לבית (Smart Life או Home Assistant)',
			'share.what.1' => 'החדרים והכרטיסים, באותו סדר',
			'share.what.2' => 'סוגי המכשירים וההגדרות שלהם',
			'share.what.3' => 'מה שמוצג בווידג\'טים',
			'share.what.4' => 'תרחישים וטיימרים: משותפים ממילא, כי הם רצים בענן או בשרת',
			'share.warning' => 'ההודעה כוללת את מפתחות הגישה לבית. שלח אותה רק לבני הבית, ואל תפרסם אותה בקבוצות.',
			'share.send' => 'שליחה בהודעה',
			'share.copy' => 'העתקה',
			'share.copied' => 'ההודעה הועתקה',
			'share.updates' => 'שינויים בחדרים ובכרטיסים אחרי השיתוף לא עוברים לבד: שתף שוב כדי לעדכן. מצב המכשירים, התרחישים והטיימרים תמיד מסונכרנים.',
			'share.messageIntro' => 'הזמנה לבית שלי ב-easyRemote:\n1. התקן את easyRemote\n2. העתק את כל ההודעה הזו\n3. פתח את האפליקציה ← \'קיבלתי הזמנה לבית\'',
			'share.joinCta' => 'קיבלתי הזמנה לבית',
			'share.joinCtaHint' => 'מישהו שיתף איתך את הבית שלו',
			'share.joinTitle' => 'הצטרפות לבית',
			'share.joinSubtitle' => 'העתק את כל ההודעה שקיבלת וחזור לכאן: היא תודבק לבד. אפשר גם להדביק ידנית.',
			'share.pasteHint' => 'הדבק כאן את ההודעה',
			'share.join' => 'הצטרפות',
			'share.badCode' => 'לא נמצא קוד הזמנה תקין בהודעה. בקש מהשולח לשלוח שוב.',
			'programs.section' => 'תוכניות קבועות',
			'programs.sectionHint' => 'למשל שבת: אילו מזגנים נדלקים ומתכבים, ובאיזו שעה, כל שבוע',
			'programs.create' => 'תוכנית חדשה',
			'programs.edit' => 'עריכת תוכנית',
			'programs.defaultName' => 'שבת',
			'programs.hint' => 'בחר ימים, ולכל מכשיר שעת הדלקה ושעת כיבוי. התוכנית חוזרת כל שבוע, ואפשר לכבות ולהדליק אותה כולה במתג אחד.',
			'programs.name' => 'שם התוכנית',
			'programs.days' => 'ימים',
			'programs.devices' => 'מכשירים ושעות',
			'programs.noDevices' => 'עוד לא נוספו מכשירים',
			'programs.addDevice' => 'הוספת מכשיר',
			'programs.on' => 'הדלקה',
			'programs.off' => 'כיבוי',
			'programs.overnight' => 'למחרת',
			'programs.save' => 'שמירה',
			'programs.saved' => 'התוכנית נשמרה',
			'programs.incomplete' => 'צריך שם, לפחות יום אחד ולפחות מכשיר אחד',
			'programs.summary' => ({required Object days, required Object n}) => '${days} · ${n} מכשירים',
			'programs.addWindow' => 'הוספת שעות הדלקה וכיבוי',
			'programs.removeDevice' => 'הסרת המכשיר מהתוכנית',
			'programs.pickDevices' => 'בחירת מכשירים',
			'energy.title' => 'צריכת חשמל',
			'energy.settingsSection' => 'חשמל',
			'energy.periods.day' => 'יום',
			'energy.periods.week' => 'שבוע',
			'energy.periods.month' => 'חודש',
			'energy.periods.year' => 'שנה',
			'energy.months.0' => 'ינואר',
			'energy.months.1' => 'פברואר',
			'energy.months.2' => 'מרץ',
			'energy.months.3' => 'אפריל',
			'energy.months.4' => 'מאי',
			'energy.months.5' => 'יוני',
			'energy.months.6' => 'יולי',
			'energy.months.7' => 'אוגוסט',
			'energy.months.8' => 'ספטמבר',
			'energy.months.9' => 'אוקטובר',
			'energy.months.10' => 'נובמבר',
			'energy.months.11' => 'דצמבר',
			'energy.soFar' => 'עד עכשיו',
			'energy.homeTotal' => 'סה״כ הבית',
			'energy.partial' => 'נתונים חלקיים — ל-Smart Life יש כאן רק את השבוע האחרון',
			'energy.noData' => 'אין נתוני צריכה',
			'energy.enableStats' => 'כדי לראות חודשים ושנים, הפעל בפרויקט שלך ב-Tuya IoT Platform את שירות הסטטיסטיקה (Data Statistics) לחשבון הזה.',
			'energy.price' => 'מחיר לקוט״ש',
			'energy.priceValue' => ({required Object value}) => '${value} אג׳',
			'energy.priceUnit' => 'אגורות לקוט״ש, כולל מע״מ',
			'energy.priceHint' => 'התעריף הביתי מתעדכן בינואר וביולי. מ-1.7.2026: ‏63.52 אג׳.',
			'energy.priceInvalid' => 'הזן מחיר באגורות, למשל 63.52',
			'energy.includeInTotal' => 'לכלול בסה״כ',
			'energy.excluded' => 'לא נכלל בסה״כ',
			'energy.today' => 'היום',
			'energy.thisMonth' => 'החודש',
			'energy.kwh' => 'קוט״ש',
			'energy.empty' => 'אין מכשירים שמודדים צריכה',
			'energy.emptyHint' => 'מכשירים שמדווחים צריכה (קוט״ש) יופיעו כאן.',
			'energy.share' => ({required Object percent}) => '${percent}% מהבית',
			'energy.previous' => 'תקופה קודמת',
			'energy.next' => 'תקופה הבאה',
			_ => null,
		};
	}
}
