import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Fantasy'**
  String get appTitle;

  /// No description provided for @homeTitle.
  ///
  /// In en, this message translates to:
  /// **'Football predictions'**
  String get homeTitle;

  /// No description provided for @homeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Play with your friends and see who knows the most'**
  String get homeSubtitle;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @myGroups.
  ///
  /// In en, this message translates to:
  /// **'My groups'**
  String get myGroups;

  /// No description provided for @countries.
  ///
  /// In en, this message translates to:
  /// **'Countries'**
  String get countries;

  /// No description provided for @country.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get country;

  /// No description provided for @teams.
  ///
  /// In en, this message translates to:
  /// **'Teams'**
  String get teams;

  /// No description provided for @team.
  ///
  /// In en, this message translates to:
  /// **'Team'**
  String get team;

  /// No description provided for @tournaments.
  ///
  /// In en, this message translates to:
  /// **'Tournaments'**
  String get tournaments;

  /// No description provided for @tournament.
  ///
  /// In en, this message translates to:
  /// **'Tournament'**
  String get tournament;

  /// No description provided for @matches.
  ///
  /// In en, this message translates to:
  /// **'Matches'**
  String get matches;

  /// No description provided for @match.
  ///
  /// In en, this message translates to:
  /// **'Match'**
  String get match;

  /// No description provided for @users.
  ///
  /// In en, this message translates to:
  /// **'Users'**
  String get users;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get login;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logout;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get register;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'My profile'**
  String get profile;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @currentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get currentPassword;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPassword;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPassword;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get changePassword;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot your password?'**
  String get forgotPassword;

  /// No description provided for @recoverPassword.
  ///
  /// In en, this message translates to:
  /// **'Recover password'**
  String get recoverPassword;

  /// No description provided for @resendConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Resend confirmation email'**
  String get resendConfirmation;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @firstName.
  ///
  /// In en, this message translates to:
  /// **'First name'**
  String get firstName;

  /// No description provided for @lastName.
  ///
  /// In en, this message translates to:
  /// **'Last name'**
  String get lastName;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phoneNumber;

  /// No description provided for @photo.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get photo;

  /// No description provided for @image.
  ///
  /// In en, this message translates to:
  /// **'Image'**
  String get image;

  /// No description provided for @chooseImage.
  ///
  /// In en, this message translates to:
  /// **'Choose image'**
  String get chooseImage;

  /// No description provided for @camera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get camera;

  /// No description provided for @gallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get gallery;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @create.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get create;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @noRecords.
  ///
  /// In en, this message translates to:
  /// **'No records'**
  String get noRecords;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @remarks.
  ///
  /// In en, this message translates to:
  /// **'Remarks'**
  String get remarks;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @inactive.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get inactive;

  /// No description provided for @activate.
  ///
  /// In en, this message translates to:
  /// **'Activate'**
  String get activate;

  /// No description provided for @deactivate.
  ///
  /// In en, this message translates to:
  /// **'Deactivate'**
  String get deactivate;

  /// No description provided for @code.
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get code;

  /// No description provided for @admin.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get admin;

  /// No description provided for @members.
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get members;

  /// No description provided for @joinGroup.
  ///
  /// In en, this message translates to:
  /// **'Join group'**
  String get joinGroup;

  /// No description provided for @join.
  ///
  /// In en, this message translates to:
  /// **'Join'**
  String get join;

  /// No description provided for @groupCode.
  ///
  /// In en, this message translates to:
  /// **'Group code'**
  String get groupCode;

  /// No description provided for @newGroup.
  ///
  /// In en, this message translates to:
  /// **'New group'**
  String get newGroup;

  /// No description provided for @editGroup.
  ///
  /// In en, this message translates to:
  /// **'Edit group'**
  String get editGroup;

  /// No description provided for @groupCreated.
  ///
  /// In en, this message translates to:
  /// **'Group {name} created. Invitation code: {code}'**
  String groupCreated(Object code, Object name);

  /// No description provided for @copyCode.
  ///
  /// In en, this message translates to:
  /// **'Copy invitation code'**
  String get copyCode;

  /// No description provided for @codeCopied.
  ///
  /// In en, this message translates to:
  /// **'Code {code} copied'**
  String codeCopied(Object code);

  /// No description provided for @joined.
  ///
  /// In en, this message translates to:
  /// **'You joined the group. The admin must activate you to predict.'**
  String get joined;

  /// No description provided for @membersCount.
  ///
  /// In en, this message translates to:
  /// **'Members: {count}'**
  String membersCount(Object count);

  /// No description provided for @teamsCount.
  ///
  /// In en, this message translates to:
  /// **'Teams: {count}'**
  String teamsCount(Object count);

  /// No description provided for @matchesCount.
  ///
  /// In en, this message translates to:
  /// **'Matches: {count}'**
  String matchesCount(Object count);

  /// No description provided for @predictions.
  ///
  /// In en, this message translates to:
  /// **'Predictions'**
  String get predictions;

  /// No description provided for @prediction.
  ///
  /// In en, this message translates to:
  /// **'Prediction'**
  String get prediction;

  /// No description provided for @positions.
  ///
  /// In en, this message translates to:
  /// **'Positions'**
  String get positions;

  /// No description provided for @points.
  ///
  /// In en, this message translates to:
  /// **'Points: {points}'**
  String points(Object points);

  /// No description provided for @balance.
  ///
  /// In en, this message translates to:
  /// **'Predictions balance'**
  String get balance;

  /// No description provided for @watchPredictions.
  ///
  /// In en, this message translates to:
  /// **'Watch predictions'**
  String get watchPredictions;

  /// No description provided for @realScore.
  ///
  /// In en, this message translates to:
  /// **'Real score'**
  String get realScore;

  /// No description provided for @predictedScore.
  ///
  /// In en, this message translates to:
  /// **'Predicted score'**
  String get predictedScore;

  /// No description provided for @userNotActive.
  ///
  /// In en, this message translates to:
  /// **'You are not active in this group yet'**
  String get userNotActive;

  /// No description provided for @locked.
  ///
  /// In en, this message translates to:
  /// **'This match is no longer open to predictions'**
  String get locked;

  /// No description provided for @localTeam.
  ///
  /// In en, this message translates to:
  /// **'Home team'**
  String get localTeam;

  /// No description provided for @visitorTeam.
  ///
  /// In en, this message translates to:
  /// **'Visitor team'**
  String get visitorTeam;

  /// No description provided for @goalsLocal.
  ///
  /// In en, this message translates to:
  /// **'Home goals'**
  String get goalsLocal;

  /// No description provided for @goalsVisitor.
  ///
  /// In en, this message translates to:
  /// **'Visitor goals'**
  String get goalsVisitor;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @time.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get time;

  /// No description provided for @matchActive.
  ///
  /// In en, this message translates to:
  /// **'Active match'**
  String get matchActive;

  /// No description provided for @newMatch.
  ///
  /// In en, this message translates to:
  /// **'New match'**
  String get newMatch;

  /// No description provided for @editMatch.
  ///
  /// In en, this message translates to:
  /// **'Edit match'**
  String get editMatch;

  /// No description provided for @closeMatch.
  ///
  /// In en, this message translates to:
  /// **'Close match'**
  String get closeMatch;

  /// No description provided for @closeMatchWarning.
  ///
  /// In en, this message translates to:
  /// **'The score will be final and points will be assigned.'**
  String get closeMatchWarning;

  /// No description provided for @addTeam.
  ///
  /// In en, this message translates to:
  /// **'Add team'**
  String get addTeam;

  /// No description provided for @squareImage.
  ///
  /// In en, this message translates to:
  /// **'Square image'**
  String get squareImage;

  /// No description provided for @confirmDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String confirmDelete(Object name);

  /// No description provided for @savedOk.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get savedOk;

  /// No description provided for @deletedOk.
  ///
  /// In en, this message translates to:
  /// **'Deleted'**
  String get deletedOk;

  /// No description provided for @emailSent.
  ///
  /// In en, this message translates to:
  /// **'Check your email and follow the instructions'**
  String get emailSent;

  /// No description provided for @registered.
  ///
  /// In en, this message translates to:
  /// **'Account created. Confirm it from the email we sent you.'**
  String get registered;

  /// No description provided for @passwordChanged.
  ///
  /// In en, this message translates to:
  /// **'Password changed'**
  String get passwordChanged;

  /// No description provided for @required.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get required;

  /// No description provided for @invalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Invalid email'**
  String get invalidEmail;

  /// No description provided for @passwordPolicy.
  ///
  /// In en, this message translates to:
  /// **'8 to 20 characters, with uppercase, lowercase, number and symbol'**
  String get passwordPolicy;

  /// No description provided for @passwordMin.
  ///
  /// In en, this message translates to:
  /// **'At least 6 characters'**
  String get passwordMin;

  /// No description provided for @passwordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordMismatch;

  /// No description provided for @invalidNumber.
  ///
  /// In en, this message translates to:
  /// **'Invalid number'**
  String get invalidNumber;

  /// No description provided for @errorNetwork.
  ///
  /// In en, this message translates to:
  /// **'Cannot reach the server'**
  String get errorNetwork;

  /// No description provided for @errorUnexpected.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get errorUnexpected;

  /// No description provided for @errorForbidden.
  ///
  /// In en, this message translates to:
  /// **'You are not allowed to do this'**
  String get errorForbidden;

  /// No description provided for @errorUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'Your session expired, log in again'**
  String get errorUnauthorized;

  /// No description provided for @err001.
  ///
  /// In en, this message translates to:
  /// **'Record not found'**
  String get err001;

  /// No description provided for @err002.
  ///
  /// In en, this message translates to:
  /// **'Cannot be deleted because it has related records'**
  String get err002;

  /// No description provided for @err003.
  ///
  /// In en, this message translates to:
  /// **'The record already exists'**
  String get err003;

  /// No description provided for @err004.
  ///
  /// In en, this message translates to:
  /// **'The country is not valid'**
  String get err004;

  /// No description provided for @err005.
  ///
  /// In en, this message translates to:
  /// **'The team is not valid'**
  String get err005;

  /// No description provided for @err006.
  ///
  /// In en, this message translates to:
  /// **'Incorrect email or password'**
  String get err006;

  /// No description provided for @err007.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts, your account is blocked. Try again in 5 minutes'**
  String get err007;

  /// No description provided for @err008.
  ///
  /// In en, this message translates to:
  /// **'The user has not been enabled, follow the instructions in the email'**
  String get err008;

  /// No description provided for @err009.
  ///
  /// In en, this message translates to:
  /// **'The tournament is not valid'**
  String get err009;

  /// No description provided for @err010.
  ///
  /// In en, this message translates to:
  /// **'The home team is not valid'**
  String get err010;

  /// No description provided for @err011.
  ///
  /// In en, this message translates to:
  /// **'The visitor team is not valid'**
  String get err011;

  /// No description provided for @err012.
  ///
  /// In en, this message translates to:
  /// **'The match is not valid'**
  String get err012;

  /// No description provided for @err013.
  ///
  /// In en, this message translates to:
  /// **'The user is not valid'**
  String get err013;

  /// No description provided for @err014.
  ///
  /// In en, this message translates to:
  /// **'The group is not valid'**
  String get err014;

  /// No description provided for @err015.
  ///
  /// In en, this message translates to:
  /// **'The group member is not valid'**
  String get err015;

  /// No description provided for @err016.
  ///
  /// In en, this message translates to:
  /// **'The prediction is not valid'**
  String get err016;

  /// No description provided for @err017.
  ///
  /// In en, this message translates to:
  /// **'The group code is not valid'**
  String get err017;

  /// No description provided for @err018.
  ///
  /// In en, this message translates to:
  /// **'This match is no longer open to predictions'**
  String get err018;

  /// No description provided for @err019.
  ///
  /// In en, this message translates to:
  /// **'You are not active in this group'**
  String get err019;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
