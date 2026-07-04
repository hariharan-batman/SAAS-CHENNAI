import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'takecare_state.dart';

class DoctorCard extends StatelessWidget {
  final Doctor doctor;
  final VoidCallback onBook;

  const DoctorCard({super.key, required this.doctor, required this.onBook});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF3F4F6), width: 1.5),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 4, offset: const Offset(0, 2))],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: const Color(0xFFE0E7FF),
                borderRadius: BorderRadius.circular(25),
              ),
              alignment: Alignment.center,
              child: const Icon(Icons.person, color: Color(0xFF2563EB), size: 30),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(doctor.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 4),
                  Text(doctor.specialization, style: const TextStyle(color: Color(0xFF6B7280), fontSize: 13)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.orange, size: 14),
                      const SizedBox(width: 4),
                      Text('${doctor.rating}  •  ${doctor.experienceYears} yrs exp', style: const TextStyle(color: Color(0xFF4B5563), fontSize: 12, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text('₹${doctor.fee.toInt()}', style: const TextStyle(color: Color(0xFF2563EB), fontWeight: FontWeight.w800, fontSize: 14)),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: onBook,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2563EB),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                elevation: 0,
              ),
              child: const Text('Book', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}

class RelatedServiceCard extends StatelessWidget {
  final String name;
  final IconData icon;

  const RelatedServiceCard({super.key, required this.name, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 6, offset: const Offset(0, 3)),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: const Color(0xFF2563EB), size: 36),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(
              name,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.black87),
              maxLines: 2,
            ),
          ),
        ],
      ),
    );
  }
}

class TakeCareServiceDetailPage extends StatelessWidget {
  final TakeCareService service;

  TakeCareServiceDetailPage({super.key, required this.service});

  final TextEditingController _searchController = TextEditingController();

  final List<Doctor> doctors = [
    Doctor(id: 'd1', name: 'Dr. Arun Kumar', specialization: 'General Physician', experienceYears: 5, rating: 4.8, fee: 500),
    Doctor(id: 'd2', name: 'Dr. Meena Ravi', specialization: 'Family Doctor', experienceYears: 8, rating: 4.9, fee: 400),
  ];

  final List<Map<String, dynamic>> relatedServices = [
    {'name': 'Cardiology', 'icon': Icons.favorite},
    {'name': 'Pediatrics', 'icon': Icons.child_care},
    {'name': 'Dermatology', 'icon': Icons.spa},
    {'name': 'Laboratory Tests', 'icon': Icons.science},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Color(0xFF2563EB)),
        titleSpacing: 0,
        title: const Text(
          'SysInd Take Care',
          style: TextStyle(color: Color(0xFF2563EB), fontWeight: FontWeight.bold, fontSize: 20),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Bar
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F4F6),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextField(
                  controller: _searchController,
                  decoration: const InputDecoration(
                    hintText: 'Search doctors or services',
                    hintStyle: TextStyle(color: Color(0xFF9CA3AF), fontSize: 16),
                    prefixIcon: Icon(Icons.search, color: Color(0xFF9CA3AF)),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
            ),
            
            // Service Title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                service.name,
                style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: Color(0xFF111827)),
              ),
            ),
            
            const SizedBox(height: 16),

            // Banner / Illustration
            Container(
              height: 180,
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 16.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: const Color(0xFFE0E7FF),
                image: const DecorationImage(
                  image: NetworkImage('https://images.unsplash.com/photo-1550831107-1553da8c8464?ixlib=rb-1.2.1&auto=format&fit=crop&w=1200&q=80'),
                  fit: BoxFit.cover,
                ),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))
                ]
              ),
            ),

            const SizedBox(height: 24),
            
            // Description
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                "${service.name} provides basic health checkups, diagnosis, and treatment recommendations from qualified doctors.",
                style: const TextStyle(fontSize: 14, color: Color(0xFF4B5563), height: 1.5),
              ),
            ),

            const SizedBox(height: 24),

            // Sub-Services List (Doctors)
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Text('Available Doctors', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
            ),
            ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: doctors.length,
              itemBuilder: (context, index) {
                return DoctorCard(
                  doctor: doctors[index],
                  onBook: () {
                    // booking logic
                    Provider.of<TakeCareProvider>(context, listen: false).addAppointment(
                      TakeCareAppointment(
                        id: DateTime.now().millisecondsSinceEpoch.toString(),
                        service: service,
                        doctorName: doctors[index].name,
                        hospitalName: 'Apollo Clinic',
                        dateTime: DateTime.now().add(const Duration(days: 1)),
                        mode: 'In-person',
                      )
                    );
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Appointment Booked with ${doctors[index].name}!')));
                  },
                );
              },
            ),

            const SizedBox(height: 24),

            // Related Services Section
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Text('Related Services', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
            ),
            
            SizedBox(
              height: 120,
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                scrollDirection: Axis.horizontal,
                itemCount: relatedServices.length,
                itemBuilder: (context, index) {
                  return RelatedServiceCard(
                    name: relatedServices[index]['name'],
                    icon: relatedServices[index]['icon'],
                  );
                },
              ),
            ),

            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}
