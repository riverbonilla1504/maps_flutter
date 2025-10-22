import 'dart:math';
import '../models/report_model.dart';
import '../../core/config/supabase_config.dart';

class ReportService {
  static const String _tableName = 'reports';

  // Create a new report
  static Future<ReportModel> createReport(ReportModel report) async {
    try {
      final response = await SupabaseConfig.client
          .from(_tableName)
          .insert(report.toJson())
          .select()
          .single();

      return ReportModel.fromJson(response);
    } catch (e) {
      throw Exception('Error creating report: $e');
    }
  }

  // Get all reports
  static Future<List<ReportModel>> getAllReports() async {
    try {
      final response = await SupabaseConfig.client
          .from(_tableName)
          .select()
          .order('created_at', ascending: false);

      return (response as List)
          .map((json) => ReportModel.fromJson(json))
          .toList();
    } catch (e) {
      throw Exception('Error fetching reports: $e');
    }
  }

  // Get reports by proximity to a location
  static Future<List<ReportModel>> getReportsByProximity({
    required double latitude,
    required double longitude,
    double radiusKm = 10.0,
  }) async {
    try {
      // Using PostGIS function for proximity search
      final response = await SupabaseConfig.client
          .from(_tableName)
          .select()
          .order('created_at', ascending: false);

      final allReports = (response as List)
          .map((json) => ReportModel.fromJson(json))
          .toList();

      // Filter by proximity (simple distance calculation)
      final filteredReports = allReports.where((report) {
        final distance = _calculateDistance(
          latitude,
          longitude,
          report.latitude,
          report.longitude,
        );
        return distance <= radiusKm;
      }).toList();

      return filteredReports;
    } catch (e) {
      throw Exception('Error fetching reports by proximity: $e');
    }
  }

  // Get reports within bounds
  static Future<List<ReportModel>> getReportsByBounds({
    required double north,
    required double south,
    required double east,
    required double west,
  }) async {
    try {
      final response = await SupabaseConfig.client
          .from(_tableName)
          .select()
          .gte('latitude', south)
          .lte('latitude', north)
          .gte('longitude', west)
          .lte('longitude', east)
          .order('created_at', ascending: false);

      return (response as List)
          .map((json) => ReportModel.fromJson(json))
          .toList();
    } catch (e) {
      throw Exception('Error fetching reports by bounds: $e');
    }
  }

  // Get report by ID
  static Future<ReportModel?> getReportById(String id) async {
    try {
      final response = await SupabaseConfig.client
          .from(_tableName)
          .select()
          .eq('id', id)
          .maybeSingle();

      if (response == null) return null;
      return ReportModel.fromJson(response);
    } catch (e) {
      throw Exception('Error fetching report by ID: $e');
    }
  }

  // Update report
  static Future<ReportModel> updateReport(ReportModel report) async {
    try {
      final response = await SupabaseConfig.client
          .from(_tableName)
          .update(report.toJson())
          .eq('id', report.id)
          .select()
          .single();

      return ReportModel.fromJson(response);
    } catch (e) {
      throw Exception('Error updating report: $e');
    }
  }

  // Delete report
  static Future<void> deleteReport(String id) async {
    try {
      await SupabaseConfig.client.from(_tableName).delete().eq('id', id);
    } catch (e) {
      throw Exception('Error deleting report: $e');
    }
  }

  // Calculate distance between two points in kilometers
  static double _calculateDistance(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    const double earthRadius = 6371; // Earth's radius in kilometers

    final double dLat = _degreesToRadians(lat2 - lat1);
    final double dLon = _degreesToRadians(lon2 - lon1);

    final double a =
        sin(dLat / 2) * sin(dLat / 2) +
        cos(lat1) * cos(lat2) * sin(dLon / 2) * sin(dLon / 2);

    final double c = 2 * asin(sqrt(a));

    return earthRadius * c;
  }

  static double _degreesToRadians(double degrees) {
    return degrees * (3.14159265359 / 180);
  }
}
