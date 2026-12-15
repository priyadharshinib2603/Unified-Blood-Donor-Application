import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../core/api/api_constants.dart';
import '../models/inventory_model.dart';
import '../models/inventory_statistics_model.dart';

class InventoryApiService {

  // ==========================================================
  // BASE URL
  // ==========================================================

  final String baseUrl;

  InventoryApiService({
    String? baseUrl,
  }) : baseUrl = baseUrl ?? ApiConstants.baseUrl;


  // ==========================================================
  // GET BLOOD BANK INVENTORY
  // ==========================================================

  Future<List<InventoryModel>> getBloodBankInventory(
      int bloodBankId,
      String token,
      ) async {
    final response = await http.get(
      Uri.parse(
        '$baseUrl/blood-inventory/blood-bank/$bloodBankId',
      ),
      headers: _headers(token),
    );

    _handleError(response);

    return _parseInventoryList(response.body);
  }


  // ==========================================================
  // GET INVENTORY STATISTICS
  // ==========================================================

  Future<InventoryStatisticsModel> getInventoryStatistics(
      int bloodBankId,
      String token,
      ) async {
    final response = await http.get(
      Uri.parse(
        '$baseUrl/blood-inventory/'
            'blood-bank/$bloodBankId/statistics',
      ),
      headers: _headers(token),
    );

    _handleError(response);

    final dynamic data = jsonDecode(response.body);

    if (data is! Map) {
      throw Exception(
        'Invalid inventory statistics response from server.',
      );
    }

    return InventoryStatisticsModel.fromJson(
      Map<String, dynamic>.from(data),
    );
  }


  // ==========================================================
  // ADD INVENTORY
  // ==========================================================

  Future<InventoryModel> addInventory({
    required int bloodBankId,
    required Map<String, dynamic> inventoryData,
    required String token,
  }) async {
    final response = await http.post(
      Uri.parse(
        '$baseUrl/blood-inventory/'
            'blood-bank/$bloodBankId',
      ),
      headers: _headers(token),
      body: jsonEncode(inventoryData),
    );

    _handleError(response);

    return _parseInventory(response.body);
  }


  // ==========================================================
  // GET ALL ACTIVE INVENTORY
  // ==========================================================

  Future<List<InventoryModel>> getAllInventory({
    required String token,
  }) async {
    final response = await http.get(
      Uri.parse(
        '$baseUrl/blood-inventory',
      ),
      headers: _headers(token),
    );

    _handleError(response);

    return _parseInventoryList(response.body);
  }


  // ==========================================================
  // GET INVENTORY BY ID
  // ==========================================================

  Future<InventoryModel> getInventoryById({
    required int id,
    required String token,
  }) async {
    final response = await http.get(
      Uri.parse(
        '$baseUrl/blood-inventory/$id',
      ),
      headers: _headers(token),
    );

    _handleError(response);

    return _parseInventory(response.body);
  }


  // ==========================================================
  // GET INVENTORY BY BLOOD BANK
  // ==========================================================

  Future<List<InventoryModel>> getInventoryByBloodBank({
    required int bloodBankId,
    required String token,
  }) async {
    final response = await http.get(
      Uri.parse(
        '$baseUrl/blood-inventory/'
            'blood-bank/$bloodBankId',
      ),
      headers: _headers(token),
    );

    _handleError(response);

    return _parseInventoryList(response.body);
  }


  // ==========================================================
  // GET INVENTORY BY BLOOD GROUP
  // ==========================================================

  Future<List<InventoryModel>> getInventoryByBloodGroup({
    required String bloodGroup,
    required String token,
  }) async {
    final response = await http.get(
      Uri.parse(
        '$baseUrl/blood-inventory/'
            'blood-group/$bloodGroup',
      ),
      headers: _headers(token),
    );

    _handleError(response);

    return _parseInventoryList(response.body);
  }


  // ==========================================================
  // GET INVENTORY BY COMPONENT
  // ==========================================================

