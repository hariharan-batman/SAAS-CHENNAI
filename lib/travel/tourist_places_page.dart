import 'package:flutter/material.dart';

class TouristPlacesPage extends StatefulWidget {
  final bool isEmbedded;
  
  const TouristPlacesPage({
    super.key,
    this.isEmbedded = false,
  });

  @override
  State<TouristPlacesPage> createState() => _TouristPlacesPageState();
}

class _TouristPlacesPageState extends State<TouristPlacesPage> {
  final List<Map<String, dynamic>> _places = [
    {
      'name': 'Marina Beach',
      'location': 'Chennai, Tamil Nadu',
      'rating': 4.6,
      'reviews': 1250,
      'description': 'One of the longest urban beaches in the world',
      'image': 'https://images.unsplash.com/photo-1559827260-dc66d52bef19?w=400',
      'category': 'Beach',
    },
    {
      'name': 'Taj Mahal',
      'location': 'Agra, Uttar Pradesh',
      'rating': 4.9,
      'reviews': 5430,
      'description': 'UNESCO World Heritage Site and Wonder of the World',
      'image': 'https://images.unsplash.com/photo-1564507592333-c60657eea523?w=400',
      'category': 'Monument',
    },
    {
      'name': 'Meenakshi Temple',
      'location': 'Madurai, Tamil Nadu',
      'rating': 4.8,
      'reviews': 3210,
      'description': 'Historic Hindu temple dedicated to Parvati',
      'image': 'https://images.unsplash.com/photo-1582510003544-4d00b7f74220?w=400',
      'category': 'Temple',
    },
    {
      'name': 'Gateway of India',
      'location': 'Mumbai, Maharashtra',
      'rating': 4.5,
      'reviews': 2890,
      'description': 'Iconic monument overlooking the Arabian Sea',
      'image': 'https://images.unsplash.com/photo-1595658658481-d53d859f90d6?w=400',
      'category': 'Monument',
    },
    {
      'name': 'Goa Beaches',
      'location': 'Goa',
      'rating': 4.7,
      'reviews': 4120,
      'description': 'Stunning coastline with pristine beaches',
      'image': 'https://images.unsplash.com/photo-1512343879784-a960bf40e7f2?w=400',
      'category': 'Beach',
    },
    {
      'name': 'Mysore Palace',
      'location': 'Mysore, Karnataka',
      'rating': 4.8,
      'reviews': 3540,
      'description': 'Historical palace and royal residence',
      'image': 'https://images.unsplash.com/photo-1609920658906-8223bd289001?w=400',
      'category': 'Palace',
    },
  ];

  @override
  Widget build(BuildContext context) {
    if (widget.isEmbedded) {
      return _buildPlacesList();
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
          'Tourist Places',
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
          Expanded(child: _buildPlacesList()),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Search tourist places...',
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
          _buildFilterChip('Beaches', false),
          const SizedBox(width: 8),
          _buildFilterChip('Temples', false),
          const SizedBox(width: 8),
          _buildFilterChip('Monuments', false),
          const SizedBox(width: 8),
          _buildFilterChip('Palaces', false),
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

  Widget _buildPlacesList() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _places.length,
      itemBuilder: (context, index) {
        return _buildPlaceCard(_places[index]);
      },
    );
  }

  Widget _buildPlaceCard(Map<String, dynamic> place) {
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image with category badge
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                child: Image.network(
                  place['image'],
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 200,
                      color: Colors.grey[300],
                      child: const Icon(Icons.image, size: 60, color: Colors.grey),
                    );
                  },
                ),
              ),
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    place['category'],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
          
          // Details
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        place['name'],
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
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
                            place['rating'].toString(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.location_on, size: 16, color: Colors.grey[600]),
                    const SizedBox(width: 4),
                    Text(
                      place['location'],
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  place['description'],
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey[700],
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Icon(Icons.people, size: 16, color: Colors.grey[600]),
                    const SizedBox(width: 4),
                    Text(
                      '${place['reviews']} visitors',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                    const Spacer(),
                    TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.info_outline, size: 16),
                      label: const Text(
                        'Learn More',
                        style: TextStyle(fontSize: 13),
                      ),
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.blue,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
