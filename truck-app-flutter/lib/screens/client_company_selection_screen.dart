import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'client_company_truck_selection_screen.dart';

class ClientCompanySelectionScreen extends StatefulWidget {
  const ClientCompanySelectionScreen({super.key});

  @override
  State<ClientCompanySelectionScreen> createState() => _ClientCompanySelectionScreenState();
}

class _ClientCompanySelectionScreenState extends State<ClientCompanySelectionScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  final List<Map<String, dynamic>> _companies = [
    {
      'id': '1',
      'name': 'NUMILOG',
      'subtitle': 'Fast & Reliable',
      'rating': 4.8,
      'trucks': 120,
      'color': const Color(0xFF0066FF),
    },
    {
      'id': '2',
      'name': 'ZECO',
      'subtitle': 'Premium Service',
      'rating': 4.9,
      'trucks': 85,
      'color': const Color(0xFFFFB800),
    },
    {
      'id': '3',
      'name': 'IPSEN LOGISTICS',
      'subtitle': 'Cargo Specialists',
      'rating': 4.7,
      'trucks': 150,
      'color': const Color(0xFF34C759),
    },
    {
      'id': '4',
      'name': 'TRANS EXPRESS',
      'subtitle': 'Quick Delivery',
      'rating': 4.6,
      'trucks': 95,
      'color': const Color(0xFFFF6B4A),
    },
  ];

  List<Map<String, dynamic>> get _filteredCompanies {
    if (_searchQuery.isEmpty) return _companies;
    return _companies.where((company) {
      return company['name'].toLowerCase().contains(_searchQuery.toLowerCase()) ||
          company['subtitle'].toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0C0C0E),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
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
                              "Choose Company",
                              style: GoogleFonts.inter(
                                fontSize: 24,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              "Select from verified partners",
                              style: GoogleFonts.inter(
                                fontSize: 14,
                                color: Colors.white.withOpacity(0.6),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  // Search Bar
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1A1A1E),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TextField(
                      controller: _searchController,
                      onChanged: (value) {
                        setState(() => _searchQuery = value);
                      },
                      style: GoogleFonts.inter(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: "Search companies...",
                        hintStyle: GoogleFonts.inter(
                          color: Colors.white.withOpacity(0.5),
                        ),
                        border: InputBorder.none,
                        icon: Icon(
                          Icons.search_rounded,
                          color: Colors.white.withOpacity(0.5),
                        ),
                        contentPadding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Companies List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: _filteredCompanies.length,
                itemBuilder: (context, index) {
                  final company = _filteredCompanies[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _buildCompanyCard(company),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCompanyCard(Map<String, dynamic> company) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ClientCompanyTruckSelectionScreen(
              companyName: company['name'],
              companyColor: company['color'],
            ),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              company['color'].withOpacity(0.15),
              company['color'].withOpacity(0.05),
            ],
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: company['color'].withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            // Company Logo Placeholder
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: company['color'],
                borderRadius: BorderRadius.circular(16),
              ),
              child: Center(
                child: Text(
                  company['name'][0],
                  style: GoogleFonts.inter(
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    company['name'],
                    style: GoogleFonts.inter(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    company['subtitle'],
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      color: Colors.white.withOpacity(0.6),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(
                        Icons.star_rounded,
                        color: const Color(0xFFFFB800),
                        size: 16,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        "${company['rating']}",
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Icon(
                        Icons.local_shipping_outlined,
                        color: Colors.white.withOpacity(0.6),
                        size: 16,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        "${company['trucks']} trucks",
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          color: Colors.white.withOpacity(0.6),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              color: company['color'],
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}
