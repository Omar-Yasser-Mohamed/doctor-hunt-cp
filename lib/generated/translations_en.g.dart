///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

part of 'translations.g.dart';

// Path: <root>
typedef TranslationsEn = Translations; // ignore: unused_element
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
		    locale: AppLocale.en,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <en>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	dynamic operator[](String key) => _meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations

	/// en: 'Doctor Hunt'
	String get appName => 'Doctor Hunt';

	/// en: 'Patient'
	String get patient => 'Patient';

	/// en: 'Admin'
	String get admin => 'Admin';

	/// en: 'Continue'
	String get kContinue => 'Continue';

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Save'
	String get save => 'Save';

	/// en: 'Delete'
	String get delete => 'Delete';

	/// en: 'Retry'
	String get retry => 'Retry';

	/// en: 'Search'
	String get search => 'Search';

	/// en: 'Next'
	String get next => 'Next';

	/// en: 'Skip'
	String get skip => 'Skip';

	/// en: 'Live'
	String get live => 'Live';

	/// en: 'hour'
	String get hour => 'hour';

	/// en: 'Book Now'
	String get bookNow => 'Book Now';

	/// en: 'Confirm'
	String get confirm => 'Confirm';

	/// en: 'OR'
	String get or => 'OR';

	/// en: 'Done'
	String get done => 'Done';

	/// en: 'Get Started'
	String get getStarted => 'Get Started';

	/// en: 'Find Trusted Doctors'
	String get findTrustedDoctors => 'Find Trusted Doctors';

	/// en: 'Contrary to popular belief, Lorem Ipsum is not simply random text. It has roots in a piece of it over 2000 years old.'
	String get findTrustedDoctorsDescription => 'Contrary to popular belief, Lorem Ipsum is not simply random text. It has roots in a piece of it over 2000 years old.';

	/// en: 'Choose Best Doctors'
	String get chooseBestDoctors => 'Choose Best Doctors';

	/// en: 'Contrary to popular belief, Lorem Ipsum is not simply random text. It has roots in a piece of it over 2000 years old.'
	String get chooseBestDoctorsDescription => 'Contrary to popular belief, Lorem Ipsum is not simply random text. It has roots in a piece of it over 2000 years old.';

	/// en: 'Easy Appointments'
	String get easyAppointments => 'Easy Appointments';

	/// en: 'Contrary to popular belief, Lorem Ipsum is not simply random text. It has roots in a piece of it over 2000 years old.'
	String get easyAppointmentsDescription => 'Contrary to popular belief, Lorem Ipsum is not simply random text. It has roots in a piece of it over 2000 years old.';

	/// en: 'Choose Your Role'
	String get chooseYourRole => 'Choose Your Role';

	/// en: 'The selected role determines the experience and available features.'
	String get chooseYourRoleDescription => 'The selected role determines the experience and available features.';

	/// en: 'Find doctors, book appointments, and manage your medical records.'
	String get patientDescription => 'Find doctors, book appointments, and manage your medical records.';

	/// en: 'Manage doctors, appointments, users, and the platform.'
	String get adminDescription => 'Manage doctors, appointments, users, and the platform.';

	/// en: 'Login'
	String get login => 'Login';

	/// en: 'Register'
	String get register => 'Register';

	/// en: 'Name'
	String get name => 'Name';

	/// en: 'Email'
	String get email => 'Email';

	/// en: 'Password'
	String get password => 'Password';

	/// en: 'Forgot Password'
	String get forgotPassword => 'Forgot Password';

	/// en: 'Google'
	String get google => 'Google';

	/// en: 'Facebook'
	String get facebook => 'Facebook';

	/// en: 'Welcome back'
	String get welcomeBack => 'Welcome back';

	/// en: 'Join us to start searching'
	String get joinUsToStartSearching => 'Join us to start searching';

	/// en: 'You can search course, apply course and find scholarship for abroad studies'
	String get youCanSearchCourseApplyCourseAndFindScholarshipForAbroadStudies => 'You can search course, apply course and find scholarship for abroad studies';

	/// en: 'Don’t have an account?'
	String get dontHaveAnAccount => 'Don’t have an account?';

	/// en: 'Join us'
	String get joinUs => 'Join us';

	/// en: 'Have an account?'
	String get haveAnAccount => 'Have an account?';

	/// en: 'Log in'
	String get logIn => 'Log in';

	/// en: 'I agree with the Terms of Service & Privacy Policy'
	String get agreeToTerms => 'I agree with the Terms of Service & Privacy Policy';

	/// en: 'Sign Up'
	String get signUp => 'Sign Up';

	/// en: 'Enter your email for the verification proccesss, we will send 6 digits code to your email.'
	String get forgotPasswordDescription => 'Enter your email for the verification proccesss, we will send 6 digits code to your email.';

	/// en: 'Enter 6 Digits Code'
	String get enterDigitsCode => 'Enter 6 Digits Code';

	/// en: 'Enter the 6 digits code that you received on your email.'
	String get enterDigitsDescription => 'Enter the 6 digits code that you received on your email.';

	/// en: 'Reset Password'
	String get resetPassword => 'Reset Password';

	/// en: 'New Password'
	String get newPassword => 'New Password';

	/// en: 'Re-enter Password'
	String get reEnterPassword => 'Re-enter Password';

	/// en: 'Update Password'
	String get updatePassword => 'Update Password';

	/// en: 'Set the new password for your account so you can login and access all the features.'
	String get resetPasswordDescription => 'Set the new password for your account so you can login and access all the features.';

	/// en: 'Code'
	String get code => 'Code';

	/// en: 'Current Password'
	String get currentPassword => 'Current Password';

	/// en: 'Confirm New Password'
	String get confirmNewPassword => 'Confirm New Password';

	/// en: 'Enter your current password and choose a strong new password.'
	String get changePasswordDescription => 'Enter your current password and choose a strong new password.';

	/// en: 'Password changed successfully'
	String get passwordChangedSuccessfully => 'Password changed successfully';

	late final Translations$validations$en validations = Translations$validations$en.internal(_root);
	late final Translations$errors$en errors = Translations$errors$en.internal(_root);

	/// en: 'Pick Location'
	String get pickLocation => 'Pick Location';

	/// en: 'Search places...'
	String get searchPlaces => 'Search places...';

	/// en: 'Confirm Location'
	String get confirmLocation => 'Confirm Location';

	/// en: 'Tap on map to select location'
	String get tapToSelectLocation => 'Tap on map to select location';

	/// en: 'Loading...'
	String get loading => 'Loading...';

	/// en: 'Hi $name!'
	String hi({required Object name}) => 'Hi ${name}!';

	/// en: 'Find Your Doctor'
	String get findYourDoctor => 'Find Your Doctor';

	/// en: 'Live Doctors'
	String get liveDoctors => 'Live Doctors';

	/// en: 'Popular Doctors'
	String get popularDoctors => 'Popular Doctors';

	/// en: 'Top Rated Doctors'
	String get topRatedDoctors => 'Top Rated Doctors';

	/// en: 'See All'
	String get seeAll => 'See All';

	/// en: 'Doctor Details'
	String get doctorDetails => 'Doctor Details';

	/// en: 'Runing'
	String get runing => 'Runing';

	/// en: 'Ongoing'
	String get ongoing => 'Ongoing';

	/// en: 'Services'
	String get services => 'Services';

	/// en: 'Patient care should be the number one priority.'
	String get doctorService1 => 'Patient care should be the number one priority.';

	/// en: 'If you run your practice you know how frustrating.'
	String get doctorService2 => 'If you run your practice you know how frustrating.';

	/// en: 'That’s why some of appointment reminder system.'
	String get doctorService3 => 'That’s why some of appointment reminder system.';

	/// en: 'Find Doctors'
	String get findDoctors => 'Find Doctors';

	/// en: 'Next Available'
	String get nextAvailable => 'Next Available';

	/// en: 'Tomorrow'
	String get tomorrow => 'Tomorrow';

	/// en: 'Years experience'
	String get yearsExperience => 'Years experience';

	/// en: 'Patient Stories'
	String get patientStories => 'Patient Stories';

	/// en: 'Appointment'
	String get appointment => 'Appointment';

	/// en: 'Available Times'
	String get availableTimes => 'Available Times';

	/// en: 'Reminder Me Before'
	String get reminderMeBefore => 'Reminder Me Before';

	/// en: 'Minit'
	String get minit => 'Minit';

	/// en: 'No Slots Available'
	String get noSlotsAvailable => 'No Slots Available';

	/// en: 'Next Availability On'
	String get nextAvailabilityOn => 'Next Availability On';

	/// en: 'Contact Clinic'
	String get contactClinic => 'Contact Clinic';

	/// en: 'Your Appointment Successful'
	String get appointmentSuccessful => 'Your Appointment Successful';

	/// en: 'Thank You !'
	String get thankYou => 'Thank You !';

	/// en: 'You booked an appointment with $doctorName on $date, at $time'
	String appointmentSuccessfulDescription({required Object doctorName, required Object date, required Object time}) => 'You booked an appointment with ${doctorName} on ${date}, at ${time}';

	/// en: 'Edit your appointment'
	String get editYourAppointment => 'Edit your appointment';

	/// en: 'Password reset successfully'
	String get passwordResetSuccess => 'Password reset successfully';

	/// en: 'Doctors'
	String get doctors => 'Doctors';

	/// en: 'Settings'
	String get settings => 'Settings';

	/// en: 'Appointments'
	String get appointments => 'Appointments';

	/// en: 'Add Doctor'
	String get addDoctor => 'Add Doctor';

	/// en: 'Total Doctors'
	String get totalDoctors => 'Total Doctors';

	/// en: 'Active Doctors'
	String get activeDoctors => 'Active Doctors';

	/// en: 'Search Doctors...'
	String get searchDoctors => 'Search Doctors...';

	/// en: 'Active'
	String get active => 'Active';

	/// en: 'Inactive'
	String get inactive => 'Inactive';

	/// en: 'Reviews'
	String get reviews => 'Reviews';

	/// en: 'Dentist'
	String get dentist => 'Dentist';

	/// en: 'Cardiologist'
	String get cardiologist => 'Cardiologist';

	/// en: 'Ophthalmologist'
	String get ophthalmologist => 'Ophthalmologist';

	/// en: 'Dermatologist'
	String get dermatologist => 'Dermatologist';

	/// en: 'All'
	String get all => 'All';

	/// en: 'No Doctors Found'
	String get noDoctorsFound => 'No Doctors Found';

	/// en: 'There are currently no doctors registered on Doctor Hunt. Add your first doctor to get started.'
	String get noDoctorsFoundDescription => 'There are currently no doctors registered on Doctor Hunt. Add your first doctor to get started.';

	/// en: 'Specialty'
	String get specialty => 'Specialty';

	/// en: 'Consultation Fee'
	String get consultationFee => 'Consultation Fee';

	/// en: 'Rating'
	String get rating => 'Rating';

	/// en: 'Edit Doctor'
	String get editDoctor => 'Edit Doctor';

	/// en: 'Manage Availability'
	String get manageAvailability => 'Manage Availability';

	/// en: 'Create Doctor'
	String get createDoctor => 'Create Doctor';

	/// en: 'Doctor Name'
	String get doctorName => 'Doctor Name';

	/// en: 'e.g. Dr. Ahmed Ali'
	String get doctorNameHint => 'e.g. Dr. Ahmed Ali';

	/// en: 'Select specialty'
	String get selectSpecialty => 'Select specialty';

	/// en: 'e.g. \$28.00'
	String get consultationFeeHint => 'e.g. \$28.00';

	/// en: 'Add photo'
	String get addPhoto => 'Add photo';

	/// en: 'Doctor Created Successfully!'
	String get doctorCreatedSuccessfully => 'Doctor Created Successfully!';

	/// en: 'Doctor profile has been added to Doctor Hunt.'
	String get doctorCreatedSuccessfullyDescription => 'Doctor profile has been added to Doctor Hunt.';

	/// en: 'Take a photo'
	String get takeAPhoto => 'Take a photo';

	/// en: 'From Gallery'
	String get fromGallery => 'From Gallery';

	/// en: 'Please select doctor image'
	String get pleaseSelectDoctorImage => 'Please select doctor image';

	/// en: 'Save Changes'
	String get saveChanges => 'Save Changes';

	/// en: 'Delete Doctor'
	String get deleteDoctor => 'Delete Doctor';

	/// en: 'Delete Doctor?'
	String get deleteDoctorConfirmationTitle => 'Delete Doctor?';

	/// en: 'Are you sure you want to delete this doctor? This action cannot be undone.'
	String get deleteDoctorConfirmationMessage => 'Are you sure you want to delete this doctor? This action cannot be undone.';

	/// en: 'Doctor Status'
	String get doctorStatus => 'Doctor Status';

	/// en: 'Active & Available'
	String get activeAndAvailable => 'Active & Available';

	/// en: 'Inactive & Unavailable'
	String get inactiveAndUnavailable => 'Inactive & Unavailable';

	/// en: 'Tap photo to change'
	String get tapPhotoToChange => 'Tap photo to change';

	/// en: 'Doctor updated successfully!'
	String get doctorUpdatedSuccessfully => 'Doctor updated successfully!';

	/// en: 'Doctor deleted successfully!'
	String get doctorDeletedSuccessfully => 'Doctor deleted successfully!';

	/// en: 'Monday'
	String get monday => 'Monday';

	/// en: 'Tuesday'
	String get tuesday => 'Tuesday';

	/// en: 'Wednesday'
	String get wednesday => 'Wednesday';

	/// en: 'Thursday'
	String get thursday => 'Thursday';

	/// en: 'Friday'
	String get friday => 'Friday';

	/// en: 'Saturday'
	String get saturday => 'Saturday';

	/// en: 'Sunday'
	String get sunday => 'Sunday';

	/// en: 'Doctor Availability'
	String get doctorAvailability => 'Doctor Availability';

	/// en: 'Working Days'
	String get workingDays => 'Working Days';

	/// en: '$count days enabled'
	String daysEnabled({required Object count}) => '${count} days enabled';

	/// en: 'Working Hours'
	String get workingHours => 'Working Hours';

	/// en: 'Start Time'
	String get startTime => 'Start Time';

	/// en: 'End Time'
	String get endTime => 'End Time';

	/// en: 'Slot Duration'
	String get slotDuration => 'Slot Duration';

	/// en: 'Save Availability'
	String get saveAvailability => 'Save Availability';

	/// en: 'Doctor availability updated successfully!'
	String get availabilityUpdatedSuccessfully => 'Doctor availability updated successfully!';

	/// en: 'At least one working day must be selected'
	String get atLeastOneDayRequired => 'At least one working day must be selected';

	/// en: 'Start time must be before end time'
	String get startTimeMustBeBeforeEndTime => 'Start time must be before end time';

	/// en: '$minutes Minutes'
	String minutesDuration({required Object minutes}) => '${minutes} Minutes';

	/// en: 'Slot duration must be greater than 0'
	String get slotDurationMustBeGreaterThanZero => 'Slot duration must be greater than 0';

	/// en: 'Slot duration must be before end time'
	String get slotDurationMustBeBeforeEndTime => 'Slot duration must be before end time';

	/// en: 'At least one working day must be selected'
	String get atLeastOneWorkingDayMustBeSelected => 'At least one working day must be selected';

	/// en: 'Admin Profile'
	String get adminProfile => 'Admin Profile';

	/// en: 'Edit super admin details & permissions'
	String get adminProfileSubtitle => 'Edit super admin details & permissions';

	/// en: 'Change Password'
	String get changePassword => 'Change Password';

	/// en: 'Update master security credentials'
	String get changePasswordSubtitle => 'Update master security credentials';

	/// en: 'App Information'
	String get appInformation => 'App Information';

	/// en: 'Build version'
	String get buildVersion => 'Build version';

	/// en: 'Logout'
	String get logout => 'Logout';

	/// en: 'Log Out'
	String get logOut => 'Log Out';

	/// en: 'Edit Profile'
	String get editProfile => 'Edit Profile';

	/// en: 'Full Name'
	String get fullName => 'Full Name';

	/// en: 'Email Address'
	String get emailAddress => 'Email Address';

	/// en: 'Clinic Location'
	String get clinicLocation => 'Clinic Location';

	/// en: 'Ok'
	String get ok => 'Ok';

	/// en: 'Are you sure you want to logout?'
	String get logoutConfirmationMessage => 'Are you sure you want to logout?';

	/// en: 'Home'
	String get home => 'Home';

	/// en: 'Favorites'
	String get favorites => 'Favorites';

	/// en: 'My Appointments'
	String get myAppointments => 'My Appointments';

	/// en: 'Specialist'
	String get Specialist => 'Specialist';

	/// en: 'We couldn't find any doctors matching your search. Try searching with a different name or specialty.'
	String get noDoctorsSearchDescription => 'We couldn\'t find any doctors matching your search. Try searching with a different name or specialty.';

	/// en: 'Find Your Doctor'
	String get startSearchTitle => 'Find Your Doctor';

	/// en: 'Search by name to find the right doctor for you.'
	String get startSearchDescription => 'Search by name to find the right doctor for you.';

	/// en: 'No results found. Try a different name.'
	String get noSearchResultsDescription => 'No results found. Try a different name.';

	/// en: 'Profile updated successfully!'
	String get profileUpdatedSuccessfully => 'Profile updated successfully!';

	/// en: 'Account settings'
	String get accountSettings => 'Account settings';

	/// en: 'Notifications'
	String get notifications => 'Notifications';

	/// en: 'Manage push notification alerts'
	String get notificationsSubtitle => 'Manage push notification alerts';

	/// en: 'Please enable notifications from device settings.'
	String get notificationPermissionDenied => 'Please enable notifications from device settings.';

	/// en: 'Privacy Policy'
	String get privacyPolicy => 'Privacy Policy';

	/// en: 'Read our terms and privacy policy'
	String get privacyPolicySubtitle => 'Read our terms and privacy policy';

	/// en: 'More options'
	String get moreOptions => 'More options';

	/// en: 'Languages'
	String get languages => 'Languages';

	/// en: 'Doctor Hunt Apps Privacy Policy'
	String get doctorHuntPrivacyPolicyTitle => 'Doctor Hunt Apps Privacy Policy';

	/// en: 'There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour, or randomised words believable. It is a long established fact that reader will distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a moreIt is a long established fact that reader will distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more '
	String get privacyPolicyIntro => 'There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour, or randomised words believable. It is a long established fact that reader will distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a moreIt is a long established fact that reader will distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more ';

	/// en: 'The standard chunk of lorem Ipsum used since 1500s is reproduced below for those interested.'
	String get privacyPolicyPoint1 => 'The standard chunk of lorem Ipsum used since 1500s is reproduced below for those interested.';

	/// en: 'Sections 1.10.32 and 1.10.33 from "de Finibus Bonorum et Malorum. The point of using.'
	String get privacyPolicyPoint2 => 'Sections 1.10.32 and 1.10.33 from "de Finibus Bonorum et Malorum. The point of using.';

	/// en: 'Lorem Ipsum is that it has a moreIt is a long established fact that reader will distracted.'
	String get privacyPolicyPoint3 => 'Lorem Ipsum is that it has a moreIt is a long established fact that reader will distracted.';

	/// en: 'The point of using Lorem Ipsum is that it has a moreIt is a long established fact that reader will distracted.'
	String get privacyPolicyPoint4 => 'The point of using Lorem Ipsum is that it has a moreIt is a long established fact that reader will distracted.';

	/// en: 'It is a long established fact that reader distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a moreIt is a long established.'
	String get privacyPolicyOutro => 'It is a long established fact that reader distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a moreIt is a long established.';

	/// en: 'Profile'
	String get profile => 'Profile';

	/// en: 'Personal information'
	String get personalInformation => 'Personal information';

	/// en: 'Continue'
	String get continueButton => 'Continue';

	/// en: 'Favourite Doctors'
	String get favouriteDoctors => 'Favourite Doctors';

	/// en: 'Upcoming'
	String get upcoming => 'Upcoming';

	/// en: 'Completed'
	String get completed => 'Completed';

	/// en: 'Cancelled'
	String get cancelled => 'Cancelled';

	/// en: 'Please select an appointment slot'
	String get pleaseSelectAnAppointmentSlot => 'Please select an appointment slot';

	/// en: 'Select Language'
	String get selectLanguage => 'Select Language';

	/// en: 'Choose your preferred language'
	String get choosePreferredLanguage => 'Choose your preferred language';

	/// en: 'العربية'
	String get arabic => 'العربية';

	/// en: 'English'
	String get english => 'English';

	/// en: 'Arabic'
	String get arabicSubtitle => 'Arabic';

	/// en: 'English'
	String get englishSubtitle => 'English';

	/// en: 'No Favorite Doctors'
	String get noFavoriteDoctors => 'No Favorite Doctors';

	/// en: 'You haven't added any favorite doctors yet.'
	String get noFavoriteDoctorsDescription => 'You haven\'t added any favorite doctors yet.';

	/// en: 'Appointment Date'
	String get appointmentDate => 'Appointment Date';

	/// en: 'Appointment Time'
	String get appointmentTime => 'Appointment Time';

	/// en: 'View Details'
	String get viewDetails => 'View Details';

	/// en: 'Cancel Appointment'
	String get cancelAppointment => 'Cancel Appointment';

	/// en: 'Tap to rate your visit'
	String get tapToRateYourVisit => 'Tap to rate your visit';

	/// en: 'Rate Doctor'
	String get rateDoctor => 'Rate Doctor';

	/// en: 'No Appointments Yet'
	String get noAppointmentsYet => 'No Appointments Yet';

	/// en: 'You haven't booked any appointments yet.'
	String get youHaventBookedAnyAppointmentsYet => 'You haven\'t booked any appointments yet.';

	/// en: 'No Appointments Found'
	String get noAppointmentsFound => 'No Appointments Found';

	/// en: 'No appointments are currently scheduled. Check back later for updates.'
	String get noAppointmentsDescription => 'No appointments are currently scheduled. Check back later for updates.';

	/// en: 'Date'
	String get date => 'Date';

	/// en: 'Time'
	String get time => 'Time';

	/// en: 'Fee'
	String get fee => 'Fee';

	/// en: 'Mark as Completed'
	String get markAsCompleted => 'Mark as Completed';

	/// en: 'Appointment Details'
	String get appointmentDetails => 'Appointment Details';

	/// en: 'Doctor'
	String get doctor => 'Doctor';

	/// en: 'Yes, Cancel'
	String get yesCancel => 'Yes, Cancel';

	/// en: 'Are you sure you want to cancel this appointment?'
	String get cancelAppointmentConfirmation => 'Are you sure you want to cancel this appointment?';

	/// en: 'Appointment canceled successfully'
	String get appointmentCanceledSuccess => 'Appointment canceled successfully';

	/// en: 'Mark Appointment as Completed?'
	String get markAppointmentAsCompletedTitle => 'Mark Appointment as Completed?';

	/// en: 'Confirm that this appointment has been completed.'
	String get markAppointmentAsCompletedDescription => 'Confirm that this appointment has been completed.';

	/// en: 'Appointment marked as completed successfully'
	String get appointmentCompletedSuccess => 'Appointment marked as completed successfully';

	/// en: 'Your review has been submitted successfully.'
	String get reviewSubmittedSuccess => 'Your review has been submitted successfully.';

	/// en: 'Rate Your Visit'
	String get rateYourVisit => 'Rate Your Visit';

	/// en: 'Rate $name'
	String rateDoctorTitle({required Object name}) => 'Rate ${name}';

	/// en: 'How was your experience?'
	String get howWasYourExperience => 'How was your experience?';

	/// en: 'Write a review (optional)'
	String get writeAReviewOptional => 'Write a review (optional)';

	/// en: 'Share your experience with the doctor...'
	String get shareYourExperienceHint => 'Share your experience with the doctor...';

	/// en: 'Submit Review'
	String get submitReview => 'Submit Review';

	/// en: 'Thank you for rating'
	String get thankYouForRating => 'Thank you for rating';

	/// en: 'Show my review'
	String get showMyReview => 'Show my review';

	/// en: 'Patient Not Reviewed Yet'
	String get patientNotReviewedYet => 'Patient Not Reviewed Yet';

	/// en: 'Appointment Review'
	String get appointmentReview => 'Appointment Review';

	/// en: 'Mark all as read'
	String get markAllAsRead => 'Mark all as read';

	/// en: 'Mark read'
	String get markAsRead => 'Mark read';

	/// en: 'No Notifications Yet'
	String get noNotificationsTitle => 'No Notifications Yet';

	/// en: 'When you receive appointment updates or reminders, they will appear here.'
	String get noNotificationsSubtitle => 'When you receive appointment updates or reminders, they will appear here.';

	/// en: 'Just now'
	String get justNow => 'Just now';

	/// en: '${count}m ago'
	String minutesAgo({required Object count}) => '${count}m ago';

	/// en: '${count}h ago'
	String hoursAgo({required Object count}) => '${count}h ago';

	/// en: '${count}d ago'
	String daysAgo({required Object count}) => '${count}d ago';
}