  Future<List<InventoryModel>> getInventoryByComponent({
    required String bloodComponent,
    required String token,
  }) async {
    final response = await http.get(
      Uri.parse(
        '$baseUrl/blood-inventory/'
            'component/$bloodComponent',
      ),
      headers: _headers(token),
    );

    _handleError(response);

    return _parseInventoryList(response.body);
  }


  // ==========================================================
  // GET INVENTORY BY GROUP + COMPONENT
  // ==========================================================

  Future<InventoryModel> getInventoryByGroupAndComponent({
    required int bloodBankId,
    required String bloodGroup,
    required String bloodComponent,
    required String token,
  }) async {
    final response = await http.get(
      Uri.parse(
        '$baseUrl/blood-inventory/'
            'blood-bank/$bloodBankId/'
            'blood-group/$bloodGroup/'
            'component/$bloodComponent',
      ),
      headers: _headers(token),
    );

    _handleError(response);

    return _parseInventory(response.body);
  }


  // ==========================================================
  // UPDATE INVENTORY
  // ==========================================================

  Future<InventoryModel> updateInventory({
    required int id,
    required Map<String, dynamic> inventoryData,
    required String token,
  }) async {
    final response = await http.put(
      Uri.parse(
        '$baseUrl/blood-inventory/$id',
      ),
      headers: _headers(token),
      body: jsonEncode(inventoryData),
    );

    _handleError(response);

    return _parseInventory(response.body);
  }


  // ==========================================================
  // DELETE INVENTORY
  // ==========================================================

  Future<String> deleteInventory({
    required int id,
    required String token,
  }) async {
    final response = await http.delete(
      Uri.parse(
        '$baseUrl/blood-inventory/$id',
      ),
      headers: _headers(token),
    );

    _handleError(response);

    return _parseMessage(
      response.body,
      'Blood inventory deleted successfully.',
    );
  }


  // ==========================================================
  // ADD UNITS
  // ==========================================================

  Future<InventoryModel> addUnits({
    required int id,
    required int units,
    required String token,
  }) async {
    return _updateUnits(
      endpoint: '$baseUrl/blood-inventory/'
          '$id/add-units/$units',
      token: token,
    );
  }


  // ==========================================================
  // REDUCE / ISSUE UNITS
  // ==========================================================

  Future<InventoryModel> reduceUnits({
    required int id,
    required int units,
    required String token,
  }) async {
    return _updateUnits(
      endpoint: '$baseUrl/blood-inventory/'
          '$id/reduce-units/$units',
      token: token,
    );
  }


  // ==========================================================
  // RESERVE UNITS
  // ==========================================================

  Future<InventoryModel> reserveUnits({
    required int id,
    required int units,
    required String token,
  }) async {
    return _updateUnits(
      endpoint: '$baseUrl/blood-inventory/'
          '$id/reserve-units/$units',
      token: token,
    );
  }


  // ==========================================================
  // RELEASE RESERVED UNITS
  // ==========================================================

  Future<InventoryModel> releaseReservedUnits({
    required int id,
    required int units,
    required String token,
  }) async {
    return _updateUnits(
      endpoint: '$baseUrl/blood-inventory/'
          '$id/release-reserved/$units',
      token: token,
    );
  }


  // ==========================================================
  // ISSUE RESERVED UNITS
  // ==========================================================

  Future<InventoryModel> issueReservedUnits({
    required int id,
    required int units,
    required String token,
  }) async {
    return _updateUnits(
      endpoint: '$baseUrl/blood-inventory/'
          '$id/issue-reserved/$units',
      token: token,
    );
  }


  // ==========================================================
  // MARK UNITS AS EXPIRED
  // ==========================================================

  Future<InventoryModel> markExpiredUnits({
    required int id,
    required int units,
    required String token,
  }) async {
    return _updateUnits(
      endpoint: '$baseUrl/blood-inventory/'
          '$id/mark-expired/$units',
      token: token,
    );
  }


  // ==========================================================
  // DISCARD UNITS
  // ==========================================================

