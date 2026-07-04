import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'takecare_state.dart';

class TakeCareAppointmentsPage extends StatefulWidget {
  final VoidCallback onBookAppointment;

  const TakeCareAppointmentsPage({super.key, required this.onBookAppointment});

  @override
  State<TakeCareAppointmentsPage> createState() => _TakeCareAppointmentsPageState();
}

class _TakeCareAppointmentsPageState extends State<TakeCareAppointmentsPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        titleSpacing: 16,
        title: const Text('My Appointments', style: TextStyle(color: Color(0xFF2563EB), fontWeight: FontWeight.bold, fontSize: 20)),
        bottom: TabBar(
          controller: _tabController,
          labelColor: const Color(0xFF2563EB),
          unselectedLabelColor: const Color(0xFF6B7280),
          indicatorColor: const Color(0xFF2563EB),
          indicatorWeight: 3,
          labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          tabs: const [
            Tab(text: 'Upcoming'),
            Tab(text: 'Completed'),
            Tab(text: 'Cancelled'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildAppointmentList(AppointmentStatus.upcoming),
          _buildAppointmentList(AppointmentStatus.completed),
          _buildAppointmentList(AppointmentStatus.cancelled),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: widget.onBookAppointment,
        backgroundColor: const Color(0xFF2563EB),
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('Book Appointment', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildAppointmentList(AppointmentStatus statusFilter) {
    return Consumer<TakeCareProvider>(
      builder: (context, provider, child) {
        final filteredAppointments = provider.appointments.where((a) => a.status == statusFilter).toList();

        if (filteredAppointments.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.calendar_today_outlined, size: 80, color: Colors.grey[300]),
                const SizedBox(height: 16),
                const Text('No appointments scheduled', style: TextStyle(color: Color(0xFF6B7280), fontSize: 16, fontWeight: FontWeight.w600)),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: widget.onBookAppointment,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2563EB),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: const Text('Book Now', style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16.0),
          itemCount: filteredAppointments.length,
          itemBuilder: (context, index) {
            return AppointmentCard(appointment: filteredAppointments[index]);
          },
        );
      },
    );
  }
}

class AppointmentCard extends StatelessWidget {
  final TakeCareAppointment appointment;

  const AppointmentCard({super.key, required this.appointment});

  @override
  Widget build(BuildContext context) {
    Color statusColor = const Color(0xFF2563EB); // Default to blue
    String statusText = 'UPCOMING';

    switch (appointment.status) {
      case AppointmentStatus.upcoming:
        statusColor = const Color(0xFF2563EB); // Blue
        statusText = 'UPCOMING';
        break;
      case AppointmentStatus.completed:
        statusColor = const Color(0xFF10B981); // Green
        statusText = 'COMPLETED';
        break;
      case AppointmentStatus.cancelled:
        statusColor = const Color(0xFFEF4444); // Red
        statusText = 'CANCELLED';
        break;
      default:
        break;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF3F4F6)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: const Color(0xFFE0E7FF), borderRadius: BorderRadius.circular(12)),
                  child: Icon(appointment.service.icon, color: const Color(0xFF2563EB), size: 24),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(appointment.doctorName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF111827))),
                      const SizedBox(height: 4),
                      Text('${appointment.hospitalName} • ${appointment.service.name}', style: const TextStyle(color: Color(0xFF6B7280), fontSize: 13, fontWeight: FontWeight.w500)),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(color: const Color(0xFFF3F4F6), borderRadius: BorderRadius.circular(4)),
                        child: Text(appointment.mode, style: const TextStyle(color: Color(0xFF4B5563), fontSize: 11, fontWeight: FontWeight.w600)),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: statusColor.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                  child: Text(statusText, style: TextStyle(color: statusColor, fontSize: 10, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
          
          const Divider(height: 1, color: Color(0xFFF3F4F6)),
          
          // Date, Time, Location
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Row(
                  children: [
                    const Icon(Icons.calendar_today, size: 16, color: Color(0xFF9CA3AF)),
                    const SizedBox(width: 8),
                    Text('${appointment.dateTime.day}/${appointment.dateTime.month}/${appointment.dateTime.year}', style: const TextStyle(color: Color(0xFF4B5563), fontSize: 13)),
                    const SizedBox(width: 16),
                    const Icon(Icons.access_time, size: 16, color: Color(0xFF9CA3AF)),
                    const SizedBox(width: 8),
                    Text('${appointment.dateTime.hour}:${appointment.dateTime.minute.toString().padLeft(2, '0')}', style: const TextStyle(color: Color(0xFF4B5563), fontSize: 13)),
                  ],
                ),
                const SizedBox(height: 8),
                if (appointment.address != null)
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined, size: 16, color: Color(0xFF9CA3AF)),
                      const SizedBox(width: 8),
                      Expanded(child: Text(appointment.address!, style: const TextStyle(color: Color(0xFF4B5563), fontSize: 13), overflow: TextOverflow.ellipsis, maxLines: 1)),
                    ],
                  ),
              ],
            ),
          ),

          // Action Buttons
          if (appointment.status == AppointmentStatus.upcoming)
            Padding(
              padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        // View Details
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF2563EB), 
                        side: const BorderSide(color: Color(0xFF2563EB)),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: const Text('View Details'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        // Reschedule logic
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFFF59E0B), 
                        side: const BorderSide(color: Color(0xFFF59E0B)),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: const Text('Reschedule'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Provider.of<TakeCareProvider>(context, listen: false).cancelAppointment(appointment.id);
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFFEF4444),
                        side: const BorderSide(color: Color(0xFFEF4444)),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: const Text('Cancel'),
                    ),
                  ),
                ],
              ),
            ),
          if (appointment.status != AppointmentStatus.upcoming)
            Padding(
              padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
              child: SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    // View details logic
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF2563EB), 
                    side: const BorderSide(color: Color(0xFF2563EB)),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: const Text('View Details'),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