// Path: validations
class Translations$validations$en {
	Translations$validations$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '$fieldName is required'
	String required({required Object fieldName}) => '${fieldName} is required';

	/// en: 'Email is required'
	String get emailRequired => 'Email is required';

	/// en: 'Please enter a valid email'
	String get invalidEmail => 'Please enter a valid email';

	/// en: 'Password is required'
	String get passwordRequired => 'Password is required';

	/// en: 'Password must be at least 8 characters'
	String get passwordMinLength => 'Password must be at least 8 characters';

	/// en: 'Password must contain at least one uppercase letter'
	String get passwordRequiresUppercase => 'Password must contain at least one uppercase letter';

	/// en: 'Password must contain at least one lowercase letter'
	String get passwordRequiresLowercase => 'Password must contain at least one lowercase letter';

	/// en: 'Password must contain at least one number'
	String get passwordRequiresNumber => 'Password must contain at least one number';

	/// en: 'Password must contain at least one special character'
	String get passwordRequiresSpecialCharacter => 'Password must contain at least one special character';

	/// en: 'Name is required'
	String get nameRequired => 'Name is required';

	/// en: 'Name must be at least 3 characters'
	String get nameMinLength => 'Name must be at least 3 characters';

	/// en: 'Confirm Password is required'
	String get confirmPasswordRequired => 'Confirm Password is required';

