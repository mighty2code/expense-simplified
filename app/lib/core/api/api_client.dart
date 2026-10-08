import 'package:expense_simplified/core/api/api_constants.dart';
import 'package:expense_simplified/core/api/rest_client/rest_client.dart';
import 'package:expense_simplified/core/constants/shared_pref_keys.dart';
import 'package:expense_simplified/core/navigation/route_helper.dart';
import 'package:expense_simplified/core/utils/toast_utils.dart';
import 'package:expense_simplified/config/routes/app_routes.dart';
import 'package:expense_simplified/data/datasources/local/shared_prefs.dart';

/// Singleton [RestClient] shared across all repositories.
/// Handles the global 401 → logout + redirect flow automatically.
class ApiClient {
  ApiClient._();

  static final RestClient instance = RestClient(
    baseUrl: ApiConstants.baseUrl,
    onUnauthorized: _handleUnauthorized,
  );

  static Future<void> _handleUnauthorized() async {
    // Clear stored credentials
    await SharedPrefs.remove(SharedPrefKeys.token);
    await SharedPrefs.setBool(SharedPrefKeys.isLoggedIn, false);

    ToastUtils.showToast('Session expired. Please log in again.', isError: true);

    // Navigate to login, clearing the entire back-stack
    RouteHelper.pushNamedAndRemoveUntil(AppRoutes.login);
  }
}
