///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';
import 'strings.g.dart';

// Path: <root>
class TranslationsEn extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsEn({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.en,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <en>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsEn _root = this; // ignore: unused_field

	@override 
	TranslationsEn $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsEn(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$app$en app = _Translations$app$en._(_root);
	@override late final _Translations$nav$en nav = _Translations$nav$en._(_root);
	@override late final _Translations$common$en common = _Translations$common$en._(_root);
	@override late final _Translations$connection$en connection = _Translations$connection$en._(_root);
	@override late final _Translations$dashboard$en dashboard = _Translations$dashboard$en._(_root);
	@override late final _Translations$hub$en hub = _Translations$hub$en._(_root);
	@override late final _Translations$device$en device = _Translations$device$en._(_root);
	@override late final _Translations$boiler$en boiler = _Translations$boiler$en._(_root);
	@override late final _Translations$climate$en climate = _Translations$climate$en._(_root);
	@override late final _Translations$light$en light = _Translations$light$en._(_root);
	@override late final _Translations$cover$en cover = _Translations$cover$en._(_root);
	@override late final _Translations$timers$en timers = _Translations$timers$en._(_root);
	@override late final _Translations$weekdays$en weekdays = _Translations$weekdays$en._(_root);
	@override late final _Translations$scenes$en scenes = _Translations$scenes$en._(_root);
	@override late final _Translations$widgets$en widgets = _Translations$widgets$en._(_root);
	@override late final _Translations$settings$en settings = _Translations$settings$en._(_root);
	@override late final _Translations$deviceImport$en deviceImport = _Translations$deviceImport$en._(_root);
	@override late final _Translations$backend$en backend = _Translations$backend$en._(_root);
	@override late final _Translations$share$en share = _Translations$share$en._(_root);
	@override late final _Translations$programs$en programs = _Translations$programs$en._(_root);
	@override late final _Translations$energy$en energy = _Translations$energy$en._(_root);
}

// Path: app
class _Translations$app$en extends Translations$app$he {
	_Translations$app$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get name => 'easyRemote';
}

// Path: nav
class _Translations$nav$en extends Translations$nav$he {
	_Translations$nav$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get home => 'Home';
	@override String get scenes => 'Smart actions';
	@override String get widgets => 'Widgets';
	@override String get settings => 'Settings';
}

// Path: common
class _Translations$common$en extends Translations$common$he {
	_Translations$common$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get save => 'Save';
	@override String get cancel => 'Cancel';
	@override String get delete => 'Delete';
	@override String get add => 'Add';
	@override String get done => 'Done';
	@override String get edit => 'Edit';
	@override String get retry => 'Retry';
	@override String get close => 'Close';
	@override String get search => 'Search';
	@override String get on => 'On';
	@override String get off => 'Off';
	@override String get unavailable => 'Unavailable';
	@override String minutesShort({required Object n}) => '${n} min';
	@override String error({required Object message}) => 'Something went wrong: ${message}';
	@override String get none => 'None';
	@override String get next => 'Next';
	@override String get back => 'Back';
	@override String get open => 'Open';
}

// Path: connection
class _Translations$connection$en extends Translations$connection$he {
	_Translations$connection$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Connect to Home Assistant';
	@override String get subtitle => 'Your server, your home. No cloud, no ads.';
	@override String get remoteUrl => 'Remote URL (optional)';
	@override String get remoteHint => 'https://home.tailnet.ts.net';
	@override String get token => 'Long-Lived Access Token';
	@override String get tokenHint => 'Profile → Security → Create token';
	@override String get connect => 'Connect';
	@override String get testing => 'Testing connection…';
	@override String get connectedLocal => 'Connected · local';
	@override String get connectedRemote => 'Connected · remote';
	@override String get connecting => 'Connecting…';
	@override String get offline => 'Offline';
	@override String get authFailed => 'Token rejected';
	@override late final _Translations$connection$errors$en errors = _Translations$connection$errors$en._(_root);
	@override String get intro => 'You need: Home Assistant running at home, and this phone on the same Wi-Fi.';
	@override String get help => 'Where do I find this?';
	@override String get remoteHelpTitle => 'Remote URL (optional)';
	@override List<String> get remoteHelp => [
		'Only needed to control the house while you are away. Leave it empty and add it later if you like.',
		'Tailscale: the server\'s Tailscale address, e.g. http://100.64.0.5:8123 or https://homeassistant.tailnet-name.ts.net',
		'Cloudflare Tunnel: the domain you set up, e.g. https://home.example.com',
		'Nabu Casa (Home Assistant Cloud): Settings → Home Assistant Cloud → Remote control, the address ending in ui.nabu.casa',
		'The app always tries the local URL first and uses the remote one only when the local one does not answer.',
	];
	@override String get searching => 'Looking for Home Assistant on your network…';
	@override String get chooseServer => 'Found at your home';
	@override String get notFound => 'Home Assistant wasn\'t found on the network. Make sure the phone is on your home Wi-Fi, or enter the address.';
	@override String get searchAgain => 'Search again';
	@override String get manualEntry => 'Enter an address';
	@override String get serverAddress => 'Server address';
	@override String get signInTitle => 'Your Home Assistant account';
	@override String get signInHint => 'The same username and password you use for Home Assistant. The password is not stored: the app creates its own access token and keeps only that.';
	@override String get username => 'Username';
	@override String get password => 'Password';
	@override String get change => 'Change';
	@override String get codeTitle => 'Two-factor authentication';
	@override String get codeHint => 'Enter the code from your authenticator app';
	@override String get code => 'Code';
	@override String get verify => 'Verify';
	@override String get signingIn => 'Signing in…';
	@override String get haveToken => 'I already have a token';
	@override String get tokenGuideTitle => 'Connect with a token';
	@override String get tokenGuideSubtitle => 'Four steps, under a minute.';
	@override List<String> get tokenSteps => [
		'Tap \'Open the security page\'. Your Home Assistant profile opens (sign in if asked).',
		'Scroll to the bottom, to \'Long-lived access tokens\', and tap \'Create token\'.',
		'Name it, e.g. easyRemote, and confirm. Copy the code shown: it appears only once.',
		'Come back here. The code is pasted automatically; if not, tap \'Paste\'.',
	];
	@override String get openSecurity => 'Open the security page';
	@override String get paste => 'Paste';
	@override String get tokenPasted => 'Token pasted from the clipboard';
	@override String get advanced => 'Advanced';
	@override String get remoteAuto => 'When you sign in with a username, the remote address (Nabu Casa or a domain set in Home Assistant) is filled in for you.';
	@override String get localUrl => 'Local URL';
	@override String get connectedCloud => 'Connected · Smart Life';
	@override String get noServer => 'I don\'t have Home Assistant';
	@override String get noServerHint => 'Connect straight to your Smart Life account, through Tuya\'s cloud';
	@override late final _Translations$connection$tuya$en tuya = _Translations$connection$tuya$en._(_root);
}

// Path: dashboard
class _Translations$dashboard$en extends Translations$dashboard$he {
	_Translations$dashboard$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'My home';
	@override String get favorites => 'Favorites';
	@override String get addRoom => 'New room';
	@override String get roomName => 'Room name';
	@override String get renameRoom => 'Rename';
	@override String get deleteRoom => 'Delete room';
	@override String get empty => 'No devices here yet';
	@override String get emptyHint => 'Add a device shortcut or an IR remote card';
	@override String get addCard => 'Add card';
	@override String get directCard => 'Direct shortcut';
	@override String get directCardHint => 'Tap opens the device right away';
	@override String get hubCard => 'IR remote card';
	@override String get hubCardHint => 'Groups every device the remote controls';
	@override String get pickDevice => 'Pick a device';
	@override String get pickHub => 'Pick an IR remote';
	@override String get pickRoom => 'Which room?';
	@override String devicesCount({required Object n}) => '${n} devices';
	@override String get removeCard => 'Remove from screen';
	@override String get editHint => 'Drag to reorder · tap × to remove';
}

// Path: hub
class _Translations$hub$en extends Translations$hub$he {
	_Translations$hub$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get children => 'Devices on this remote';
	@override String get noChildren => 'No devices linked to this remote yet';
	@override String get addDevice => 'Add device';
	@override String get linkExisting => 'Link existing device';
	@override String get linkExistingHint => 'SmartIR AC, TV, fan…';
	@override String get zigbeePair => 'Pair Zigbee';
	@override String get zigbeePairHint => 'Opens zigbee2mqtt for pairing for 4 minutes';
	@override String get zigbeeStarted => 'Pairing open for 4 minutes';
	@override String get matterPair => 'Add Matter device';
	@override String get matterPairHint => 'Enter the device\'s pairing code';
	@override String get matterCode => 'Matter code';
	@override String get matterStarted => 'Commissioning sent to the server';
	@override String get unlink => 'Unlink';
}

// Path: device
class _Translations$device$en extends Translations$device$he {
	_Translations$device$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get timer => 'Timer';
	@override String get settings => 'Settings';
	@override String lastChanged({required Object time}) => 'Last changed ${time}';
	@override late final _Translations$device$kinds$en kinds = _Translations$device$kinds$en._(_root);
	@override String get displayAs => 'Show as…';
}

// Path: boiler
class _Translations$boiler$en extends Translations$boiler$he {
	_Translations$boiler$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get remaining => 'Remaining';
	@override String get off => 'Off';
	@override String get running => 'Running';
	@override String get onNoTimer => 'On, no timer';
	@override String get current => 'Current';
	@override String get power => 'Power';
	@override String get stop => 'Turn off';
	@override String get turnOn => 'Turn on';
	@override String get linkSensors => 'Consumption sensors';
	@override String get currentSensor => 'Current sensor (A)';
	@override String get powerSensor => 'Power sensor (W)';
	@override String get history => 'History';
	@override String get historyEmpty => 'No activity in the last 24 hours';
	@override String historyOn({required Object duration}) => 'Ran ${duration}';
	@override String get schedules => 'Schedules';
	@override String get energySensor => 'Energy sensor (kWh)';
}

// Path: climate
class _Translations$climate$en extends Translations$climate$he {
	_Translations$climate$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get target => 'Target temperature';
	@override String current({required Object value}) => 'Room now ${value}°';
	@override String get mode => 'Mode';
	@override String get fan => 'Fan speed';
	@override String get swing => 'Swing';
	@override String get preset => 'Preset';
	@override late final _Translations$climate$modes$en modes = _Translations$climate$modes$en._(_root);
	@override late final _Translations$climate$fanModes$en fanModes = _Translations$climate$fanModes$en._(_root);
}

// Path: light
class _Translations$light$en extends Translations$light$he {
	_Translations$light$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get brightness => 'Brightness';
	@override String get colorTemp => 'White tone';
	@override String get warm => 'Warm';
	@override String get cold => 'Cold';
}

// Path: cover
class _Translations$cover$en extends Translations$cover$he {
	_Translations$cover$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get open => 'Open';
	@override String get close => 'Close';
	@override String get stop => 'Stop';
	@override String get position => 'Position';
	@override String get opened => 'Open';
	@override String get closed => 'Closed';
	@override String percentOpen({required Object n}) => '${n}% open';
}

// Path: timers
class _Translations$timers$en extends Translations$timers$he {
	_Translations$timers$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Timer & schedule';
	@override String get existing => 'Active timers';
	@override String get none => 'No timers for this device';
	@override String get modeOn => 'Turn on at';
	@override String get modeOff => 'Turn off at';
	@override String get modeWindow => 'On & off';
	@override String get at => 'At';
	@override String get startAt => 'On at';
	@override String get endAt => 'Off at';
	@override String get clock => 'Time';
	@override String get countdown => 'In…';
	@override String get useDuration => 'By duration';
	@override String get useEndTime => 'By end time';
	@override String get duration => 'Duration';
	@override String get once => 'Once';
	@override String get repeat => 'Repeat';
	@override String get everyDay => 'Every day';
	@override String get create => 'Create timer';
	@override String get created => 'Timer saved on the server';
	@override String summaryOn({required Object time}) => 'On at ${time}';
	@override String summaryOff({required Object time}) => 'Off at ${time}';
	@override String summaryWindow({required Object start, required Object end}) => '${start} – ${end}';
	@override String onceOn({required Object date}) => 'Once · ${date}';
	@override String inMinutes({required Object n}) => 'In ${n} minutes';
	@override String inHours({required Object h, required Object m}) => 'In ${h}:${m} hours';
	@override String get pageTitle => 'Timers';
	@override String get pageSubtitle => 'Every timer in the home, on every device';
	@override String get running => 'Running now';
	@override String get scheduled => 'Scheduled';
	@override String get emptyAll => 'No active timers';
	@override String get emptyAllHint => 'Set a timer from any device\'s screen';
	@override String endsIn({required Object time}) => 'Turns off in ${time}';
	@override String get stop => 'Stop';
	@override String get onPhone => 'On this phone';
}

// Path: weekdays
class _Translations$weekdays$en extends Translations$weekdays$he {
	_Translations$weekdays$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get k1 => 'Mo';
	@override String get k2 => 'Tu';
	@override String get k3 => 'We';
	@override String get k4 => 'Th';
	@override String get k5 => 'Fr';
	@override String get k6 => 'Sa';
	@override String get k7 => 'Su';
}

// Path: scenes
class _Translations$scenes$en extends Translations$scenes$he {
	_Translations$scenes$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Smart actions';
	@override String get empty => 'No smart actions yet';
	@override String get emptyHint => 'e.g. in the morning turn on a light, heat the living room and run the boiler for an hour';
	@override String get create => 'New action';
	@override String get edit => 'Edit action';
	@override String get name => 'Name';
	@override String get nameHint => 'Good morning';
	@override String get trigger => 'When';
	@override String get manual => 'Manual only';
	@override String get atTime => 'At a fixed time';
	@override String get actions => 'What to do';
	@override String get addAction => 'Add step';
	@override String get noActions => 'Add at least one step';
	@override String get run => 'Run';
	@override String get ran => 'Action started';
	@override String get saved => 'Saved on the server';
	@override String deleteConfirm({required Object name}) => 'Delete "${name}"?';
	@override String actionsCount({required Object n}) => '${n} steps';
	@override String get manualTrigger => 'Manual';
	@override late final _Translations$scenes$types$en types = _Translations$scenes$types$en._(_root);
	@override String pickAction({required Object name}) => 'What should ${name} do?';
	@override String get keepCurrent => 'Unchanged';
	@override late final _Translations$scenes$summary$en summary = _Translations$scenes$summary$en._(_root);
	@override String get fromSmartLife => 'Made in the Smart Life app';
}

// Path: widgets
class _Translations$widgets$en extends Translations$widgets$he {
	_Translations$widgets$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Home screen widgets';
	@override String get subtitle => 'Widgets talk to your server directly, even when the app is closed';
	@override String get list => 'List widget';
	@override String get listHint => 'Up to 8 devices · regular or compact (2 per row) list';
	@override String get grid => 'Large tiles widget';
	@override String get gridHint => 'Up to 6 cards, 2 per row';
	@override String get single => 'Single device widget';
	@override String get singleHint => 'Full boiler control: ring, countdown and 4 presets';
	@override String get pick => 'Pick devices';
	@override String get pickOne => 'Pick a device';
	@override String selected({required Object n, required Object max}) => '${n}/${max} selected';
	@override String get synced => 'Widgets updated';
	@override String get howTo => 'Add the widget from your home screen\'s widget picker';
	@override String get shortcuts => 'Quick buttons';
	@override String get shortcutsHint => '1x1 widgets that work straight from the phone, no home server';
	@override String get tami4 => 'Boil water · Tami4 Edge';
	@override String get tami4Hint => 'A button that starts boiling on the bar';
	@override String get tami4Token => 'Tami4 account refresh token';
	@override String get tami4TokenNote => 'The token stays on this device and is only sent to Strauss\' servers. Strauss rotates it now and then, and the widget keeps up by itself.';
	@override String get tv => 'Turn on TV · LG webOS';
	@override String get tvHint => 'Wake-on-LAN on the home network';
	@override String get tvMac => 'The TV\'s MAC address';
	@override String get tvMacNote => 'Enable "Turn on via Wi-Fi" on the TV, and keep the phone on the same network.';
	@override String get tvMacInvalid => 'Not a valid MAC address';
	@override String get configured => 'Set up';
	@override String get notConfigured => 'Not set up';
	@override String get valueRequired => 'Required';
}

// Path: settings
class _Translations$settings$en extends Translations$settings$he {
	_Translations$settings$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Settings';
	@override String get server => 'Server';
	@override String get status => 'Status';
	@override String get rooms => 'Rooms';
	@override String get about => 'About';
	@override String get aboutText => 'easyRemote — open source, no ads, no cloud. Talks straight to your Home Assistant.';
	@override String get disconnect => 'Disconnect';
	@override String get editServer => 'Edit server details';
}

// Path: deviceImport
class _Translations$deviceImport$en extends Translations$deviceImport$he {
	_Translations$deviceImport$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Import existing devices';
	@override String get button => 'Import devices';
	@override String get subtitle => 'Bring in devices you already set up. They join Home Assistant through its official integrations, and from there the app.';
	@override String get adminNote => 'Requires an administrator\'s token in Home Assistant.';
	@override late final _Translations$deviceImport$sources$en sources = _Translations$deviceImport$sources$en._(_root);
	@override late final _Translations$deviceImport$steps$en steps = _Translations$deviceImport$steps$en._(_root);
	@override String get matterCode => 'Matter pairing code';
	@override String get matterCodeHint => '1234-567-8901';
	@override String get kContinue => 'Continue';
	@override String get scanned => 'I scanned it, continue';
	@override String get working => 'Talking to the server…';
	@override String get detecting => 'Setup finished. Looking for the new devices…';
	@override String foundTitle({required Object n}) => '${n} new devices found';
	@override String get noneFound => 'Setup finished, but no new devices showed up yet. They will appear in the device list once the server has loaded them.';
	@override String addToDashboard({required Object room}) => 'Add to "${room}"';
	@override String get added => 'Devices added to the dashboard';
	@override late final _Translations$deviceImport$fields$en fields = _Translations$deviceImport$fields$en._(_root);
	@override late final _Translations$deviceImport$errors$en errors = _Translations$deviceImport$errors$en._(_root);
	@override late final _Translations$deviceImport$aborts$en aborts = _Translations$deviceImport$aborts$en._(_root);
	@override String get matterMissing => 'Make sure the Matter integration (and Matter Server) is installed in Home Assistant';
}

// Path: backend
class _Translations$backend$en extends Translations$backend$he {
	_Translations$backend$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get timerUnsupported => 'This device has no auto-off timer through Smart Life';
	@override String get smartLife => 'Smart Life (Tuya cloud)';
	@override String get account => 'Account';
	@override String get irMissing => 'Tuya won\'t control the air conditioners because the IR service isn\'t enabled for the project. On platform.tuya.com: Cloud → Cloud Services → search IR Control Hub Open Service → Subscribe (free). Then in the project: Service API → Go to Authorize → tick it → OK. Also make sure the device permission is Controllable, not Read.';
	@override String get irTimerIos => 'On iPhone an IR air conditioner can\'t be scheduled: Tuya\'s cloud won\'t run such a timer, and iOS doesn\'t let an app send a command at an exact time in the background. Create the timer in the Smart Life app instead.';
}

// Path: share
class _Translations$share$en extends Translations$share$he {
	_Translations$share$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Share the home';
	@override String get subtitle => 'Send one message, and whoever gets it sees and runs the home exactly like you.';
	@override String get whatTitle => 'What is shared';
	@override List<String> get what => [
		'The home connection (Smart Life or Home Assistant)',
		'Rooms and cards, in the same order',
		'Device types and their settings',
		'What the widgets show',
		'Scenes and timers: shared anyway, as they run in the cloud or on the server',
	];
	@override String get warning => 'The message holds the home\'s access keys. Send it only to people in your household, and don\'t post it in groups.';
	@override String get send => 'Send in a message';
	@override String get copy => 'Copy';
	@override String get copied => 'Message copied';
	@override String get updates => 'Changes to rooms and cards after sharing don\'t carry over by themselves: share again to update. Device state, scenes and timers always stay in sync.';
	@override String get messageIntro => 'An invitation to my home in easyRemote:\n1. Install easyRemote\n2. Copy this whole message\n3. Open the app → \'I got a home invitation\'';
	@override String get joinCta => 'I got a home invitation';
	@override String get joinCtaHint => 'Someone shared their home with you';
	@override String get joinTitle => 'Join a home';
	@override String get joinSubtitle => 'Copy the whole message you got and come back here: it is pasted by itself. You can also paste it by hand.';
	@override String get pasteHint => 'Paste the message here';
	@override String get join => 'Join';
	@override String get badCode => 'No valid invitation code in the message. Ask the sender to send it again.';
}

// Path: programs
class _Translations$programs$en extends Translations$programs$he {
	_Translations$programs$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get section => 'Weekly programs';
	@override String get sectionHint => 'E.g. Shabbat: which ACs turn on and off, and when, every week';
	@override String get create => 'New program';
	@override String get edit => 'Edit program';
	@override String get defaultName => 'Shabbat';
	@override String get hint => 'Pick days, and for each device when it turns on and off. The program repeats every week and can be switched on or off as a whole.';
	@override String get name => 'Program name';
	@override String get days => 'Days';
	@override String get devices => 'Devices and times';
	@override String get noDevices => 'No devices yet';
	@override String get addDevice => 'Add device';
	@override String get on => 'On';
	@override String get off => 'Off';
	@override String get overnight => 'next day';
	@override String get save => 'Save';
	@override String get saved => 'Program saved';
	@override String get incomplete => 'A name, at least one day and one device are needed';
	@override String summary({required Object days, required Object n}) => '${days} · ${n} devices';
	@override String get addWindow => 'Add on/off hours';
	@override String get removeDevice => 'Remove device from program';
	@override String get pickDevices => 'Choose devices';
}

// Path: energy
class _Translations$energy$en extends Translations$energy$he {
	_Translations$energy$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Energy use';
	@override String get settingsSection => 'Electricity';
	@override late final _Translations$energy$periods$en periods = _Translations$energy$periods$en._(_root);
	@override List<String> get months => [
		'January',
		'February',
		'March',
		'April',
		'May',
		'June',
		'July',
		'August',
		'September',
		'October',
		'November',
		'December',
	];
	@override String get soFar => 'So far';
	@override String get homeTotal => 'Home total';
	@override String get partial => 'Partial data — Smart Life only has the last week here';
	@override String get noData => 'No usage data';
	@override String get enableStats => 'To see months and years, enable the Data Statistics service for this account in your Tuya IoT Platform project.';
	@override String get price => 'Price per kWh';
	@override String priceValue({required Object value}) => '${value} ag';
	@override String get priceUnit => 'agorot per kWh, VAT included';
	@override String get priceHint => 'The residential tariff changes in January and July. Since 1.7.2026: 63.52 ag.';
	@override String get priceInvalid => 'Enter a price in agorot, e.g. 63.52';
	@override String get includeInTotal => 'Include in total';
	@override String get excluded => 'Not in total';
	@override String get today => 'Today';
	@override String get thisMonth => 'This month';
	@override String get kwh => 'kWh';
	@override String get empty => 'No devices measure consumption';
	@override String get emptyHint => 'Devices that report energy (kWh) will appear here.';
	@override String share({required Object percent}) => '${percent}% of home';
	@override String get previous => 'Previous period';
	@override String get next => 'Next period';
}

// Path: connection.errors
class _Translations$connection$errors$en extends Translations$connection$errors$he {
	_Translations$connection$errors$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get notConfigured => 'Enter a URL and a token';
	@override String get unreachable => 'The server did not answer on any URL';
	@override String get unauthorized => 'The token is invalid or expired';
	@override String generic({required Object message}) => 'Connection failed: ${message}';
	@override String get badLogin => 'Wrong username or password';
	@override String get badCode => 'Wrong code, try again';
	@override String get tuyaKeys => 'Wrong Access ID or Access Secret, or a different data center than the project\'s';
	@override String get tuyaNoDevices => 'Connected to Tuya, but no devices were found. Make sure the Smart Life account is linked to the project (step 4), in the same data center.';
	@override String get tuyaPermission => 'The Tuya project lacks a permission, or the IoT Core trial ended. Check in Cloud Services that IoT Core is active, and extend it if needed.';
	@override String tuyaGeneric({required Object message}) => 'Tuya returned an error: ${message}';
	@override String get tuyaUnreachable => 'Tuya\'s cloud can\'t be reached. Check the internet connection.';
}

// Path: connection.tuya
class _Translations$connection$tuya$en extends Translations$connection$tuya$he {
	_Translations$connection$tuya$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get title => 'Smart Life without a server';
	@override String get subtitle => 'A one-time setup of about 10 minutes. Linking is done in front of a computer screen; after that everything runs from the phone.';
	@override List<String> get steps => [
		'On a computer, go to platform.tuya.com and sign up for free. This developer account is separate from Smart Life.',
		'Cloud → Development → Create Cloud Project. Name: easyRemote. Industry: Smart Home. Development Method: Smart Home. Data Center: your Smart Life account\'s (usually Central Europe in Israel). Accept the suggested API services.',
		'The project\'s Overview tab shows the Access ID and Access Secret. Send them to yourself (e.g. in a message) to paste here.',
		'Devices tab → Link App Account (not Link My App) → Add App Account → Tuya App Account Authorization: a QR code appears. In the Smart Life app: Me → the scan icon at the top → scan → confirm. The devices then show under All Devices.',
		'In the same panel, next to Device Management Method tap Modify, and change the device permission from Read (read-only) to control. Otherwise the app sees the devices but can\'t operate them.',
		'Have an AC controlled by a smart IR remote (product 空调)? In the Service API tab → Go to Authorize, add IR Control Hub Open Service.',
		'To create scenes and timers from the app: in the Service API tab → Go to Authorize, make sure the Scene (Scene Linkage) service is listed. They run in Tuya\'s cloud, with the phone off too, and show in the Smart Life app as well.',
		'Choose the data center here, paste both keys and tap Connect.',
	];
	@override String get openPlatform => 'Open Tuya IoT Platform';
	@override String get accessId => 'Access ID';
	@override String get accessSecret => 'Access Secret';
	@override String get dataCenter => 'Data center';
	@override late final _Translations$connection$tuya$regions$en regions = _Translations$connection$tuya$regions$en._(_root);
	@override String get limits => 'Without a server you can control devices, create scenes and timers (run in Tuya\'s cloud, with the phone off too), use widgets, run a boiler auto-off timer and control ACs through an IR remote. History and device import need Home Assistant. IR-remote ACs can\'t be used in scenes and timers.';
	@override String get renew => 'Tuya\'s free access (IoT Core) is a trial to extend every few months, at no cost: Cloud → Cloud Services → IoT Core → Extend Trial Period.';
}

// Path: device.kinds
class _Translations$device$kinds$en extends Translations$device$kinds$he {
	_Translations$device$kinds$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get boiler => 'Boiler';
	@override String get climate => 'Air conditioner';
	@override String get light => 'Light';
	@override String get cover => 'Shutter';
	@override String get fan => 'Fan';
	@override String get plug => 'Plug';
	@override String get switcher => 'Switch';
	@override String get irHub => 'IR remote';
	@override String get sensor => 'Sensor';
	@override String get generic => 'Device';
}

// Path: climate.modes
class _Translations$climate$modes$en extends Translations$climate$modes$he {
	_Translations$climate$modes$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get heat => 'Heat';
	@override String get cool => 'Cool';
	@override String get auto => 'Auto';
	@override String get heat_cool => 'Heat/Cool';
	@override String get dry => 'Dry';
	@override String get fan_only => 'Fan';
	@override String get off => 'Off';
}

// Path: climate.fanModes
class _Translations$climate$fanModes$en extends Translations$climate$fanModes$he {
	_Translations$climate$fanModes$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get auto => 'Auto';
	@override String get low => 'Low';
	@override String get medium => 'Medium';
	@override String get high => 'High';
	@override String get turbo => 'Turbo';
	@override String get quiet => 'Quiet';
	@override String level({required Object n}) => 'Level ${n}';
}

// Path: scenes.types
class _Translations$scenes$types$en extends Translations$scenes$types$he {
	_Translations$scenes$types$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get turnOn => 'Turn on';
	@override String get turnOff => 'Turn off';
	@override String get setClimate => 'Set AC';
	@override String get setLight => 'Set light';
	@override String get setCover => 'Open shutter';
	@override String get onForDuration => 'On for a while';
}

// Path: scenes.summary
class _Translations$scenes$summary$en extends Translations$scenes$summary$he {
	_Translations$scenes$summary$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String climate({required Object mode, required Object temp}) => '${mode} · ${temp}°';
	@override String duration({required Object n}) => 'for ${n} minutes';
	@override String brightness({required Object n}) => '${n}% brightness';
	@override String position({required Object n}) => '${n}% open';
}

// Path: deviceImport.sources
class _Translations$deviceImport$sources$en extends Translations$deviceImport$sources$he {
	_Translations$deviceImport$sources$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get tuya => 'Tuya / Smart Life';
	@override String get tuyaHint => 'Every device in your Smart Life or Tuya account at once';
	@override String get googleHome => 'Google Home';
	@override String get googleHomeHint => 'Matter sharing. The device stays in Google Home too';
	@override String get appleHomeMatter => 'Apple Home · Matter';
	@override String get appleHomeMatterHint => 'Share a Matter device from the Home app';
	@override String get appleHomeKit => 'Apple Home · HomeKit';
	@override String get appleHomeKitHint => 'A classic (non-Matter) HomeKit accessory';
}

// Path: deviceImport.steps
class _Translations$deviceImport$steps$en extends Translations$deviceImport$steps$he {
	_Translations$deviceImport$steps$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override List<String> get tuya => [
		'In Smart Life: Me → Settings (⚙) → Account and Security → User Code',
		'Paste the code here and continue',
		'Scan the QR code with Smart Life (scan button in the corner). On the same phone: take a screenshot and pick it from the album in the scanner',
		'Confirm in the app, then come back and tap Continue',
	];
	@override List<String> get googleHome => [
		'In Google Home: open the device → Settings (⚙)',
		'Linked Matter apps & services → Link apps & services',
		'Choose \'Use pairing code\' and copy it',
		'Paste the code here',
	];
	@override List<String> get appleHomeMatter => [
		'In the Home app: long-press the device → Settings',
		'\'Turn On Pairing Mode\' and copy the setup code',
		'Paste the code here',
	];
	@override List<String> get appleHomeKit => [
		'Remove the accessory from the Home app (HomeKit pairs with one controller)',
		'Pick the accessory Home Assistant found on the network',
		'Enter the 8-digit setup code printed on it',
	];
}

// Path: deviceImport.fields
class _Translations$deviceImport$fields$en extends Translations$deviceImport$fields$he {
	_Translations$deviceImport$fields$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get user_code => 'User Code';
	@override String get pairing_code => 'Setup code';
	@override String get device => 'Device';
}

// Path: deviceImport.errors
class _Translations$deviceImport$errors$en extends Translations$deviceImport$errors$he {
	_Translations$deviceImport$errors$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get login_error => 'Login not confirmed yet. Scan the code, confirm in the app, then try again';
	@override String get invalid_auth => 'Wrong credentials';
	@override String get cannot_connect => 'The server could not reach the service';
	@override String get authentication_error => 'Wrong code';
	@override String generic({required Object code}) => 'Error: ${code}';
}

// Path: deviceImport.aborts
class _Translations$deviceImport$aborts$en extends Translations$deviceImport$aborts$he {
	_Translations$deviceImport$aborts$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get already_configured => 'This account or device is already connected to Home Assistant';
	@override String get already_in_progress => 'A setup like this is already open on the server. Finish or cancel it in Home Assistant';
	@override String get no_devices => 'No devices found on the network';
	@override String get integration_missing => 'The integration is not available on the server';
	@override String generic({required Object reason}) => 'Setup stopped: ${reason}';
}

// Path: energy.periods
class _Translations$energy$periods$en extends Translations$energy$periods$he {
	_Translations$energy$periods$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get day => 'Day';
	@override String get week => 'Week';
	@override String get month => 'Month';
	@override String get year => 'Year';
}

// Path: connection.tuya.regions
class _Translations$connection$tuya$regions$en extends Translations$connection$tuya$regions$he {
	_Translations$connection$tuya$regions$en._(TranslationsEn root) : this._root = root, super.internal(root);

	final TranslationsEn _root; // ignore: unused_field

	// Translations
	@override String get centralEurope => 'Central Europe (Europe, Israel)';
	@override String get westernEurope => 'Western Europe';
	@override String get westernAmerica => 'Western America';
	@override String get easternAmerica => 'Eastern America';
	@override String get india => 'India';
	@override String get singapore => 'Singapore';
	@override String get china => 'China';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsEn {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'app.name' => 'easyRemote',
			'nav.home' => 'Home',
			'nav.scenes' => 'Smart actions',
			'nav.widgets' => 'Widgets',
			'nav.settings' => 'Settings',
			'common.save' => 'Save',
			'common.cancel' => 'Cancel',
			'common.delete' => 'Delete',
			'common.add' => 'Add',
			'common.done' => 'Done',
			'common.edit' => 'Edit',
			'common.retry' => 'Retry',
			'common.close' => 'Close',
			'common.search' => 'Search',
			'common.on' => 'On',
			'common.off' => 'Off',
			'common.unavailable' => 'Unavailable',
			'common.minutesShort' => ({required Object n}) => '${n} min',
			'common.error' => ({required Object message}) => 'Something went wrong: ${message}',
			'common.none' => 'None',
			'common.next' => 'Next',
			'common.back' => 'Back',
			'common.open' => 'Open',
			'connection.title' => 'Connect to Home Assistant',
			'connection.subtitle' => 'Your server, your home. No cloud, no ads.',
			'connection.remoteUrl' => 'Remote URL (optional)',
			'connection.remoteHint' => 'https://home.tailnet.ts.net',
			'connection.token' => 'Long-Lived Access Token',
			'connection.tokenHint' => 'Profile → Security → Create token',
			'connection.connect' => 'Connect',
			'connection.testing' => 'Testing connection…',
			'connection.connectedLocal' => 'Connected · local',
			'connection.connectedRemote' => 'Connected · remote',
			'connection.connecting' => 'Connecting…',
			'connection.offline' => 'Offline',
			'connection.authFailed' => 'Token rejected',
			'connection.errors.notConfigured' => 'Enter a URL and a token',
			'connection.errors.unreachable' => 'The server did not answer on any URL',
			'connection.errors.unauthorized' => 'The token is invalid or expired',
			'connection.errors.generic' => ({required Object message}) => 'Connection failed: ${message}',
			'connection.errors.badLogin' => 'Wrong username or password',
			'connection.errors.badCode' => 'Wrong code, try again',
			'connection.errors.tuyaKeys' => 'Wrong Access ID or Access Secret, or a different data center than the project\'s',
			'connection.errors.tuyaNoDevices' => 'Connected to Tuya, but no devices were found. Make sure the Smart Life account is linked to the project (step 4), in the same data center.',
			'connection.errors.tuyaPermission' => 'The Tuya project lacks a permission, or the IoT Core trial ended. Check in Cloud Services that IoT Core is active, and extend it if needed.',
			'connection.errors.tuyaGeneric' => ({required Object message}) => 'Tuya returned an error: ${message}',
			'connection.errors.tuyaUnreachable' => 'Tuya\'s cloud can\'t be reached. Check the internet connection.',
			'connection.intro' => 'You need: Home Assistant running at home, and this phone on the same Wi-Fi.',
			'connection.help' => 'Where do I find this?',
			'connection.remoteHelpTitle' => 'Remote URL (optional)',
			'connection.remoteHelp.0' => 'Only needed to control the house while you are away. Leave it empty and add it later if you like.',
			'connection.remoteHelp.1' => 'Tailscale: the server\'s Tailscale address, e.g. http://100.64.0.5:8123 or https://homeassistant.tailnet-name.ts.net',
			'connection.remoteHelp.2' => 'Cloudflare Tunnel: the domain you set up, e.g. https://home.example.com',
			'connection.remoteHelp.3' => 'Nabu Casa (Home Assistant Cloud): Settings → Home Assistant Cloud → Remote control, the address ending in ui.nabu.casa',
			'connection.remoteHelp.4' => 'The app always tries the local URL first and uses the remote one only when the local one does not answer.',
			'connection.searching' => 'Looking for Home Assistant on your network…',
			'connection.chooseServer' => 'Found at your home',
			'connection.notFound' => 'Home Assistant wasn\'t found on the network. Make sure the phone is on your home Wi-Fi, or enter the address.',
			'connection.searchAgain' => 'Search again',
			'connection.manualEntry' => 'Enter an address',
			'connection.serverAddress' => 'Server address',
			'connection.signInTitle' => 'Your Home Assistant account',
			'connection.signInHint' => 'The same username and password you use for Home Assistant. The password is not stored: the app creates its own access token and keeps only that.',
			'connection.username' => 'Username',
			'connection.password' => 'Password',
			'connection.change' => 'Change',
			'connection.codeTitle' => 'Two-factor authentication',
			'connection.codeHint' => 'Enter the code from your authenticator app',
			'connection.code' => 'Code',
			'connection.verify' => 'Verify',
			'connection.signingIn' => 'Signing in…',
			'connection.haveToken' => 'I already have a token',
			'connection.tokenGuideTitle' => 'Connect with a token',
			'connection.tokenGuideSubtitle' => 'Four steps, under a minute.',
			'connection.tokenSteps.0' => 'Tap \'Open the security page\'. Your Home Assistant profile opens (sign in if asked).',
			'connection.tokenSteps.1' => 'Scroll to the bottom, to \'Long-lived access tokens\', and tap \'Create token\'.',
			'connection.tokenSteps.2' => 'Name it, e.g. easyRemote, and confirm. Copy the code shown: it appears only once.',
			'connection.tokenSteps.3' => 'Come back here. The code is pasted automatically; if not, tap \'Paste\'.',
			'connection.openSecurity' => 'Open the security page',
			'connection.paste' => 'Paste',
			'connection.tokenPasted' => 'Token pasted from the clipboard',
			'connection.advanced' => 'Advanced',
			'connection.remoteAuto' => 'When you sign in with a username, the remote address (Nabu Casa or a domain set in Home Assistant) is filled in for you.',
			'connection.localUrl' => 'Local URL',
			'connection.connectedCloud' => 'Connected · Smart Life',
			'connection.noServer' => 'I don\'t have Home Assistant',
			'connection.noServerHint' => 'Connect straight to your Smart Life account, through Tuya\'s cloud',
			'connection.tuya.title' => 'Smart Life without a server',
			'connection.tuya.subtitle' => 'A one-time setup of about 10 minutes. Linking is done in front of a computer screen; after that everything runs from the phone.',
			'connection.tuya.steps.0' => 'On a computer, go to platform.tuya.com and sign up for free. This developer account is separate from Smart Life.',
			'connection.tuya.steps.1' => 'Cloud → Development → Create Cloud Project. Name: easyRemote. Industry: Smart Home. Development Method: Smart Home. Data Center: your Smart Life account\'s (usually Central Europe in Israel). Accept the suggested API services.',
			'connection.tuya.steps.2' => 'The project\'s Overview tab shows the Access ID and Access Secret. Send them to yourself (e.g. in a message) to paste here.',
			'connection.tuya.steps.3' => 'Devices tab → Link App Account (not Link My App) → Add App Account → Tuya App Account Authorization: a QR code appears. In the Smart Life app: Me → the scan icon at the top → scan → confirm. The devices then show under All Devices.',
			'connection.tuya.steps.4' => 'In the same panel, next to Device Management Method tap Modify, and change the device permission from Read (read-only) to control. Otherwise the app sees the devices but can\'t operate them.',
			'connection.tuya.steps.5' => 'Have an AC controlled by a smart IR remote (product 空调)? In the Service API tab → Go to Authorize, add IR Control Hub Open Service.',
			'connection.tuya.steps.6' => 'To create scenes and timers from the app: in the Service API tab → Go to Authorize, make sure the Scene (Scene Linkage) service is listed. They run in Tuya\'s cloud, with the phone off too, and show in the Smart Life app as well.',
			'connection.tuya.steps.7' => 'Choose the data center here, paste both keys and tap Connect.',
			'connection.tuya.openPlatform' => 'Open Tuya IoT Platform',
			'connection.tuya.accessId' => 'Access ID',
			'connection.tuya.accessSecret' => 'Access Secret',
			'connection.tuya.dataCenter' => 'Data center',
			'connection.tuya.regions.centralEurope' => 'Central Europe (Europe, Israel)',
			'connection.tuya.regions.westernEurope' => 'Western Europe',
			'connection.tuya.regions.westernAmerica' => 'Western America',
			'connection.tuya.regions.easternAmerica' => 'Eastern America',
			'connection.tuya.regions.india' => 'India',
			'connection.tuya.regions.singapore' => 'Singapore',
			'connection.tuya.regions.china' => 'China',
			'connection.tuya.limits' => 'Without a server you can control devices, create scenes and timers (run in Tuya\'s cloud, with the phone off too), use widgets, run a boiler auto-off timer and control ACs through an IR remote. History and device import need Home Assistant. IR-remote ACs can\'t be used in scenes and timers.',
			'connection.tuya.renew' => 'Tuya\'s free access (IoT Core) is a trial to extend every few months, at no cost: Cloud → Cloud Services → IoT Core → Extend Trial Period.',
			'dashboard.title' => 'My home',
			'dashboard.favorites' => 'Favorites',
			'dashboard.addRoom' => 'New room',
			'dashboard.roomName' => 'Room name',
			'dashboard.renameRoom' => 'Rename',
			'dashboard.deleteRoom' => 'Delete room',
			'dashboard.empty' => 'No devices here yet',
			'dashboard.emptyHint' => 'Add a device shortcut or an IR remote card',
			'dashboard.addCard' => 'Add card',
			'dashboard.directCard' => 'Direct shortcut',
			'dashboard.directCardHint' => 'Tap opens the device right away',
			'dashboard.hubCard' => 'IR remote card',
			'dashboard.hubCardHint' => 'Groups every device the remote controls',
			'dashboard.pickDevice' => 'Pick a device',
			'dashboard.pickHub' => 'Pick an IR remote',
			'dashboard.pickRoom' => 'Which room?',
			'dashboard.devicesCount' => ({required Object n}) => '${n} devices',
			'dashboard.removeCard' => 'Remove from screen',
			'dashboard.editHint' => 'Drag to reorder · tap × to remove',
			'hub.children' => 'Devices on this remote',
			'hub.noChildren' => 'No devices linked to this remote yet',
			'hub.addDevice' => 'Add device',
			'hub.linkExisting' => 'Link existing device',
			'hub.linkExistingHint' => 'SmartIR AC, TV, fan…',
			'hub.zigbeePair' => 'Pair Zigbee',
			'hub.zigbeePairHint' => 'Opens zigbee2mqtt for pairing for 4 minutes',
			'hub.zigbeeStarted' => 'Pairing open for 4 minutes',
			'hub.matterPair' => 'Add Matter device',
			'hub.matterPairHint' => 'Enter the device\'s pairing code',
			'hub.matterCode' => 'Matter code',
			'hub.matterStarted' => 'Commissioning sent to the server',
			'hub.unlink' => 'Unlink',
			'device.timer' => 'Timer',
			'device.settings' => 'Settings',
			'device.lastChanged' => ({required Object time}) => 'Last changed ${time}',
			'device.kinds.boiler' => 'Boiler',
			'device.kinds.climate' => 'Air conditioner',
			'device.kinds.light' => 'Light',
			'device.kinds.cover' => 'Shutter',
			'device.kinds.fan' => 'Fan',
			'device.kinds.plug' => 'Plug',
			'device.kinds.switcher' => 'Switch',
			'device.kinds.irHub' => 'IR remote',
			'device.kinds.sensor' => 'Sensor',
			'device.kinds.generic' => 'Device',
			'device.displayAs' => 'Show as…',
			'boiler.remaining' => 'Remaining',
			'boiler.off' => 'Off',
			'boiler.running' => 'Running',
			'boiler.onNoTimer' => 'On, no timer',
			'boiler.current' => 'Current',
			'boiler.power' => 'Power',
			'boiler.stop' => 'Turn off',
			'boiler.turnOn' => 'Turn on',
			'boiler.linkSensors' => 'Consumption sensors',
			'boiler.currentSensor' => 'Current sensor (A)',
			'boiler.powerSensor' => 'Power sensor (W)',
			'boiler.history' => 'History',
			'boiler.historyEmpty' => 'No activity in the last 24 hours',
			'boiler.historyOn' => ({required Object duration}) => 'Ran ${duration}',
			'boiler.schedules' => 'Schedules',
			'boiler.energySensor' => 'Energy sensor (kWh)',
			'climate.target' => 'Target temperature',
			'climate.current' => ({required Object value}) => 'Room now ${value}°',
			'climate.mode' => 'Mode',
			'climate.fan' => 'Fan speed',
			'climate.swing' => 'Swing',
			'climate.preset' => 'Preset',
			'climate.modes.heat' => 'Heat',
			'climate.modes.cool' => 'Cool',
			'climate.modes.auto' => 'Auto',
			'climate.modes.heat_cool' => 'Heat/Cool',
			'climate.modes.dry' => 'Dry',
			'climate.modes.fan_only' => 'Fan',
			'climate.modes.off' => 'Off',
			'climate.fanModes.auto' => 'Auto',
			'climate.fanModes.low' => 'Low',
			'climate.fanModes.medium' => 'Medium',
			'climate.fanModes.high' => 'High',
			'climate.fanModes.turbo' => 'Turbo',
			'climate.fanModes.quiet' => 'Quiet',
			'climate.fanModes.level' => ({required Object n}) => 'Level ${n}',
			'light.brightness' => 'Brightness',
			'light.colorTemp' => 'White tone',
			'light.warm' => 'Warm',
			'light.cold' => 'Cold',
			'cover.open' => 'Open',
			'cover.close' => 'Close',
			'cover.stop' => 'Stop',
			'cover.position' => 'Position',
			'cover.opened' => 'Open',
			'cover.closed' => 'Closed',
			'cover.percentOpen' => ({required Object n}) => '${n}% open',
			'timers.title' => 'Timer & schedule',
			'timers.existing' => 'Active timers',
			'timers.none' => 'No timers for this device',
			'timers.modeOn' => 'Turn on at',
			'timers.modeOff' => 'Turn off at',
			'timers.modeWindow' => 'On & off',
			'timers.at' => 'At',
			'timers.startAt' => 'On at',
			'timers.endAt' => 'Off at',
			'timers.clock' => 'Time',
			'timers.countdown' => 'In…',
			'timers.useDuration' => 'By duration',
			'timers.useEndTime' => 'By end time',
			'timers.duration' => 'Duration',
			'timers.once' => 'Once',
			'timers.repeat' => 'Repeat',
			'timers.everyDay' => 'Every day',
			'timers.create' => 'Create timer',
			'timers.created' => 'Timer saved on the server',
			'timers.summaryOn' => ({required Object time}) => 'On at ${time}',
			'timers.summaryOff' => ({required Object time}) => 'Off at ${time}',
			'timers.summaryWindow' => ({required Object start, required Object end}) => '${start} – ${end}',
			'timers.onceOn' => ({required Object date}) => 'Once · ${date}',
			'timers.inMinutes' => ({required Object n}) => 'In ${n} minutes',
			'timers.inHours' => ({required Object h, required Object m}) => 'In ${h}:${m} hours',
			'timers.pageTitle' => 'Timers',
			'timers.pageSubtitle' => 'Every timer in the home, on every device',
			'timers.running' => 'Running now',
			'timers.scheduled' => 'Scheduled',
			'timers.emptyAll' => 'No active timers',
			'timers.emptyAllHint' => 'Set a timer from any device\'s screen',
			'timers.endsIn' => ({required Object time}) => 'Turns off in ${time}',
			'timers.stop' => 'Stop',
			'timers.onPhone' => 'On this phone',
			'weekdays.k1' => 'Mo',
			'weekdays.k2' => 'Tu',
			'weekdays.k3' => 'We',
			'weekdays.k4' => 'Th',
			'weekdays.k5' => 'Fr',
			'weekdays.k6' => 'Sa',
			'weekdays.k7' => 'Su',
			'scenes.title' => 'Smart actions',
			'scenes.empty' => 'No smart actions yet',
			'scenes.emptyHint' => 'e.g. in the morning turn on a light, heat the living room and run the boiler for an hour',
			'scenes.create' => 'New action',
			'scenes.edit' => 'Edit action',
			'scenes.name' => 'Name',
			'scenes.nameHint' => 'Good morning',
			'scenes.trigger' => 'When',
			'scenes.manual' => 'Manual only',
			'scenes.atTime' => 'At a fixed time',
			'scenes.actions' => 'What to do',
			'scenes.addAction' => 'Add step',
			'scenes.noActions' => 'Add at least one step',
			'scenes.run' => 'Run',
			'scenes.ran' => 'Action started',
			'scenes.saved' => 'Saved on the server',
			'scenes.deleteConfirm' => ({required Object name}) => 'Delete "${name}"?',
			'scenes.actionsCount' => ({required Object n}) => '${n} steps',
			'scenes.manualTrigger' => 'Manual',
			'scenes.types.turnOn' => 'Turn on',
			'scenes.types.turnOff' => 'Turn off',
			'scenes.types.setClimate' => 'Set AC',
			'scenes.types.setLight' => 'Set light',
			'scenes.types.setCover' => 'Open shutter',
			'scenes.types.onForDuration' => 'On for a while',
			'scenes.pickAction' => ({required Object name}) => 'What should ${name} do?',
			'scenes.keepCurrent' => 'Unchanged',
			'scenes.summary.climate' => ({required Object mode, required Object temp}) => '${mode} · ${temp}°',
			'scenes.summary.duration' => ({required Object n}) => 'for ${n} minutes',
			'scenes.summary.brightness' => ({required Object n}) => '${n}% brightness',
			'scenes.summary.position' => ({required Object n}) => '${n}% open',
			'scenes.fromSmartLife' => 'Made in the Smart Life app',
			'widgets.title' => 'Home screen widgets',
			'widgets.subtitle' => 'Widgets talk to your server directly, even when the app is closed',
			'widgets.list' => 'List widget',
			'widgets.listHint' => 'Up to 8 devices · regular or compact (2 per row) list',
			'widgets.grid' => 'Large tiles widget',
			'widgets.gridHint' => 'Up to 6 cards, 2 per row',
			'widgets.single' => 'Single device widget',
			'widgets.singleHint' => 'Full boiler control: ring, countdown and 4 presets',
			'widgets.pick' => 'Pick devices',
			'widgets.pickOne' => 'Pick a device',
			'widgets.selected' => ({required Object n, required Object max}) => '${n}/${max} selected',
			'widgets.synced' => 'Widgets updated',
			'widgets.howTo' => 'Add the widget from your home screen\'s widget picker',
			'widgets.shortcuts' => 'Quick buttons',
			'widgets.shortcutsHint' => '1x1 widgets that work straight from the phone, no home server',
			'widgets.tami4' => 'Boil water · Tami4 Edge',
			'widgets.tami4Hint' => 'A button that starts boiling on the bar',
			'widgets.tami4Token' => 'Tami4 account refresh token',
			'widgets.tami4TokenNote' => 'The token stays on this device and is only sent to Strauss\' servers. Strauss rotates it now and then, and the widget keeps up by itself.',
			'widgets.tv' => 'Turn on TV · LG webOS',
			'widgets.tvHint' => 'Wake-on-LAN on the home network',
			'widgets.tvMac' => 'The TV\'s MAC address',
			'widgets.tvMacNote' => 'Enable "Turn on via Wi-Fi" on the TV, and keep the phone on the same network.',
			'widgets.tvMacInvalid' => 'Not a valid MAC address',
			'widgets.configured' => 'Set up',
			'widgets.notConfigured' => 'Not set up',
			'widgets.valueRequired' => 'Required',
			'settings.title' => 'Settings',
			'settings.server' => 'Server',
			'settings.status' => 'Status',
			'settings.rooms' => 'Rooms',
			'settings.about' => 'About',
			'settings.aboutText' => 'easyRemote — open source, no ads, no cloud. Talks straight to your Home Assistant.',
			'settings.disconnect' => 'Disconnect',
			'settings.editServer' => 'Edit server details',
			'deviceImport.title' => 'Import existing devices',
			'deviceImport.button' => 'Import devices',
			'deviceImport.subtitle' => 'Bring in devices you already set up. They join Home Assistant through its official integrations, and from there the app.',
			'deviceImport.adminNote' => 'Requires an administrator\'s token in Home Assistant.',
			'deviceImport.sources.tuya' => 'Tuya / Smart Life',
			'deviceImport.sources.tuyaHint' => 'Every device in your Smart Life or Tuya account at once',
			'deviceImport.sources.googleHome' => 'Google Home',
			'deviceImport.sources.googleHomeHint' => 'Matter sharing. The device stays in Google Home too',
			'deviceImport.sources.appleHomeMatter' => 'Apple Home · Matter',
			'deviceImport.sources.appleHomeMatterHint' => 'Share a Matter device from the Home app',
			'deviceImport.sources.appleHomeKit' => 'Apple Home · HomeKit',
			'deviceImport.sources.appleHomeKitHint' => 'A classic (non-Matter) HomeKit accessory',
			'deviceImport.steps.tuya.0' => 'In Smart Life: Me → Settings (⚙) → Account and Security → User Code',
			'deviceImport.steps.tuya.1' => 'Paste the code here and continue',
			'deviceImport.steps.tuya.2' => 'Scan the QR code with Smart Life (scan button in the corner). On the same phone: take a screenshot and pick it from the album in the scanner',
			'deviceImport.steps.tuya.3' => 'Confirm in the app, then come back and tap Continue',
			'deviceImport.steps.googleHome.0' => 'In Google Home: open the device → Settings (⚙)',
			'deviceImport.steps.googleHome.1' => 'Linked Matter apps & services → Link apps & services',
			'deviceImport.steps.googleHome.2' => 'Choose \'Use pairing code\' and copy it',
			'deviceImport.steps.googleHome.3' => 'Paste the code here',
			'deviceImport.steps.appleHomeMatter.0' => 'In the Home app: long-press the device → Settings',
			'deviceImport.steps.appleHomeMatter.1' => '\'Turn On Pairing Mode\' and copy the setup code',
			'deviceImport.steps.appleHomeMatter.2' => 'Paste the code here',
			'deviceImport.steps.appleHomeKit.0' => 'Remove the accessory from the Home app (HomeKit pairs with one controller)',
			'deviceImport.steps.appleHomeKit.1' => 'Pick the accessory Home Assistant found on the network',
			'deviceImport.steps.appleHomeKit.2' => 'Enter the 8-digit setup code printed on it',
			'deviceImport.matterCode' => 'Matter pairing code',
			'deviceImport.matterCodeHint' => '1234-567-8901',
			'deviceImport.kContinue' => 'Continue',
			'deviceImport.scanned' => 'I scanned it, continue',
			'deviceImport.working' => 'Talking to the server…',
			'deviceImport.detecting' => 'Setup finished. Looking for the new devices…',
			'deviceImport.foundTitle' => ({required Object n}) => '${n} new devices found',
			'deviceImport.noneFound' => 'Setup finished, but no new devices showed up yet. They will appear in the device list once the server has loaded them.',
			'deviceImport.addToDashboard' => ({required Object room}) => 'Add to "${room}"',
			'deviceImport.added' => 'Devices added to the dashboard',
			'deviceImport.fields.user_code' => 'User Code',
			'deviceImport.fields.pairing_code' => 'Setup code',
			'deviceImport.fields.device' => 'Device',
			'deviceImport.errors.login_error' => 'Login not confirmed yet. Scan the code, confirm in the app, then try again',
			'deviceImport.errors.invalid_auth' => 'Wrong credentials',
			'deviceImport.errors.cannot_connect' => 'The server could not reach the service',
			'deviceImport.errors.authentication_error' => 'Wrong code',
			'deviceImport.errors.generic' => ({required Object code}) => 'Error: ${code}',
			'deviceImport.aborts.already_configured' => 'This account or device is already connected to Home Assistant',
			'deviceImport.aborts.already_in_progress' => 'A setup like this is already open on the server. Finish or cancel it in Home Assistant',
			'deviceImport.aborts.no_devices' => 'No devices found on the network',
			'deviceImport.aborts.integration_missing' => 'The integration is not available on the server',
			'deviceImport.aborts.generic' => ({required Object reason}) => 'Setup stopped: ${reason}',
			'deviceImport.matterMissing' => 'Make sure the Matter integration (and Matter Server) is installed in Home Assistant',
			'backend.timerUnsupported' => 'This device has no auto-off timer through Smart Life',
			'backend.smartLife' => 'Smart Life (Tuya cloud)',
			'backend.account' => 'Account',
			'backend.irMissing' => 'Tuya won\'t control the air conditioners because the IR service isn\'t enabled for the project. On platform.tuya.com: Cloud → Cloud Services → search IR Control Hub Open Service → Subscribe (free). Then in the project: Service API → Go to Authorize → tick it → OK. Also make sure the device permission is Controllable, not Read.',
			'backend.irTimerIos' => 'On iPhone an IR air conditioner can\'t be scheduled: Tuya\'s cloud won\'t run such a timer, and iOS doesn\'t let an app send a command at an exact time in the background. Create the timer in the Smart Life app instead.',
			'share.title' => 'Share the home',
			'share.subtitle' => 'Send one message, and whoever gets it sees and runs the home exactly like you.',
			'share.whatTitle' => 'What is shared',
			'share.what.0' => 'The home connection (Smart Life or Home Assistant)',
			'share.what.1' => 'Rooms and cards, in the same order',
			'share.what.2' => 'Device types and their settings',
			'share.what.3' => 'What the widgets show',
			'share.what.4' => 'Scenes and timers: shared anyway, as they run in the cloud or on the server',
			'share.warning' => 'The message holds the home\'s access keys. Send it only to people in your household, and don\'t post it in groups.',
			'share.send' => 'Send in a message',
			'share.copy' => 'Copy',
			'share.copied' => 'Message copied',
			'share.updates' => 'Changes to rooms and cards after sharing don\'t carry over by themselves: share again to update. Device state, scenes and timers always stay in sync.',
			'share.messageIntro' => 'An invitation to my home in easyRemote:\n1. Install easyRemote\n2. Copy this whole message\n3. Open the app → \'I got a home invitation\'',
			'share.joinCta' => 'I got a home invitation',
			'share.joinCtaHint' => 'Someone shared their home with you',
			'share.joinTitle' => 'Join a home',
			'share.joinSubtitle' => 'Copy the whole message you got and come back here: it is pasted by itself. You can also paste it by hand.',
			'share.pasteHint' => 'Paste the message here',
			'share.join' => 'Join',
			'share.badCode' => 'No valid invitation code in the message. Ask the sender to send it again.',
			'programs.section' => 'Weekly programs',
			'programs.sectionHint' => 'E.g. Shabbat: which ACs turn on and off, and when, every week',
			'programs.create' => 'New program',
			'programs.edit' => 'Edit program',
			'programs.defaultName' => 'Shabbat',
			'programs.hint' => 'Pick days, and for each device when it turns on and off. The program repeats every week and can be switched on or off as a whole.',
			'programs.name' => 'Program name',
			'programs.days' => 'Days',
			'programs.devices' => 'Devices and times',
			'programs.noDevices' => 'No devices yet',
			'programs.addDevice' => 'Add device',
			'programs.on' => 'On',
			'programs.off' => 'Off',
			'programs.overnight' => 'next day',
			'programs.save' => 'Save',
			'programs.saved' => 'Program saved',
			'programs.incomplete' => 'A name, at least one day and one device are needed',
			'programs.summary' => ({required Object days, required Object n}) => '${days} · ${n} devices',
			'programs.addWindow' => 'Add on/off hours',
			'programs.removeDevice' => 'Remove device from program',
			'programs.pickDevices' => 'Choose devices',
			'energy.title' => 'Energy use',
			'energy.settingsSection' => 'Electricity',
			'energy.periods.day' => 'Day',
			'energy.periods.week' => 'Week',
			'energy.periods.month' => 'Month',
			'energy.periods.year' => 'Year',
			'energy.months.0' => 'January',
			'energy.months.1' => 'February',
			'energy.months.2' => 'March',
			'energy.months.3' => 'April',
			'energy.months.4' => 'May',
			'energy.months.5' => 'June',
			'energy.months.6' => 'July',
			'energy.months.7' => 'August',
			'energy.months.8' => 'September',
			'energy.months.9' => 'October',
			'energy.months.10' => 'November',
			'energy.months.11' => 'December',
			'energy.soFar' => 'So far',
			'energy.homeTotal' => 'Home total',
			'energy.partial' => 'Partial data — Smart Life only has the last week here',
			'energy.noData' => 'No usage data',
			'energy.enableStats' => 'To see months and years, enable the Data Statistics service for this account in your Tuya IoT Platform project.',
			'energy.price' => 'Price per kWh',
			'energy.priceValue' => ({required Object value}) => '${value} ag',
			'energy.priceUnit' => 'agorot per kWh, VAT included',
			'energy.priceHint' => 'The residential tariff changes in January and July. Since 1.7.2026: 63.52 ag.',
			'energy.priceInvalid' => 'Enter a price in agorot, e.g. 63.52',
			'energy.includeInTotal' => 'Include in total',
			'energy.excluded' => 'Not in total',
			'energy.today' => 'Today',
			'energy.thisMonth' => 'This month',
			'energy.kwh' => 'kWh',
			'energy.empty' => 'No devices measure consumption',
			'energy.emptyHint' => 'Devices that report energy (kWh) will appear here.',
			'energy.share' => ({required Object percent}) => '${percent}% of home',
			'energy.previous' => 'Previous period',
			'energy.next' => 'Next period',
			_ => null,
		};
	}
}