	/// en: 'Passwords do not match'
	String get passwordsDoNotMatch => 'Passwords do not match';

	/// en: '$fieldName must be greater than 0'
	String greaterThanZero({required Object fieldName}) => '${fieldName} must be greater than 0';
}

// Path: errors
class Translations$errors$en {
	Translations$errors$en.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Something went wrong, please try again.'
	String get unknown => 'Something went wrong, please try again.';

	/// en: 'No internet, please try again.'
	String get network => 'No internet, please try again.';

	/// en: 'Request timed out, please try again.'
	String get timeout => 'Request timed out, please try again.';

	/// en: 'Invalid request, please try again.'
	String get badRequest => 'Invalid request, please try again.';

	/// en: 'Please sign in and try again.'
	String get unauthorized => 'Please sign in and try again.';

	/// en: 'You don't have permission to do this.'
	String get forbidden => 'You don\'t have permission to do this.';

	/// en: 'The requested item was not found.'
	String get notFound => 'The requested item was not found.';

	/// en: 'This action could not be completed.'
	String get conflict => 'This action could not be completed.';

	/// en: 'Too many attempts, please try again later.'
	String get tooManyRequests => 'Too many attempts, please try again later.';

	/// en: 'Something went wrong, please try again.'
	String get serverError => 'Something went wrong, please try again.';

