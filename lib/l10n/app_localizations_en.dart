// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Fantasy';

  @override
  String get homeTitle => 'Football predictions';

  @override
  String get homeSubtitle =>
      'Play with your friends and see who knows the most';

  @override
  String get home => 'Home';

  @override
  String get myGroups => 'My groups';

  @override
  String get countries => 'Countries';

  @override
  String get country => 'Country';

  @override
  String get teams => 'Teams';

  @override
  String get team => 'Team';

  @override
  String get tournaments => 'Tournaments';

  @override
  String get tournament => 'Tournament';

  @override
  String get matches => 'Matches';

  @override
  String get match => 'Match';

  @override
  String get users => 'Users';

  @override
  String get login => 'Log in';

  @override
  String get logout => 'Log out';

  @override
  String get register => 'Sign up';

  @override
  String get profile => 'My profile';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get currentPassword => 'Current password';

  @override
  String get newPassword => 'New password';

  @override
  String get confirmPassword => 'Confirm password';

  @override
  String get changePassword => 'Change password';

  @override
  String get forgotPassword => 'Forgot your password?';

  @override
  String get recoverPassword => 'Recover password';

  @override
  String get resendConfirmation => 'Resend confirmation email';

  @override
  String get send => 'Send';

  @override
  String get firstName => 'First name';

  @override
  String get lastName => 'Last name';

  @override
  String get phoneNumber => 'Phone';

  @override
  String get photo => 'Photo';

  @override
  String get image => 'Image';

  @override
  String get chooseImage => 'Choose image';

  @override
  String get camera => 'Camera';

  @override
  String get gallery => 'Gallery';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get edit => 'Edit';

  @override
  String get create => 'New';

  @override
  String get retry => 'Retry';

  @override
  String get search => 'Search';

  @override
  String get noRecords => 'No records';

  @override
  String get name => 'Name';

  @override
  String get remarks => 'Remarks';

  @override
  String get active => 'Active';

  @override
  String get inactive => 'Inactive';

  @override
  String get activate => 'Activate';

  @override
  String get deactivate => 'Deactivate';

  @override
  String get code => 'Code';

  @override
  String get admin => 'Admin';

  @override
  String get members => 'Members';

  @override
  String get joinGroup => 'Join group';

  @override
  String get join => 'Join';

  @override
  String get groupCode => 'Group code';

  @override
  String get newGroup => 'New group';

  @override
  String get editGroup => 'Edit group';

  @override
  String groupCreated(Object code, Object name) {
    return 'Group $name created. Invitation code: $code';
  }

  @override
  String get copyCode => 'Copy invitation code';

  @override
  String codeCopied(Object code) {
    return 'Code $code copied';
  }

  @override
  String get joined =>
      'You joined the group. The admin must activate you to predict.';

  @override
  String membersCount(Object count) {
    return 'Members: $count';
  }

  @override
  String teamsCount(Object count) {
    return 'Teams: $count';
  }

  @override
  String matchesCount(Object count) {
    return 'Matches: $count';
  }

  @override
  String get predictions => 'Predictions';

  @override
  String get prediction => 'Prediction';

  @override
  String get positions => 'Positions';

  @override
  String points(Object points) {
    return 'Points: $points';
  }

  @override
  String get balance => 'Predictions balance';

  @override
  String get watchPredictions => 'Watch predictions';

  @override
  String get realScore => 'Real score';

  @override
  String get predictedScore => 'Predicted score';

  @override
  String get userNotActive => 'You are not active in this group yet';

  @override
  String get locked => 'This match is no longer open to predictions';

  @override
  String get localTeam => 'Home team';

  @override
  String get visitorTeam => 'Visitor team';

  @override
  String get goalsLocal => 'Home goals';

  @override
  String get goalsVisitor => 'Visitor goals';

  @override
  String get date => 'Date';

  @override
  String get time => 'Time';

  @override
  String get matchActive => 'Active match';

  @override
  String get newMatch => 'New match';

  @override
  String get editMatch => 'Edit match';

  @override
  String get closeMatch => 'Close match';

  @override
  String get closeMatchWarning =>
      'The score will be final and points will be assigned.';

  @override
  String get addTeam => 'Add team';

  @override
  String get squareImage => 'Square image';

  @override
  String confirmDelete(Object name) {
    return 'Delete $name?';
  }

  @override
  String get savedOk => 'Saved';

  @override
  String get deletedOk => 'Deleted';

  @override
  String get emailSent => 'Check your email and follow the instructions';

  @override
  String get registered =>
      'Account created. Confirm it from the email we sent you.';

  @override
  String get passwordChanged => 'Password changed';

  @override
  String get required => 'This field is required';

  @override
  String get invalidEmail => 'Invalid email';

  @override
  String get passwordPolicy =>
      '8 to 20 characters, with uppercase, lowercase, number and symbol';

  @override
  String get passwordMin => 'At least 6 characters';

  @override
  String get passwordMismatch => 'Passwords do not match';

  @override
  String get invalidNumber => 'Invalid number';

  @override
  String get errorNetwork => 'Cannot reach the server';

  @override
  String get errorUnexpected => 'Something went wrong';

  @override
  String get errorForbidden => 'You are not allowed to do this';

  @override
  String get errorUnauthorized => 'Your session expired, log in again';

  @override
  String get err001 => 'Record not found';

  @override
  String get err002 => 'Cannot be deleted because it has related records';

  @override
  String get err003 => 'The record already exists';

  @override
  String get err004 => 'The country is not valid';

  @override
  String get err005 => 'The team is not valid';

  @override
  String get err006 => 'Incorrect email or password';

  @override
  String get err007 =>
      'Too many attempts, your account is blocked. Try again in 5 minutes';

  @override
  String get err008 =>
      'The user has not been enabled, follow the instructions in the email';

  @override
  String get err009 => 'The tournament is not valid';

  @override
  String get err010 => 'The home team is not valid';

  @override
  String get err011 => 'The visitor team is not valid';

  @override
  String get err012 => 'The match is not valid';

  @override
  String get err013 => 'The user is not valid';

  @override
  String get err014 => 'The group is not valid';

  @override
  String get err015 => 'The group member is not valid';

  @override
  String get err016 => 'The prediction is not valid';

  @override
  String get err017 => 'The group code is not valid';

  @override
  String get err018 => 'This match is no longer open to predictions';

  @override
  String get err019 => 'You are not active in this group';
}