  Future<InventoryModel> discardUnits({
    required int id,
    required int units,
    required String token,
  }) async {
    return _updateUnits(
      endpoint: '$baseUrl/blood-inventory/'
          '$id/discard/$units',
      token: token,
    );
  }


  // ==========================================================
  // GET INVENTORY BY STATUS
  // ==========================================================

  Future<List<InventoryModel>> getInventoryByStatus({
    required String inventoryStatus,
    required String token,
  }) async {
    final response = await http.get(
      Uri.parse(
        '$baseUrl/blood-inventory/'
            'status/$inventoryStatus',
      ),
      headers: _headers(token),
    );

    _handleError(response);

    return _parseInventoryList(response.body);
  }


  // ==========================================================
  // LOW STOCK INVENTORY
  // ==========================================================

  Future<List<InventoryModel>> getLowStockInventory({
    required String token,
  }) async {
    return _getInventoryList(
      '$baseUrl/blood-inventory/low-stock',
      token,
    );
  }


  // ==========================================================
  // CRITICAL STOCK INVENTORY
  // ==========================================================

  Future<List<InventoryModel>> getCriticalStockInventory({
    required String token,
  }) async {
    return _getInventoryList(
      '$baseUrl/blood-inventory/critical-stock',
      token,
    );
  }


  // ==========================================================
  // NEAR EXPIRY INVENTORY
  // ==========================================================

  Future<List<InventoryModel>> getNearExpiryInventory({
    required String token,
  }) async {
    return _getInventoryList(
      '$baseUrl/blood-inventory/near-expiry',
      token,
    );
  }


  // ==========================================================
  // EMERGENCY INVENTORY
  // ==========================================================

  Future<List<InventoryModel>> getEmergencyInventory({
    required String token,
  }) async {
    return _getInventoryList(
      '$baseUrl/blood-inventory/emergency',
      token,
    );
  }


  // ==========================================================
  // EXPIRED INVENTORY
  // ==========================================================

  Future<List<InventoryModel>> getExpiredInventory({
    required String token,
  }) async {
    return _getInventoryList(
      '$baseUrl/blood-inventory/expired',
      token,
    );
  }


  // ==========================================================
  // EXPIRING SOON INVENTORY
  // ==========================================================

  Future<List<InventoryModel>> getExpiringSoonInventory({
    required String token,
  }) async {
    return _getInventoryList(
      '$baseUrl/blood-inventory/expiring-soon',
      token,
    );
  }


  // ==========================================================
  // AVAILABLE INVENTORY
  // ==========================================================

  Future<List<InventoryModel>> getAvailableInventory({
    required String token,
  }) async {
    return _getInventoryList(
      '$baseUrl/blood-inventory/available',
      token,
    );
  }


  // ==========================================================
  // AVAILABLE BY BLOOD GROUP
  // ==========================================================

  Future<List<InventoryModel>>
  getAvailableInventoryByBloodGroup({
    required String bloodGroup,
    required String token,
  }) async {
    return _getInventoryList(
      '$baseUrl/blood-inventory/'
          'available/blood-group/$bloodGroup',
      token,
    );
  }


  // ==========================================================
  // AVAILABLE BY GROUP + COMPONENT
  // ==========================================================

  Future<List<InventoryModel>>
  getAvailableInventoryByBloodGroupAndComponent({
    required String bloodGroup,
    required String bloodComponent,
    required String token,
  }) async {
    return _getInventoryList(
      '$baseUrl/blood-inventory/'
          'available/blood-group/$bloodGroup/'
          'component/$bloodComponent',
      token,
    );
  }


  // ==========================================================
  // BLOOD BANK LOW STOCK
  // ==========================================================

  Future<List<InventoryModel>> getLowStockByBloodBank({
    required int bloodBankId,
    required String token,
  }) async {
    return _getInventoryList(
      '$baseUrl/blood-inventory/'
          'blood-bank/$bloodBankId/low-stock',
      token,
    );
  }


  // ==========================================================
  // BLOOD BANK CRITICAL STOCK
  // ==========================================================