	/// en: 'Service is unavailable, please try again later.'
	String get serviceUnavailable => 'Service is unavailable, please try again later.';

	/// en: 'Invalid email or password.'
	String get invalidCredentials => 'Invalid email or password.';

	/// en: 'Email already exists.'
	String get emailAlreadyExists => 'Email already exists.';

	/// en: 'Please confirm your email.'
	String get emailNotConfirmed => 'Please confirm your email.';

	/// en: 'Password is too weak.'
	String get weakPassword => 'Password is too weak.';

	/// en: 'Account not found.'
	String get userNotFound => 'Account not found.';

	/// en: 'Your session has expired. Please sign in again.'
	String get sessionExpired => 'Your session has expired. Please sign in again.';

	/// en: 'Code expired, please try again.'
	String get otpExpired => 'Code expired, please try again.';

	/// en: 'Something went wrong, please try again.'
	String get databaseError => 'Something went wrong, please try again.';

	/// en: 'You don't have permission to do this.'
	String get permissionDenied => 'You don\'t have permission to do this.';

	/// en: 'Google sign-in failed, please try again.'
	String get googleSignInFailed => 'Google sign-in failed, please try again.';

	/// en: 'Invalid user role, please sign in again.'
	String get invalidRole => 'Invalid user role, please sign in again.';

