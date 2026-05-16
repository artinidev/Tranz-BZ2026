import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'client_company_route_selection_screen.dart';

class ClientCompanyTruckSelectionScreen extends StatefulWidget {
  final String companyName;
  final Color companyColor;

  const ClientCompanyTruckSelectionScreen({
    super.key,
    required this.companyName,
    required this.companyColor,
  });

  @override
  State<ClientCompanyTruckSelectionScreen> createState() =>
      _ClientCompanyTruckSelectionScreenState();
}

class _ClientCompanyTruckSelectionScreenState
    extends State<ClientCompanyTruckSelectionScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  
  // Track selected trucks: {truckId: {capacity: quantity}}
  final Map<String, Map<String, int>> _selectedTrucks = {};

  // Truck categories with detailed information
  final Map<String, List<Map<String, dynamic>>> _truckCategories = {
    'CAMIO': [
      {
        'id': 'grand_camion_small',
        'name': 'Grand camion',
        'subtitle': 'Petit',
        'image': 'assets/images/trucks/camio/grand_camion_small.png',
        'capacities': ['5T', '10T', '15T'],
        'basePrice': 15000,
        'description': 'Idéal pour les charges moyennes',
      },
      {
        'id': 'grand_camion_large',
        'name': 'Grand camion',
        'subtitle': 'Grand',
        'image': 'assets/images/trucks/camio/grand_camion_large.png',
        'capacities': ['15T', '20T', '25T'],
        'basePrice': 25000,
        'description': 'Pour les charges lourdes',
      },
      {
        'id': 'semi_remorque',
        'name': 'Semi Remorque',
        'subtitle': 'Container',
        'image': 'assets/images/trucks/camio/semi_remorque.png',
        'capacities': ['20T', '30T', '40T'],
        'basePrice': 35000,
        'description': 'Transport de containers',
      },
    ],
    'Fourgon': [
      {
        'id': 'fourgon_court',
        'name': 'Court',
        'subtitle': 'Petit fourgon',
        'image': 'assets/images/trucks/fourgon/court.png',
        'capacities': ['500kg', '1T', '1.5T'],
        'basePrice': 5000,
        'description': 'Livraisons urbaines',
      },
      {
        'id': 'fourgon_moyen',
        'name': 'Moyen',
        'subtitle': 'Fourgon moyen',
        'image': 'assets/images/trucks/fourgon/moyen.png',
        'capacities': ['1T', '2T', '3T'],
        'basePrice': 8000,
        'description': 'Transport polyvalent',
      },
      {
        'id': 'fourgon_long',
        'name': 'Long',
        'subtitle': 'Grand fourgon',
        'image': 'assets/images/trucks/fourgon/long.png',
        'capacities': ['2T', '3T', '5T'],
        'basePrice': 12000,
        'description': 'Grands volumes',
      },
    ],
    'Porte char': [
      {
        'id': 'porte_char',
        'name': 'Porte char',
        'subtitle': 'Transport de véhicules',
        'image': 'assets/images/trucks/porte_char/porte_char.png',
        'capacities': ['1 véhicule', '2 véhicules', '3 véhicules'],
        'basePrice': 20000,
        'description': 'Transport de voitures',
      },
    ],
    'Benne': [
      {
        'id': 'benne_special_shacman',
        'name': 'Special Shacman',
        'subtitle': 'Benne grand',
        'image': 'assets/images/trucks/benne/special_shacman.png',
        'capacities': ['10T', '15T', '20T'],
        'basePrice': 18000,
        'description': 'Matériaux de construction',
      },
      {
        'id': 'benne_standard',
        'name': 'Standard',
        'subtitle': 'Benne standard',
        'image': 'assets/images/trucks/benne/standard.png',
        'capacities': ['5T', '8T', '10T'],
        'basePrice': 12000,
        'description': 'Gravats et déchets',
      },
    ],
    'Depannage': [
      {
        'id': 'depannage_light',
        'name': 'Light-weight',
        'subtitle': 'Dépannage léger',
        'image': 'assets/images/trucks/depannage/light_weight.png',
        'capacities': ['Voiture', 'SUV', 'Van'],
        'basePrice': 8000,
        'description': 'Véhicules légers',
      },
      {
        'id': 'depannage_mid',
        'name': 'Mid-weight',
        'subtitle': 'Dépannage moyen',
        'image': 'assets/images/trucks/depannage/mid_weight.png',
        'capacities': ['Camionnette', 'Petit camion', 'Bus'],
        'basePrice': 15000,
        'description': 'Véhicules moyens',
      },
    ],
    'Citerne': [
      {
        'id': 'citerne_carburant',
        'name': 'Carburant',
        'subtitle': 'Citerne de carburant',
        'image': 'assets/images/trucks/citerne/carburant.png',
        'capacities': ['5000L', '10000L', '15000L'],
        'basePrice': 30000,
        'description': 'Transport de carburant',
      },
      {
        'id': 'citerne_eau',
        'name': 'Eau',
        'subtitle': 'Citerne d\'eau',
        'image': 'assets/images/trucks/citerne/eau.png',
        'capacities': ['5000L', '10000L', '20000L'],
        'basePrice': 25000,
        'description': 'Transport d\'eau',
      },
    ],
  };

  int get _totalTrucks {
    int total = 0;
    for (var truckSelections in _selectedTrucks.values) {
      for (var quantity in truckSelections.values) {
        total += quantity;
      }
    }
    return total;
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: _truckCategories.keys.length,
      vsync: this,
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  int _getCategoryTruckCount(String category) {
    int count = 0;
    final trucks = _truckCategories[category]!;
    for (var truck in trucks) {
      if (_selectedTrucks.containsKey(truck['id'])) {
        count += _selectedTrucks[truck['id']]!.values.fold(0, (sum, qty) => sum + qty);
      }
    }
    return count;
  }

  void _showTruckDetails(Map<String, dynamic> truck) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) {
          return _buildTruckDetailSheet(truck, setModalState);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0C0C0E),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: const Color(0xFF1A1A1E),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.arrow_back_ios_new_rounded,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Select Trucks",
                              style: GoogleFonts.inter(
                                fontSize: 24,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              widget.companyName,
                              style: GoogleFonts.inter(
                                fontSize: 14,
                                color: widget.companyColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  if (_totalTrucks > 0) ...[
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: widget.companyColor.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: widget.companyColor.withOpacity(0.3),
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.check_circle_rounded,
                            color: widget.companyColor,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            "$_totalTrucks truck${_totalTrucks > 1 ? 's' : ''} selected",
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),

            // Category Tabs
            Container(
              height: 50,
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: const Color(0xFF1A1A1E),
                borderRadius: BorderRadius.circular(12),
              ),
              child: TabBar(
                controller: _tabController,
                isScrollable: true,
                indicator: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      widget.companyColor,
                      widget.companyColor.withOpacity(0.8),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                labelColor: Colors.white,
                unselectedLabelColor: Colors.white.withOpacity(0.6),
                labelStyle: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
                unselectedLabelStyle: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                tabAlignment: TabAlignment.start,
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                tabs: _truckCategories.keys.map((category) {
                  final categoryCount = _getCategoryTruckCount(category);
                  return Tab(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(category),
                          if (categoryCount > 0) ...[
                            const SizedBox(width: 6),
                            Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                              child: Text(
                                '$categoryCount',
                                style: GoogleFonts.inter(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: widget.companyColor,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 20),

            // Truck Grid
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: _truckCategories.entries.map((entry) {
                  return _buildTruckGrid(entry.value);
                }).toList(),
              ),
            ),

            // Bottom Action Bar
            if (_totalTrucks > 0)
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1A1E),
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(24)),
                ),
                child: SafeArea(
                  child: GestureDetector(
                    onTap: () {
                      // Convert selected trucks to the format expected by route screen
                      final Map<String, int> simplifiedSelection = {};
                      _selectedTrucks.forEach((truckId, capacities) {
                        int totalForTruck = 0;
                        capacities.forEach((capacity, quantity) {
                          totalForTruck += quantity;
                        });
                        if (totalForTruck > 0) {
                          simplifiedSelection[truckId] = totalForTruck;
                        }
                      });

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ClientCompanyRouteSelectionScreen(
                            companyName: widget.companyName,
                            companyColor: widget.companyColor,
                            selectedTrucks: simplifiedSelection,
                            truckTypes: _getAllTrucks(),
                          ),
                        ),
                      );
                    },
                    child: Container(
                      height: 56,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            widget.companyColor,
                            widget.companyColor.withOpacity(0.8),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: widget.companyColor.withOpacity(0.3),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Continue with $_totalTrucks truck${_totalTrucks > 1 ? 's' : ''}",
                            style: GoogleFonts.inter(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Icon(
                            Icons.arrow_forward_rounded,
                            color: Colors.white,
                            size: 20,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildTruckGrid(List<Map<String, dynamic>> trucks) {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.75,
      ),
      itemCount: trucks.length,
      itemBuilder: (context, index) {
        return _buildTruckCard(trucks[index]);
      },
    );
  }

  Widget _buildTruckCard(Map<String, dynamic> truck) {
    final isSelected = _selectedTrucks.containsKey(truck['id']);
    final totalQuantity = isSelected
        ? _selectedTrucks[truck['id']]!.values.fold(0, (sum, qty) => sum + qty)
        : 0;

    return GestureDetector(
      onTap: () => _showTruckDetails(truck),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A1E),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? widget.companyColor.withOpacity(0.5)
                : Colors.white.withOpacity(0.05),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            // Truck Image
            Expanded(
              flex: 3,
              child: Container(
                padding: const EdgeInsets.all(12),
                child: Image.asset(
                  truck['image'],
                  fit: BoxFit.contain,
                ),
              ),
            ),
            
            // Truck Info
            Expanded(
              flex: 2,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isSelected
                      ? widget.companyColor.withOpacity(0.1)
                      : Colors.transparent,
                  borderRadius: const BorderRadius.vertical(
                    bottom: Radius.circular(14),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          truck['name'],
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          truck['subtitle'],
                          style: GoogleFonts.inter(
                            fontSize: 11,
                            color: Colors.white.withOpacity(0.6),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "${truck['basePrice']} DZD",
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: widget.companyColor,
                          ),
                        ),
                        if (isSelected)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: widget.companyColor,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              "$totalQuantity",
                              style: GoogleFonts.inter(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTruckDetailSheet(Map<String, dynamic> truck, StateSetter setModalState) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.75,
      decoration: const BoxDecoration(
        color: Color(0xFF1A1A1E),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          const SizedBox(height: 12),
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.3),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 20),
          
          // Truck Image
          Container(
            height: 150,
            padding: const EdgeInsets.all(20),
            child: Image.asset(
              truck['image'],
              fit: BoxFit.contain,
            ),
          ),
          
          const SizedBox(height: 20),
          
          // Truck Info
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  truck['name'],
                  style: GoogleFonts.inter(
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  truck['subtitle'],
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    color: Colors.white.withOpacity(0.6),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  truck['description'],
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.7),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  "Select Capacity & Quantity",
                  style: GoogleFonts.inter(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Capacity Selection
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              itemCount: (truck['capacities'] as List).length,
              itemBuilder: (context, index) {
                final capacity = truck['capacities'][index];
                final currentQuantity = _selectedTrucks[truck['id']]?[capacity] ?? 0;
                
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF25252A),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: currentQuantity > 0
                          ? widget.companyColor.withOpacity(0.5)
                          : Colors.white.withOpacity(0.1),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              capacity,
                              style: GoogleFonts.inter(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              "${truck['basePrice'] * (index + 1)} DZD",
                              style: GoogleFonts.inter(
                                fontSize: 13,
                                color: widget.companyColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                if (!_selectedTrucks.containsKey(truck['id'])) {
                                  _selectedTrucks[truck['id']] = {};
                                }
                                final current = _selectedTrucks[truck['id']]![capacity] ?? 0;
                                if (current > 0) {
                                  _selectedTrucks[truck['id']]![capacity] = current - 1;
                                  if (_selectedTrucks[truck['id']]![capacity] == 0) {
                                    _selectedTrucks[truck['id']]!.remove(capacity);
                                    if (_selectedTrucks[truck['id']]!.isEmpty) {
                                      _selectedTrucks.remove(truck['id']);
                                    }
                                  }
                                }
                              });
                              setModalState(() {});
                            },
                            child: Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                color: const Color(0xFF1A1A1E),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Icon(
                                Icons.remove_rounded,
                                color: Colors.white,
                                size: 18,
                              ),
                            ),
                          ),
                          Container(
                            width: 50,
                            alignment: Alignment.center,
                            child: Text(
                              "$currentQuantity",
                              style: GoogleFonts.inter(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                if (!_selectedTrucks.containsKey(truck['id'])) {
                                  _selectedTrucks[truck['id']] = {};
                                }
                                _selectedTrucks[truck['id']]![capacity] =
                                    (_selectedTrucks[truck['id']]![capacity] ?? 0) + 1;
                              });
                              setModalState(() {});
                            },
                            child: Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                color: widget.companyColor,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Icon(
                                Icons.add_rounded,
                                color: Colors.white,
                                size: 18,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          
          // Done Button
          Padding(
            padding: const EdgeInsets.all(24),
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                height: 56,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      widget.companyColor,
                      widget.companyColor.withOpacity(0.8),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  child: Text(
                    "Done",
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Map<String, dynamic>> _getAllTrucks() {
    List<Map<String, dynamic>> allTrucks = [];
    _truckCategories.forEach((category, trucks) {
      allTrucks.addAll(trucks);
    });
    return allTrucks;
  }
}
