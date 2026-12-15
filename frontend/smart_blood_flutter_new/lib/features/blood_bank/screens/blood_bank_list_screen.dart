import 'package:flutter/material.dart';

import '../../../core/storage/secure_storage_service.dart';

import '../models/blood_bank_model.dart';
import '../services/blood_bank_api_service.dart';
import '../widgets/blood_bank_card.dart';
import 'blood_bank_detail_screen.dart';

class BloodBankListScreen extends StatefulWidget {
  const BloodBankListScreen({super.key});

  @override
  State<BloodBankListScreen> createState() =>
      _BloodBankListScreenState();
}

class _BloodBankListScreenState
    extends State<BloodBankListScreen> {

  // ==========================================================
  // SERVICES
  // ==========================================================

  final BloodBankApiService _apiService =
  BloodBankApiService();

  // ==========================================================
  // DATA
  // ==========================================================

  List<BloodBankModel> bloodBanks = [];
  List<BloodBankModel> filteredBloodBanks = [];

  // ==========================================================
  // CONTROLLERS
  // ==========================================================

  final TextEditingController searchController =
  TextEditingController();

  // ==========================================================
  // FILTER / SORT
  // ==========================================================

  String selectedSort = "A-Z";

  final List<String> sortOptions = [
    "A-Z",
    "Z-A",
  ];

  String selectedFilter = "ALL";

  final List<String> filters = [
    "ALL",
    "GOVERNMENT",
    "PRIVATE",
    "RED_CROSS",
    "CHARITABLE",
    "HOSPITAL_BASED",
  ];

  // ==========================================================
  // STATE
  // ==========================================================

  bool isLoading = true;

  // ==========================================================
  // INIT
  // ==========================================================

  @override
  void initState() {
    super.initState();
    loadBloodBanks();
  }

  // ==========================================================
  // DISPOSE
  // ==========================================================

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  // ==========================================================
  // LOAD BLOOD BANKS
  // ==========================================================

  Future<void> loadBloodBanks() async {
    if (mounted) {
      setState(() {
        isLoading = true;
      });
    }

    try {
      // ------------------------------------------------------
      // Get JWT token
      // ------------------------------------------------------

      final token =
      await SecureStorageService.instance.getToken();

      if (token == null || token.isEmpty) {
        throw Exception(
          "Authentication token not found. Please login again.",
        );
      }

      // ------------------------------------------------------
      // Call backend API
      // ------------------------------------------------------

      final data =
      await _apiService.getAllBloodBanks(token);

      if (!mounted) return;

      setState(() {
        bloodBanks = data;
        isLoading = false;
      });

      // ------------------------------------------------------
      // Apply current search/filter/sort
      // ------------------------------------------------------

      _applyFiltersAndSort();

    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
        bloodBanks = [];
        filteredBloodBanks = [];
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text(
            "Failed to load Blood Banks\n$e",
          ),
        ),
      );
    }
  }

  // ==========================================================
  // SEARCH
  // ==========================================================

  void searchBloodBanks(String query) {
    _applyFiltersAndSort();
  }

  // ==========================================================
  // FILTER
  // ==========================================================

  void filterBloodBanks(String filter) {
    setState(() {
      selectedFilter = filter;
    });

    _applyFiltersAndSort();
  }

  // ==========================================================
  // SORT
  // ==========================================================

  void sortBloodBanks(String sortType) {
    setState(() {
      selectedSort = sortType;
    });

    _applyFiltersAndSort();
  }

  // ==========================================================
  // APPLY SEARCH + FILTER + SORT
  // ==========================================================

  void _applyFiltersAndSort() {
    List<BloodBankModel> result =
    List<BloodBankModel>.from(bloodBanks);

    // --------------------------------------------------------
    // FILTER BY TYPE
    // --------------------------------------------------------

    if (selectedFilter != "ALL") {
      result = result.where((bank) {
        return bank.bloodBankType.toUpperCase() ==
            selectedFilter.toUpperCase();
      }).toList();
    }

    // --------------------------------------------------------
    // SEARCH
    // --------------------------------------------------------

    final query =
    searchController.text.trim().toLowerCase();

    if (query.isNotEmpty) {
      result = result.where((bank) {
        return bank.bloodBankName
            .toLowerCase()
            .contains(query) ||
            bank.city.toLowerCase().contains(query) ||
            bank.district.toLowerCase().contains(query) ||
            bank.state.toLowerCase().contains(query) ||
            bank.bloodBankType
                .toLowerCase()
                .contains(query);
      }).toList();
    }

    // --------------------------------------------------------
    // SORT
    // --------------------------------------------------------

    switch (selectedSort) {
      case "A-Z":
        result.sort(
              (a, b) => a.bloodBankName
              .toLowerCase()
              .compareTo(
            b.bloodBankName.toLowerCase(),
          ),
        );
        break;

      case "Z-A":
        result.sort(
              (a, b) => b.bloodBankName
              .toLowerCase()
              .compareTo(
            a.bloodBankName.toLowerCase(),
          ),
        );
        break;
    }

    if (!mounted) return;

    setState(() {
      filteredBloodBanks = result;
    });
  }

  // ==========================================================
  // CLEAR SEARCH
  // ==========================================================

  void clearSearch() {
    searchController.clear();
    _applyFiltersAndSort();
  }

  // ==========================================================
  // BUILD
  // ==========================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // ======================================================
      // APP BAR
      // ======================================================

      appBar: AppBar(
        title: const Text(
          "Blood Banks",
        ),
        centerTitle: true,
      ),

      // ======================================================
      // BODY
      // ======================================================

      body: Column(
        children: [

          // ====================================================
          // SEARCH BAR
          // ====================================================

          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: searchController,
              onChanged: searchBloodBanks,
              decoration: InputDecoration(
                hintText: "Search Blood Banks",

                prefixIcon: const Icon(
                  Icons.search,
                ),

                suffixIcon:
                searchController.text.isNotEmpty
                    ? IconButton(
                  icon: const Icon(
                    Icons.clear,
                  ),
                  onPressed: clearSearch,
                )
                    : null,

                border: OutlineInputBorder(
                  borderRadius:
                  BorderRadius.circular(15),
                ),
              ),
            ),
          ),

          // ====================================================
          // FILTER CHIPS
          // ====================================================

          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding:
              const EdgeInsets.symmetric(
                horizontal: 16,
              ),
              itemCount: filters.length,
              itemBuilder: (context, index) {

                final filter = filters[index];

                return Padding(
                  padding:
                  const EdgeInsets.only(
                    right: 8,
                  ),

                  child: ChoiceChip(
                    label: Text(
                      filter.replaceAll(
                        "_",
                        " ",
                      ),
                    ),

                    selected:
                    selectedFilter == filter,

                    onSelected: (_) {
                      filterBloodBanks(
                        filter,
                      );
                    },
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 10),

          // ====================================================
          // SORT
          // ====================================================

          Padding(
            padding:
            const EdgeInsets.symmetric(
              horizontal: 16,
            ),

            child: Row(
              children: [

                const Icon(
                  Icons.sort,
                ),

                const SizedBox(
                  width: 10,
                ),

                const Text(
                  "Sort By:",
                  style: TextStyle(
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                const SizedBox(
                  width: 15,
                ),

                Expanded(
                  child:
                  DropdownButton<String>(
                    isExpanded: true,

                    value: selectedSort,

                    items: sortOptions
                        .map(
                          (sort) =>
                          DropdownMenuItem<
                              String>(
                            value: sort,
                            child: Text(sort),
                          ),
                    )
                        .toList(),

                    onChanged: (value) {
                      if (value != null) {
                        sortBloodBanks(value);
                      }
                    },
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // ====================================================
          // BLOOD BANK LIST
          // ====================================================

          Expanded(
            child: isLoading

            // ------------------------------------------------
            // LOADING
            // ------------------------------------------------

                ? const Center(
              child:
              CircularProgressIndicator(),
            )

            // ------------------------------------------------
            // EMPTY
            // ------------------------------------------------

                : filteredBloodBanks.isEmpty
                ? RefreshIndicator(
              onRefresh:
              loadBloodBanks,

              child: ListView(
                physics:
                const AlwaysScrollableScrollPhysics(),

                children: const [
                  SizedBox(
                    height: 150,
                  ),

                  Center(
                    child: Column(
                      children: [

                        Icon(
                          Icons
                              .local_hospital,
                          size: 70,
                          color:
                          Colors.grey,
                        ),

                        SizedBox(
                          height: 10,
                        ),

                        Text(
                          "No Blood Banks Found",
                          style:
                          TextStyle(
                            fontSize: 18,
                            fontWeight:
                            FontWeight
                                .bold,
                          ),
                        ),

                        SizedBox(
                          height: 5,
                        ),

                        Text(
                          "Try changing your search or filter.",
                          style:
                          TextStyle(
                            color:
                            Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            )

            // ------------------------------------------------
            // LIST
            // ------------------------------------------------

                : RefreshIndicator(
              onRefresh:
              loadBloodBanks,

              child: ListView.builder(
                physics:
                const AlwaysScrollableScrollPhysics(),

                itemCount:
                filteredBloodBanks
                    .length,

                itemBuilder:
                    (context, index) {

                  final bank =
                  filteredBloodBanks[
                  index];

                  return BloodBankCard(
                    bank: bank,

                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              BloodBankDetailScreen(
                                bank: bank,
                              ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}