	/// en: 'New password is the same as the old password'
	String get samePassword => 'New password is the same as the old password';

	/// en: 'Failed to pick image, please try again.'
	String get imagePickerFailed => 'Failed to pick image, please try again.';

	/// en: 'Location permission denied, please allow access.'
	String get locationPermissionDenied => 'Location permission denied, please allow access.';

	/// en: 'Location permission permanently denied. Please enable it from settings.'
	String get locationPermissionPermanentlyDenied => 'Location permission permanently denied. Please enable it from settings.';

	/// en: 'Location services are disabled on your device.'
	String get locationServiceDisabled => 'Location services are disabled on your device.';

	/// en: 'Could not find address for this location.'
	String get geocodingFailed => 'Could not find address for this location.';

	/// en: 'This time slot is no longer available.'
	String get slotUnavailable => 'This time slot is no longer available.';

	/// en: 'This doctor is currently unavailable.'
	String get doctorUnavailable => 'This doctor is currently unavailable.';

	/// en: 'Please select a valid appointment time.'
	String get invalidAppointmentTime => 'Please select a valid appointment time.';

	/// en: 'Appointment could not be cancelled.'
	String get appointmentCouldNotBeCancelled => 'Appointment could not be cancelled.';

	/// en: 'Appointment not found or access denied.'
	String get appointmentNotFound => 'Appointment not found or access denied.';

	/// en: 'You're not authorized to perform this action.'
	String get appointmentActionUnauthorized => 'You\'re not authorized to perform this action.';

	/// en: 'This appointment can't be marked as completed.'
	String get appointmentNotUpcoming => 'This appointment can\'t be marked as completed.';

	/// en: 'You can't complete an appointment before its scheduled time.'
	String get appointmentNotStarted => 'You can\'t complete an appointment before its scheduled time.';

	/// en: 'Please sign in with a patient account.'
	String get reviewUnauthorized => 'Please sign in with a patient account.';

	/// en: 'You can review the doctor after the appointment is completed.'
	String get reviewAppointmentNotCompleted => 'You can review the doctor after the appointment is completed.';