  Future<List<InventoryModel>> getCriticalStockByBloodBank({
    required int bloodBankId,
    required String token,
  }) async {
    return _getInventoryList(
      '$baseUrl/blood-inventory/'
          'blood-bank/$bloodBankId/critical-stock',
      token,
    );
  }


  // ==========================================================
  // BLOOD BANK EXPIRING INVENTORY
  // ==========================================================

  Future<List<InventoryModel>>
  getExpiringInventoryByBloodBank({
    required int bloodBankId,
    required String token,
  }) async {
    return _getInventoryList(
      '$baseUrl/blood-inventory/'
          'blood-bank/$bloodBankId/expiring-soon',
      token,
    );
  }


  // ==========================================================
  // BLOOD BANK EXPIRED INVENTORY
  // ==========================================================

  Future<List<InventoryModel>> getExpiredInventoryByBloodBank({
    required int bloodBankId,
    required String token,
  }) async {
    return _getInventoryList(
      '$baseUrl/blood-inventory/'
          'blood-bank/$bloodBankId/expired',
      token,
    );
  }


  // ==========================================================
  // BLOOD BANK EMERGENCY INVENTORY
  // ==========================================================

  Future<List<InventoryModel>>
  getEmergencyInventoryByBloodBank({
    required int bloodBankId,
    required String token,
  }) async {
    return _getInventoryList(
      '$baseUrl/blood-inventory/'
          'blood-bank/$bloodBankId/emergency',
      token,
    );
  }


  // ==========================================================
  // TOTAL INVENTORY RECORDS
  // ==========================================================

  Future<int> getTotalInventoryRecords({
    required String token,
  }) async {
    return _getInt(
      '$baseUrl/blood-inventory/'
          'statistics/total-records',
      token,
    );
  }


  // ==========================================================
  // BLOOD GROUP COUNT
  // ==========================================================

  Future<int> getBloodGroupCount({
    required String bloodGroup,
    required String token,
  }) async {
    return _getInt(
      '$baseUrl/blood-inventory/'
          'statistics/blood-group/$bloodGroup',
      token,
    );
  }


  // ==========================================================
  // COMPONENT COUNT
  // ==========================================================

  Future<int> getBloodComponentCount({
    required String bloodComponent,
    required String token,
  }) async {
    return _getInt(
      '$baseUrl/blood-inventory/'
          'statistics/component/$bloodComponent',
      token,
    );
  }


  // ==========================================================
  // STATUS COUNT
  // ==========================================================

  Future<int> getInventoryStatusCount({
    required String inventoryStatus,
    required String token,
  }) async {
    return _getInt(
      '$baseUrl/blood-inventory/'
          'statistics/status/$inventoryStatus',
      token,
    );
  }


  // ==========================================================
  // LOW STOCK COUNT
  // ==========================================================

  Future<int> getLowStockCount({
    required String token,
  }) async {
    return _getInt(
      '$baseUrl/blood-inventory/statistics/low-stock',
      token,
    );
  }


  // ==========================================================
  // CRITICAL STOCK COUNT
  // ==========================================================

  Future<int> getCriticalStockCount({
    required String token,
  }) async {
    return _getInt(
      '$baseUrl/blood-inventory/'
          'statistics/critical-stock',
      token,
    );
  }


  // ==========================================================
  // NEAR EXPIRY COUNT
  // ==========================================================

  Future<int> getNearExpiryCount({
    required String token,
  }) async {
    return _getInt(
      '$baseUrl/blood-inventory/'
          'statistics/near-expiry',
      token,
    );
  }


  // ==========================================================
  // EMERGENCY AVAILABLE COUNT
  // ==========================================================

  Future<int> getEmergencyAvailableCount({
    required String token,
  }) async {
    return _getInt(
      '$baseUrl/blood-inventory/'
          'statistics/emergency',
      token,
    );
  }


  // ==========================================================
  // TOTAL AVAILABLE UNITS
  // ==========================================================

