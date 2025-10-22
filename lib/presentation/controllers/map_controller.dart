import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import '../../data/models/report_model.dart';
import '../../data/services/report_service.dart';

class MapController extends GetxController {
  // Observable variables
  final RxList<ReportModel> reports = <ReportModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isLocationLoading = false.obs;
  final Rx<LatLng?> currentLocation = Rx<LatLng?>(null);
  final RxString errorMessage = ''.obs;

  // Map bounds for filtering reports
  final RxDouble northBound = 0.0.obs;
  final RxDouble southBound = 0.0.obs;
  final RxDouble eastBound = 0.0.obs;
  final RxDouble westBound = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    _getCurrentLocation();
  }

  // Get current location
  Future<void> _getCurrentLocation() async {
    try {
      isLocationLoading.value = true;
      errorMessage.value = '';

      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        errorMessage.value = 'Location services are disabled';
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          errorMessage.value = 'Location permissions are denied';
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        errorMessage.value = 'Location permissions are permanently denied';
        return;
      }

      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.medium,
      );

      currentLocation.value = LatLng(position.latitude, position.longitude);

      // Load nearby reports
      await loadNearbyReports();
    } catch (e) {
      errorMessage.value = 'Error getting location: $e';
    } finally {
      isLocationLoading.value = false;
    }
  }

  // Load reports near current location
  Future<void> loadNearbyReports() async {
    if (currentLocation.value == null) return;

    try {
      isLoading.value = true;
      errorMessage.value = '';

      final nearbyReports = await ReportService.getReportsByProximity(
        latitude: currentLocation.value!.latitude,
        longitude: currentLocation.value!.longitude,
        radiusKm: 10.0,
      );

      reports.value = nearbyReports;
    } catch (e) {
      errorMessage.value = 'Error loading reports: $e';
    } finally {
      isLoading.value = false;
    }
  }

  // Load reports within map bounds
  Future<void> loadReportsByBounds() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final boundsReports = await ReportService.getReportsByBounds(
        north: northBound.value,
        south: southBound.value,
        east: eastBound.value,
        west: westBound.value,
      );

      reports.value = boundsReports;
    } catch (e) {
      errorMessage.value = 'Error loading reports by bounds: $e';
    } finally {
      isLoading.value = false;
    }
  }

  // Load all reports
  Future<void> loadAllReports() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final allReports = await ReportService.getAllReports();
      reports.value = allReports;
    } catch (e) {
      errorMessage.value = 'Error loading all reports: $e';
    } finally {
      isLoading.value = false;
    }
  }

  // Add a new report
  Future<void> addReport(ReportModel report) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final newReport = await ReportService.createReport(report);
      reports.add(newReport);

      Get.snackbar(
        'Éxito',
        'Reporte creado correctamente',
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      errorMessage.value = 'Error creating report: $e';
      Get.snackbar(
        'Error',
        'No se pudo crear el reporte: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Update map bounds
  void updateMapBounds({
    required double north,
    required double south,
    required double east,
    required double west,
  }) {
    northBound.value = north;
    southBound.value = south;
    eastBound.value = east;
    westBound.value = west;
  }

  // Refresh reports
  Future<void> refreshReports() async {
    if (currentLocation.value != null) {
      await loadNearbyReports();
    } else {
      await loadAllReports();
    }
  }

  // Get category color
  String getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'bache':
        return '#EF4444';
      case 'carretera':
        return '#3B82F6';
      case 'retén':
        return '#F59E0B';
      case 'accidente':
        return '#DC2626';
      case 'basura':
        return '#10B981';
      case 'otro':
        return '#6B7280';
      default:
        return '#6B7280';
    }
  }

  // Get category icon
  String getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'bache':
        return '🕳️';
      case 'carretera':
        return '🛣️';
      case 'retén':
        return '🚧';
      case 'accidente':
        return '🚨';
      case 'basura':
        return '🗑️';
      case 'otro':
        return '📍';
      default:
        return '📍';
    }
  }
}
