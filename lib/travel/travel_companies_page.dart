import 'package:flutter/material.dart';

class TravelCompaniesPage extends StatefulWidget {
  final bool isEmbedded;
  
  const TravelCompaniesPage({
    super.key,
    this.isEmbedded = false,
  });

  @override
  State<TravelCompaniesPage> createState() => _TravelCompaniesPageState();
}

class _TravelCompaniesPageState extends State<TravelCompaniesPage> {
  final List<Map<String, dynamic>> _companies = [
    {
      'name': 'MakeMyTrip',
      'services': 'Flights, Hotels, Holidays, Trains',
      'rating': 4.3,
      'reviews': 12500,
      'verified': true,
      'logo': 'https://via.placeholder.com/100',
      'type': 'Travel Agency',
    },
    {
      'name': 'Taj Hotels',
      'services': 'Luxury Hotels, Resorts, Conference',
      'rating': 4.8,
      'reviews': 8940,
      'verified': true,
      'logo': 'https://via.placeholder.com/100',
      'type': 'Hotel Chain',
    },
    {
      'name': 'Cox & Kings',
      'services': 'Tour Packages, Group Tours, MICE',
      'rating': 4.5,
      'reviews': 6780,
      'verified': true,
      'logo': 'https://via.placeholder.com/100',
      'type': 'Tour Operator',
    },
    {
      'name': 'Ola Cabs',
      'services': 'Cab Rentals, Airport Transfer',
      'rating': 4.2,
      'reviews': 15600,
      'verified': true,
      'logo': 'https://via.placeholder.com/100',
      'type': 'Transport',
    },
    {
      'name': 'Thomas Cook India',
      'services': 'Holiday Packages, Forex, Visa',
      'rating': 4.4,
      'reviews': 9120,
      'verified': true,
      'logo': 'https://via.placeholder.com/100',
      'type': 'Travel Agency',
    },
    {
      'name': 'Treebo Hotels',
      'services': 'Budget Hotels, Business Stays',
      'rating': 4.1,
      'reviews': 5430,
      'verified': true,
      'logo': 'https://via.placeholder.com/100',
      'type': 'Hotel Chain',
    },
  ];

  @override
  Widget build(BuildContext context) {
    if (widget.isEmbedded) {
      return _buildCompaniesList();
    }
    
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Travel Companies',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          _buildSearchBar(),
          _buildCategoryFilters(),
          Expanded(child: _buildCompaniesList()),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Search travel companies...',
          hintStyle: TextStyle(color: Colors.grey[600], fontSize: 14),
          prefixIcon: Icon(Icons.search, color: Colors.grey[600]),
          filled: true,
          fillColor: Colors.grey[100],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 12),
        ),
      ),
    );
  }

  Widget _buildCategoryFilters() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      height: 40,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _buildFilterChip('All', true),
          const SizedBox(width: 8),
          _buildFilterChip('Travel Agencies', false),
          const SizedBox(width: 8),
          _buildFilterChip('Hotels', false),
          const SizedBox(width: 8),
          _buildFilterChip('Tour Operators', false),
          const SizedBox(width: 8),
          _buildFilterChip('Transport', false),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, bool isSelected) {
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {},
      selectedColor: Colors.blue,
      backgroundColor: Colors.grey[200],
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : Colors.black87,
        fontSize: 13,
        fontWeight: FontWeight.w500,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12),
    );
  }

  Widget _buildCompaniesList() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _companies.length,
      itemBuilder: (context, index) {
        return _buildCompanyCard(_companies[index]);
      },
    );
  }

  Widget _buildCompanyCard(Map<String, dynamic> company) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                // Company Logo
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.grey[300]!),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(
                      company['logo'],
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Icon(Icons.business, size: 30, color: Colors.grey[400]);
                      },
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                
                // Company Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              company['name'],
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          if (company['verified'])
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.blue[50],
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.verified,
                                    color: Colors.blue[700],
                                    size: 14,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    'Verified',
                                    style: TextStyle(
                                      color: Colors.blue[700],
                                      fontSize: 10,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          company['type'],
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey[700],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 12),
            
            // Services
            Text(
              company['services'],
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey[700],
                height: 1.4,
              ),
            ),
            
            const SizedBox(height: 12),
            
            // Rating and Actions
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.star, color: Colors.white, size: 14),
                      const SizedBox(width: 4),
                      Text(
                        company['rating'].toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '${company['reviews']} reviews',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
                const Spacer(),
                
                // Contact Button
                ElevatedButton.icon(
                  onPressed: () {
                    _showContactDialog(context, company['name']);
                  },
                  icon: const Icon(Icons.phone, size: 16),
                  label: const Text(
                    'Contact',
                    style: TextStyle(fontSize: 12),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showContactDialog(BuildContext context, String companyName) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Contact $companyName'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildContactOption(Icons.phone, 'Call Now', '+91 1800 123 4567'),
            const SizedBox(height: 12),
            _buildContactOption(Icons.email, 'Email', 'info@company.com'),
            const SizedBox(height: 12),
            _buildContactOption(Icons.language, 'Website', 'www.company.com'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Widget _buildContactOption(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, color: Colors.blue, size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
