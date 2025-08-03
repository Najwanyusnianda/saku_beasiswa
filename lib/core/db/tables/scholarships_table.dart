import 'package:drift/drift.dart';

/// Scholarships table for storing scholarship data with optimized filtering columns
/// and full JSON data for detailed views
class Scholarships extends Table {
  /// Primary key
  IntColumn get id => integer().autoIncrement()();

  /// Unique identifier from the JSON file (e.g., "scholarship_001")
  TextColumn get jsonId => text().unique()();

  /// Scholarship title for quick display and search
  TextColumn get title => text()();

  /// Provider/Organization name (e.g., "University of Melbourne")
  TextColumn get provider => text().withLength(min: 1, max: 255)();

  /// Provider logo URL (e.g., "https://example.com/logo.png")
  TextColumn get providerLogo => text().nullable()();

  /// Provider country for filtering (e.g., "Australia", "United States")
  TextColumn get providerCountry => text().withLength(min: 1, max: 255)();

  /// Application deadline for sorting and filtering
  DateTimeColumn get applicationDeadline => dateTime()();

  /// Funding type for filtering (e.g., "Full Scholarship", "Partial Funding")
  TextColumn get fundingType => text()();



  /// Minimum GPA requirement for quick filtering
  RealColumn get minGpa => real().nullable()();

  /// Language requirements as JSON string
  /// (e.g., '{"IELTS": 6.5, "TOEFL": 90}')
  TextColumn get languageRequirements => text().nullable()();

  /// Store the entire JSON object for the detail view
  /// This contains all the rich, nested data from the original JSON
  TextColumn get fullData => text()();

  /// Whether this scholarship is part of the core set (loaded at startup)
  BoolColumn get isCore => boolean().withDefault(const Constant(false))();

  /// When this record was created in the database
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  /// When this record was last updated
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}