  Future<int> getTotalAvailableUnits({
    required String token,
  }) async {
    return _getInt(
      '$baseUrl/blood-inventory/'
          'statistics/available-units',
      token,
    );
  }


  // ==========================================================
  // TOTAL RESERVED UNITS
  // ==========================================================

  Future<int> getTotalReservedUnits({
    required String token,
  }) async {
    return _getInt(
      '$baseUrl/blood-inventory/'
          'statistics/reserved-units',
      token,
    );
  }


  // ==========================================================
  // TOTAL EXPIRED UNITS
  // ==========================================================

  Future<int> getTotalExpiredUnits({
    required String token,
  }) async {
    return _getInt(
      '$baseUrl/blood-inventory/'
          'statistics/expired-units',
      token,
    );
  }


  // ==========================================================
  // TOTAL COLLECTED UNITS
  // ==========================================================

  Future<int> getTotalCollectedUnits({
    required String token,
  }) async {
    return _getInt(
      '$baseUrl/blood-inventory/'
          'statistics/collected-units',
      token,
    );
  }


  // ==========================================================
  // TOTAL ISSUED UNITS
  // ==========================================================

  Future<int> getTotalIssuedUnits({
    required String token,
  }) async {
    return _getInt(
      '$baseUrl/blood-inventory/'
          'statistics/issued-units',
      token,
    );
  }


  // ==========================================================
  // TOTAL DISCARDED UNITS
  // ==========================================================

  Future<int> getTotalDiscardedUnits({
    required String token,
  }) async {
    return _getInt(
      '$baseUrl/blood-inventory/'
          'statistics/discarded-units',
      token,
    );
  }


  // ==========================================================
  // AVAILABLE UNITS BY BLOOD GROUP
  // ==========================================================

  Future<int> getAvailableUnitsByBloodGroup({
    required String bloodGroup,
    required String token,
  }) async {
    return _getInt(
      '$baseUrl/blood-inventory/'
          'statistics/available/'
          'blood-group/$bloodGroup',
      token,
    );
  }


  // ==========================================================
  // AVAILABLE UNITS BY COMPONENT
  // ==========================================================

  Future<int> getAvailableUnitsByComponent({
    required String bloodComponent,
    required String token,
  }) async {
    return _getInt(
      '$baseUrl/blood-inventory/'
          'statistics/available/'
          'component/$bloodComponent',
      token,
    );
  }


  // ==========================================================
  // AVAILABLE UNITS BY BLOOD BANK
  // ==========================================================

  Future<int> getAvailableUnitsByBloodBank({
    required int bloodBankId,
    required String token,
  }) async {
    return _getInt(
      '$baseUrl/blood-inventory/'
          'statistics/available/'
          'blood-bank/$bloodBankId',
      token,
    );
  }


  // ==========================================================
  // AVAILABLE UNITS BY BANK + GROUP
  // ==========================================================

  Future<int> getAvailableUnitsByBloodBankAndBloodGroup({
    required int bloodBankId,
    required String bloodGroup,
    required String token,
  }) async {
    return _getInt(
      '$baseUrl/blood-inventory/'
          'statistics/available/'
          'blood-bank/$bloodBankId/'
          'blood-group/$bloodGroup',
      token,
    );
  }


  // ==========================================================
  // AVAILABLE UNITS BY BANK + GROUP + COMPONENT
  // ==========================================================

  Future<int>
  getAvailableUnitsByBloodBankGroupAndComponent({
    required int bloodBankId,
    required String bloodGroup,
    required String bloodComponent,
    required String token,
  }) async {
    return _getInt(
      '$baseUrl/blood-inventory/'
          'statistics/available/'
          'blood-bank/$bloodBankId/'
          'blood-group/$bloodGroup/'
          'component/$bloodComponent',
      token,
    );
  }


  // ==========================================================
  // RESERVED UNITS BY BLOOD BANK
  // ==========================================================

  Future<int> getReservedUnitsByBloodBank({
    required int bloodBankId,
    required String token,
  }) async {
    return _getInt(
      '$baseUrl/blood-inventory/'
          'statistics/reserved/'
          'blood-bank/$bloodBankId',
      token,
    );
  }