	/// en: 'You have already reviewed this appointment.'
	String get reviewAlreadyExists => 'You have already reviewed this appointment.';

	/// en: 'Please select a rating from 1 to 5 stars.'
	String get reviewInvalidRating => 'Please select a rating from 1 to 5 stars.';

	/// en: 'Couldn't submit your review. Please try again.'
	String get reviewSubmitFailed => 'Couldn\'t submit your review. Please try again.';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'appName' => 'Doctor Hunt',
			'patient' => 'Patient',
			'admin' => 'Admin',
			'kContinue' => 'Continue',
			'cancel' => 'Cancel',
			'save' => 'Save',
			'delete' => 'Delete',
			'retry' => 'Retry',
			'search' => 'Search',
			'next' => 'Next',
			'skip' => 'Skip',
			'live' => 'Live',
			'hour' => 'hour',
			'bookNow' => 'Book Now',
			'confirm' => 'Confirm',
			'or' => 'OR',
			'done' => 'Done',
			'getStarted' => 'Get Started',
			'findTrustedDoctors' => 'Find Trusted Doctors',
			'findTrustedDoctorsDescription' => 'Contrary to popular belief, Lorem Ipsum is not simply random text. It has roots in a piece of it over 2000 years old.',
			'chooseBestDoctors' => 'Choose Best Doctors',
			'chooseBestDoctorsDescription' => 'Contrary to popular belief, Lorem Ipsum is not simply random text. It has roots in a piece of it over 2000 years old.',
			'easyAppointments' => 'Easy Appointments',
			'easyAppointmentsDescription' => 'Contrary to popular belief, Lorem Ipsum is not simply random text. It has roots in a piece of it over 2000 years old.',
			'chooseYourRole' => 'Choose Your Role',
			'chooseYourRoleDescription' => 'The selected role determines the experience and available features.',
			'patientDescription' => 'Find doctors, book appointments, and manage your medical records.',
			'adminDescription' => 'Manage doctors, appointments, users, and the platform.',
			'login' => 'Login',
			'register' => 'Register',
			'name' => 'Name',
			'email' => 'Email',
			'password' => 'Password',
			'forgotPassword' => 'Forgot Password',
			'google' => 'Google',
			'facebook' => 'Facebook',
			'welcomeBack' => 'Welcome back',
			'joinUsToStartSearching' => 'Join us to start searching',
			'youCanSearchCourseApplyCourseAndFindScholarshipForAbroadStudies' => 'You can search course, apply course and find scholarship for abroad studies',
			'dontHaveAnAccount' => 'Don’t have an account?',
			'joinUs' => 'Join us',
			'haveAnAccount' => 'Have an account?',
			'logIn' => 'Log in',
			'agreeToTerms' => 'I agree with the Terms of Service & Privacy Policy',
			'signUp' => 'Sign Up',
			'forgotPasswordDescription' => 'Enter your email for the verification proccesss, we will send 6 digits code to your email.',
			'enterDigitsCode' => 'Enter 6 Digits Code',
			'enterDigitsDescription' => 'Enter the 6 digits code that you received on your email.',
			'resetPassword' => 'Reset Password',
			'newPassword' => 'New Password',
			'reEnterPassword' => 'Re-enter Password',
			'updatePassword' => 'Update Password',
			'resetPasswordDescription' => 'Set the new password for your account so you can login and access all the features.',
			'code' => 'Code',
			'currentPassword' => 'Current Password',
			'confirmNewPassword' => 'Confirm New Password',
			'changePasswordDescription' => 'Enter your current password and choose a strong new password.',
			'passwordChangedSuccessfully' => 'Password changed successfully',
			'validations.required' => ({required Object fieldName}) => '${fieldName} is required',
			'validations.emailRequired' => 'Email is required',
			'validations.invalidEmail' => 'Please enter a valid email',
			'validations.passwordRequired' => 'Password is required',
			'validations.passwordMinLength' => 'Password must be at least 8 characters',
			'validations.passwordRequiresUppercase' => 'Password must contain at least one uppercase letter',
			'validations.passwordRequiresLowercase' => 'Password must contain at least one lowercase letter',
			'validations.passwordRequiresNumber' => 'Password must contain at least one number',
			'validations.passwordRequiresSpecialCharacter' => 'Password must contain at least one special character',
			'validations.nameRequired' => 'Name is required',
			'validations.nameMinLength' => 'Name must be at least 3 characters',
			'validations.confirmPasswordRequired' => 'Confirm Password is required',
			'validations.passwordsDoNotMatch' => 'Passwords do not match',
			'validations.greaterThanZero' => ({required Object fieldName}) => '${fieldName} must be greater than 0',
			'errors.unknown' => 'Something went wrong, please try again.',
			'errors.network' => 'No internet, please try again.',
			'errors.timeout' => 'Request timed out, please try again.',
			'errors.badRequest' => 'Invalid request, please try again.',
			'errors.unauthorized' => 'Please sign in and try again.',
			'errors.forbidden' => 'You don\'t have permission to do this.',
			'errors.notFound' => 'The requested item was not found.',
			'errors.conflict' => 'This action could not be completed.',
			'errors.tooManyRequests' => 'Too many attempts, please try again later.',
			'errors.serverError' => 'Something went wrong, please try again.',
			'errors.serviceUnavailable' => 'Service is unavailable, please try again later.',
			'errors.invalidCredentials' => 'Invalid email or password.',
			'errors.emailAlreadyExists' => 'Email already exists.',
			'errors.emailNotConfirmed' => 'Please confirm your email.',
			'errors.weakPassword' => 'Password is too weak.',
			'errors.userNotFound' => 'Account not found.',
			'errors.sessionExpired' => 'Your session has expired. Please sign in again.',
			'errors.otpExpired' => 'Code expired, please try again.',
			'errors.databaseError' => 'Something went wrong, please try again.',
			'errors.permissionDenied' => 'You don\'t have permission to do this.',
			'errors.googleSignInFailed' => 'Google sign-in failed, please try again.',
			'errors.invalidRole' => 'Invalid user role, please sign in again.',
			'errors.samePassword' => 'New password is the same as the old password',
			'errors.imagePickerFailed' => 'Failed to pick image, please try again.',
			'errors.locationPermissionDenied' => 'Location permission denied, please allow access.',
			'errors.locationPermissionPermanentlyDenied' => 'Location permission permanently denied. Please enable it from settings.',
			'errors.locationServiceDisabled' => 'Location services are disabled on your device.',
			'errors.geocodingFailed' => 'Could not find address for this location.',
			'errors.slotUnavailable' => 'This time slot is no longer available.',
			'errors.doctorUnavailable' => 'This doctor is currently unavailable.',
			'errors.invalidAppointmentTime' => 'Please select a valid appointment time.',
			'errors.appointmentCouldNotBeCancelled' => 'Appointment could not be cancelled.',
			'errors.appointmentNotFound' => 'Appointment not found or access denied.',
			'errors.appointmentActionUnauthorized' => 'You\'re not authorized to perform this action.',
			'errors.appointmentNotUpcoming' => 'This appointment can\'t be marked as completed.',
			'errors.appointmentNotStarted' => 'You can\'t complete an appointment before its scheduled time.',
			'errors.reviewUnauthorized' => 'Please sign in with a patient account.',
			'errors.reviewAppointmentNotCompleted' => 'You can review the doctor after the appointment is completed.',
			'errors.reviewAlreadyExists' => 'You have already reviewed this appointment.',
			'errors.reviewInvalidRating' => 'Please select a rating from 1 to 5 stars.',
			'errors.reviewSubmitFailed' => 'Couldn\'t submit your review. Please try again.',
			'pickLocation' => 'Pick Location',
			'searchPlaces' => 'Search places...',
			'confirmLocation' => 'Confirm Location',
			'tapToSelectLocation' => 'Tap on map to select location',
			'loading' => 'Loading...',
			'hi' => ({required Object name}) => 'Hi ${name}!',
			'findYourDoctor' => 'Find Your Doctor',
			'liveDoctors' => 'Live Doctors',
			'popularDoctors' => 'Popular Doctors',
			'topRatedDoctors' => 'Top Rated Doctors',
			'seeAll' => 'See All',
			'doctorDetails' => 'Doctor Details',
			'runing' => 'Runing',
			'ongoing' => 'Ongoing',
			'services' => 'Services',
			'doctorService1' => 'Patient care should be the number one priority.',
			'doctorService2' => 'If you run your practice you know how frustrating.',
			'doctorService3' => 'That’s why some of appointment reminder system.',
			'findDoctors' => 'Find Doctors',
			'nextAvailable' => 'Next Available',
			'tomorrow' => 'Tomorrow',
			'yearsExperience' => 'Years experience',
			'patientStories' => 'Patient Stories',
			'appointment' => 'Appointment',
			'availableTimes' => 'Available Times',
			'reminderMeBefore' => 'Reminder Me Before',
			'minit' => 'Minit',
			'noSlotsAvailable' => 'No Slots Available',
			'nextAvailabilityOn' => 'Next Availability On',
			'contactClinic' => 'Contact Clinic',
			'appointmentSuccessful' => 'Your Appointment Successful',
			'thankYou' => 'Thank You !',
			'appointmentSuccessfulDescription' => ({required Object doctorName, required Object date, required Object time}) => 'You booked an appointment with ${doctorName} on ${date}, at ${time}',
			'editYourAppointment' => 'Edit your appointment',
			'passwordResetSuccess' => 'Password reset successfully',
			'doctors' => 'Doctors',
			'settings' => 'Settings',
			'appointments' => 'Appointments',
			'addDoctor' => 'Add Doctor',
			'totalDoctors' => 'Total Doctors',
			'activeDoctors' => 'Active Doctors',
			'searchDoctors' => 'Search Doctors...',
			'active' => 'Active',
			'inactive' => 'Inactive',
			'reviews' => 'Reviews',
			'dentist' => 'Dentist',
			'cardiologist' => 'Cardiologist',
			'ophthalmologist' => 'Ophthalmologist',
			'dermatologist' => 'Dermatologist',
			'all' => 'All',
			'noDoctorsFound' => 'No Doctors Found',
			'noDoctorsFoundDescription' => 'There are currently no doctors registered on Doctor Hunt. Add your first doctor to get started.',
			'specialty' => 'Specialty',
			'consultationFee' => 'Consultation Fee',
			'rating' => 'Rating',
			'editDoctor' => 'Edit Doctor',
			'manageAvailability' => 'Manage Availability',
			'createDoctor' => 'Create Doctor',
			'doctorName' => 'Doctor Name',
			'doctorNameHint' => 'e.g. Dr. Ahmed Ali',
			'selectSpecialty' => 'Select specialty',
			'consultationFeeHint' => 'e.g. \$28.00',
			'addPhoto' => 'Add photo',
			'doctorCreatedSuccessfully' => 'Doctor Created Successfully!',
			'doctorCreatedSuccessfullyDescription' => 'Doctor profile has been added to Doctor Hunt.',
			'takeAPhoto' => 'Take a photo',
			'fromGallery' => 'From Gallery',
			'pleaseSelectDoctorImage' => 'Please select doctor image',
			'saveChanges' => 'Save Changes',
			'deleteDoctor' => 'Delete Doctor',
			'deleteDoctorConfirmationTitle' => 'Delete Doctor?',
			'deleteDoctorConfirmationMessage' => 'Are you sure you want to delete this doctor? This action cannot be undone.',
			'doctorStatus' => 'Doctor Status',
			'activeAndAvailable' => 'Active & Available',
			'inactiveAndUnavailable' => 'Inactive & Unavailable',
			'tapPhotoToChange' => 'Tap photo to change',
			'doctorUpdatedSuccessfully' => 'Doctor updated successfully!',
			'doctorDeletedSuccessfully' => 'Doctor deleted successfully!',
			'monday' => 'Monday',
			'tuesday' => 'Tuesday',
			'wednesday' => 'Wednesday',
			'thursday' => 'Thursday',
			'friday' => 'Friday',
			'saturday' => 'Saturday',
			'sunday' => 'Sunday',
			'doctorAvailability' => 'Doctor Availability',
			'workingDays' => 'Working Days',
			'daysEnabled' => ({required Object count}) => '${count} days enabled',
			'workingHours' => 'Working Hours',
			'startTime' => 'Start Time',
			'endTime' => 'End Time',
			'slotDuration' => 'Slot Duration',
			'saveAvailability' => 'Save Availability',
			'availabilityUpdatedSuccessfully' => 'Doctor availability updated successfully!',
			'atLeastOneDayRequired' => 'At least one working day must be selected',
			'startTimeMustBeBeforeEndTime' => 'Start time must be before end time',
			'minutesDuration' => ({required Object minutes}) => '${minutes} Minutes',
			'slotDurationMustBeGreaterThanZero' => 'Slot duration must be greater than 0',
			'slotDurationMustBeBeforeEndTime' => 'Slot duration must be before end time',
			'atLeastOneWorkingDayMustBeSelected' => 'At least one working day must be selected',
			'adminProfile' => 'Admin Profile',
			'adminProfileSubtitle' => 'Edit super admin details & permissions',
			'changePassword' => 'Change Password',
			'changePasswordSubtitle' => 'Update master security credentials',
			'appInformation' => 'App Information',
			'buildVersion' => 'Build version',
			'logout' => 'Logout',
			'logOut' => 'Log Out',
			'editProfile' => 'Edit Profile',
			'fullName' => 'Full Name',
			'emailAddress' => 'Email Address',
			'clinicLocation' => 'Clinic Location',
			'ok' => 'Ok',
			'logoutConfirmationMessage' => 'Are you sure you want to logout?',
			'home' => 'Home',
			'favorites' => 'Favorites',
			'myAppointments' => 'My Appointments',
			'Specialist' => 'Specialist',
			'noDoctorsSearchDescription' => 'We couldn\'t find any doctors matching your search. Try searching with a different name or specialty.',
			'startSearchTitle' => 'Find Your Doctor',
			'startSearchDescription' => 'Search by name to find the right doctor for you.',
			'noSearchResultsDescription' => 'No results found. Try a different name.',
			'profileUpdatedSuccessfully' => 'Profile updated successfully!',
			'accountSettings' => 'Account settings',
			'notifications' => 'Notifications',
			'notificationsSubtitle' => 'Manage push notification alerts',
			'notificationPermissionDenied' => 'Please enable notifications from device settings.',
			'privacyPolicy' => 'Privacy Policy',
			'privacyPolicySubtitle' => 'Read our terms and privacy policy',
			'moreOptions' => 'More options',
			'languages' => 'Languages',
			'doctorHuntPrivacyPolicyTitle' => 'Doctor Hunt Apps Privacy Policy',
			'privacyPolicyIntro' => 'There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour, or randomised words believable. It is a long established fact that reader will distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a moreIt is a long established fact that reader will distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more ',
			'privacyPolicyPoint1' => 'The standard chunk of lorem Ipsum used since 1500s is reproduced below for those interested.',
			'privacyPolicyPoint2' => 'Sections 1.10.32 and 1.10.33 from "de Finibus Bonorum et Malorum. The point of using.',
			'privacyPolicyPoint3' => 'Lorem Ipsum is that it has a moreIt is a long established fact that reader will distracted.',
			'privacyPolicyPoint4' => 'The point of using Lorem Ipsum is that it has a moreIt is a long established fact that reader will distracted.',
			'privacyPolicyOutro' => 'It is a long established fact that reader distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a moreIt is a long established.',
			'profile' => 'Profile',
			'personalInformation' => 'Personal information',
			'continueButton' => 'Continue',
			'favouriteDoctors' => 'Favourite Doctors',
			'upcoming' => 'Upcoming',
			'completed' => 'Completed',
			'cancelled' => 'Cancelled',
			'pleaseSelectAnAppointmentSlot' => 'Please select an appointment slot',
			'selectLanguage' => 'Select Language',
			'choosePreferredLanguage' => 'Choose your preferred language',
			'arabic' => 'العربية',
			'english' => 'English',
			'arabicSubtitle' => 'Arabic',
			'englishSubtitle' => 'English',
			'noFavoriteDoctors' => 'No Favorite Doctors',
			'noFavoriteDoctorsDescription' => 'You haven\'t added any favorite doctors yet.',
			'appointmentDate' => 'Appointment Date',
			'appointmentTime' => 'Appointment Time',
			'viewDetails' => 'View Details',
			'cancelAppointment' => 'Cancel Appointment',
			'tapToRateYourVisit' => 'Tap to rate your visit',
			'rateDoctor' => 'Rate Doctor',
			'noAppointmentsYet' => 'No Appointments Yet',
			'youHaventBookedAnyAppointmentsYet' => 'You haven\'t booked any appointments yet.',
			'noAppointmentsFound' => 'No Appointments Found',
			'noAppointmentsDescription' => 'No appointments are currently scheduled. Check back later for updates.',
			'date' => 'Date',
			'time' => 'Time',
			'fee' => 'Fee',
			'markAsCompleted' => 'Mark as Completed',
			'appointmentDetails' => 'Appointment Details',
			'doctor' => 'Doctor',
			'yesCancel' => 'Yes, Cancel',
			'cancelAppointmentConfirmation' => 'Are you sure you want to cancel this appointment?',
			'appointmentCanceledSuccess' => 'Appointment canceled successfully',
			'markAppointmentAsCompletedTitle' => 'Mark Appointment as Completed?',
			'markAppointmentAsCompletedDescription' => 'Confirm that this appointment has been completed.',
			'appointmentCompletedSuccess' => 'Appointment marked as completed successfully',
			'reviewSubmittedSuccess' => 'Your review has been submitted successfully.',
			'rateYourVisit' => 'Rate Your Visit',
			'rateDoctorTitle' => ({required Object name}) => 'Rate ${name}',
			'howWasYourExperience' => 'How was your experience?',
			'writeAReviewOptional' => 'Write a review (optional)',
			'shareYourExperienceHint' => 'Share your experience with the doctor...',
			'submitReview' => 'Submit Review',
			'thankYouForRating' => 'Thank you for rating',
			'showMyReview' => 'Show my review',
			'patientNotReviewedYet' => 'Patient Not Reviewed Yet',
			'appointmentReview' => 'Appointment Review',
			'markAllAsRead' => 'Mark all as read',
			'markAsRead' => 'Mark read',
			'noNotificationsTitle' => 'No Notifications Yet',
			'noNotificationsSubtitle' => 'When you receive appointment updates or reminders, they will appear here.',
			'justNow' => 'Just now',
			'minutesAgo' => ({required Object count}) => '${count}m ago',
			'hoursAgo' => ({required Object count}) => '${count}h ago',
			'daysAgo' => ({required Object count}) => '${count}d ago',
			_ => null,
		};
	}
}