  // ==========================================================
  // PRIVATE: GET INVENTORY LIST
  // ==========================================================

  Future<List<InventoryModel>> _getInventoryList(
      String url,
      String token,
      ) async {
    final response = await http.get(
      Uri.parse(url),
      headers: _headers(token),
    );

    _handleError(response);

    return _parseInventoryList(response.body);
  }


  // ==========================================================
  // PRIVATE: UPDATE UNITS
  // ==========================================================

  Future<InventoryModel> _updateUnits({
    required String endpoint,
    required String token,
  }) async {
    final response = await http.put(
      Uri.parse(endpoint),
      headers: _headers(token),
    );

    _handleError(response);

    return _parseInventory(response.body);
  }


  // ==========================================================
  // PRIVATE: GET INTEGER
  // ==========================================================

  Future<int> _getInt(
      String url,
      String token,
      ) async {
    final response = await http.get(
      Uri.parse(url),
      headers: _headers(token),
    );

    _handleError(response);

    return _toInt(jsonDecode(response.body));
  }


  // ==========================================================
  // COMMON HEADERS
  // ==========================================================

  Map<String, String> _headers(String token) {
    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
    };
  }


  // ==========================================================
  // PARSE SINGLE INVENTORY
  // ==========================================================

  InventoryModel _parseInventory(String body) {
    final dynamic data = jsonDecode(body);

    if (data is! Map) {
      throw Exception(
        'Invalid inventory response from server.',
      );
    }

    return InventoryModel.fromJson(
      Map<String, dynamic>.from(data),
    );
  }


  // ==========================================================
  // PARSE INVENTORY LIST
  // ==========================================================

  List<InventoryModel> _parseInventoryList(
      String body,
      ) {
    final dynamic data = jsonDecode(body);

    if (data is! List) {
      throw Exception(
        'Invalid inventory list response from server.',
      );
    }

    return data.map<InventoryModel>((item) {
      if (item is! Map) {
        throw Exception(
          'Invalid inventory item received from server.',
        );
      }

      return InventoryModel.fromJson(
        Map<String, dynamic>.from(item),
      );
    }).toList();
  }


  // ==========================================================
  // PARSE MESSAGE
  // ==========================================================

  String _parseMessage(
      String body,
      String fallback,
      ) {
    if (body.trim().isEmpty) {
      return fallback;
    }

    try {
      final dynamic data = jsonDecode(body);

      if (data is String &&
          data.trim().isNotEmpty) {
        return data;
      }

      if (data is Map) {
        if (data['message'] != null) {
          return data['message'].toString();
        }

        if (data['error'] != null) {
          return data['error'].toString();
        }
      }
    } catch (_) {
      // Use response body below.
    }

    return body.trim().isNotEmpty
        ? body.trim()
        : fallback;
  }


  // ==========================================================
  // INTEGER CONVERSION
  // ==========================================================

  int _toInt(dynamic value) {
    if (value == null) {
      return 0;
    }

    if (value is int) {
      return value;
    }

    if (value is num) {
      return value.toInt();
    }

    return int.tryParse(
      value.toString(),
    ) ??
        0;
  }


  // ==========================================================
  // ERROR HANDLING
  // ==========================================================

  void _handleError(http.Response response) {
    if (response.statusCode >= 200 &&
        response.statusCode < 300) {
      return;
    }

    String message =
        'Inventory request failed '
        '(${response.statusCode}).';

    try {
      final dynamic data =
      jsonDecode(response.body);

      if (data is Map) {
        if (data['message'] != null) {
          message = data['message'].toString();
        } else if (data['error'] != null) {
          message = data['error'].toString();
        } else if (data['detail'] != null) {
          message = data['detail'].toString();
        }
      } else if (data is String &&
          data.trim().isNotEmpty) {
        message = data;
      }
    } catch (_) {
      // Keep default error message.
    }

    throw Exception(message);
  }
}