import 'package:flutter/material.dart';
import 'features_page.dart';
import 'security_page.dart';
import 'help_page.dart';
import 'about_page.dart';
import 'auth_pages.dart';
import 'service_detail_page.dart';
import 'cloud/cloud_module.dart';
import 'diary/diary_module.dart';
import 'tender/tender_module.dart';
import 'freespeech/freespeech_module.dart';
import 'magazine/magazine_module.dart';
import 'travel/travel_module.dart';
import 'jobportal/jobportal_module.dart';
import 'virtualroom/virtualroom_module.dart';
import 'nearby/nearby_module.dart';
import 'newproject/newproject_module.dart';
import 'sysindproducts/sysindproducts_module.dart';
import 'growplus/growplus_module.dart';
import 'rent/rent_module.dart';
import 'teamplus/teamplus_module.dart';
import 'ecommerce/ecommerce_module.dart';
import 'service/service_module.dart';
import 'takecare/takecare_module.dart';
import 'meetplus/meetplus_module.dart';
import 'consultant/consultant_module.dart';
import 'inhouse/inhouse_module.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  void _navigateToPage(int index) {
    if (index == 0) return; // Already on home
    
    Widget page;
    switch (index) {
      case 1:
        page = const FeaturesPage();
        break;
      case 2:
        page = const SecurityPage();
        break;
      case 3:
        page = const HelpPage();
        break;
      case 4:
        page = const AboutPage();
        break;
      default:
        return;
    }
    
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => page),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'SysInd',
          style: TextStyle(
            color: Color(0xFF0066FF),
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black, size: 28),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Section
            _buildHeroSection(),
            
            const SizedBox(height: 32),
            
            // Features Section
            _buildFeaturesSection(),
            
            const SizedBox(height: 32),
            
            // Services Section
            _buildServicesSection(),
            
            const SizedBox(height: 100),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildHeroSection() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Connect, active, and easy access digital world',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                        height: 1.3,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'A collection of tools, information, and services all in one place with secure and easy access.',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.black54,
                        height: 1.4,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 24),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const CreateAccountPage(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF0066FF),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 12,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            elevation: 0,
                          ),
                          child: const Text(
                            'Create account',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const LoginPage(),
                              ),
                            );
                          },
                          style: TextButton.styleFrom(
                            foregroundColor: Colors.black,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 12,
                            ),
                          ),
                          child: const Text(
                            'Log in',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Flexible(
                flex: 0,
                child: _buildShieldIcon(),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildShieldIcon() {
    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF0066FF).withOpacity(0.1),
            const Color(0xFF00BFFF).withOpacity(0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Stack(
        children: [
          // Network lines background
          Positioned.fill(
            child: CustomPaint(
              painter: NetworkLinesPainter(),
            ),
          ),
          // Shield icon
          Center(
            child: Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF0066FF),
                    Color(0xFF00BFFF),
                  ],
                ),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF0066FF).withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: const Icon(
                Icons.check_circle_outline,
                color: Colors.white,
                size: 40,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturesSection() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Information that\'s secure, private, and puts you in control',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black,
              height: 1.3,
            ),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 20),
          _buildFeatureItem('Connect in World'),
          const SizedBox(height: 12),
          _buildFeatureItem('Connect in Professional'),
          const SizedBox(height: 12),
          _buildFeatureItem('SysInd keep people confidential data'),
          const SizedBox(height: 12),
          _buildFeatureItem('SysInd Product is designed for business'),
        ],
      ),
    );
  }

  Widget _buildFeatureItem(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 8,
          height: 8,
          margin: const EdgeInsets.only(top: 6),
          decoration: const BoxDecoration(
            color: Color(0xFF0066FF),
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 15,
              color: Colors.black87,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildServicesSection() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'What we offer',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: const Row(
                  children: [
                    Text(
                      'See all',
                      style: TextStyle(
                        color: Color(0xFF0066FF),
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(width: 4),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 14,
                      color: Color(0xFF0066FF),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildServicesGrid(),
        ],
      ),
    );
  }

  Widget _buildServicesGrid() {
    final services = [
      ServiceItem('Cloud', Icons.cloud_outlined, const Color(0xFF00BFFF)),
      ServiceItem('Diary', Icons.book_outlined, const Color(0xFFFFA500)),
      ServiceItem('Tender', Icons.gavel_outlined, const Color(0xFF0066FF)),
      ServiceItem('Job portal', Icons.work_outline, const Color(0xFF0066FF)),
      ServiceItem('Freespeech', Icons.campaign_outlined, const Color(0xFFFFA500)),
      ServiceItem('Magazine', Icons.auto_stories_outlined, const Color(0xFF00CED1)),
      ServiceItem('Travel', Icons.flight_outlined, const Color(0xFF00BFFF)),
      ServiceItem('Virtual room', Icons.video_call_outlined, const Color(0xFFE91E63)),
      ServiceItem('Nearby', Icons.location_on_outlined, const Color(0xFFFFA500)),
      ServiceItem('New Project', Icons.rocket_launch_outlined, const Color(0xFF0066FF)),
      ServiceItem('Sysind Products', Icons.inventory_2_outlined, const Color(0xFF3F51B5)),
      ServiceItem('Grow+', Icons.trending_up_outlined, const Color(0xFF4CAF50)),
      ServiceItem('Rent', Icons.home_outlined, const Color(0xFFE91E63)),
      ServiceItem('Team+', Icons.groups_outlined, const Color(0xFF0066FF)),
      ServiceItem('E-commerce', Icons.shopping_cart_outlined, const Color(0xFFFF6B35)),
      ServiceItem('Service', Icons.support_agent_outlined, const Color(0xFF00CED1)),
      ServiceItem('Take care', Icons.favorite_outlined, const Color(0xFFE91E63)),
      ServiceItem('Meet+', Icons.video_camera_front_outlined, const Color(0xFF673AB7)),
      ServiceItem('Consultant', Icons.business_center_outlined, const Color(0xFF9C27B0)),
      ServiceItem('InHouse', Icons.business_outlined, const Color(0xFF0066FF)),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 1.0,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: services.length,
      itemBuilder: (context, index) {
        return _buildServiceCard(services[index]);
      },
    );
  }

  Widget _buildServiceCard(ServiceItem service) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            // Navigate to modules
            if (service.name == 'Cloud') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CloudModule(),
                ),
              );
            } else if (service.name == 'Diary') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const DiaryDashboard(),
                ),
              );
            } else if (service.name == 'Tender') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const TenderDashboard(),
                ),
              );
            } else if (service.name == 'Job portal') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const JobPortalModule(),
                ),
              );
            } else if (service.name == 'Freespeech') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const FreeSpeechHomePage(),
                ),
              );
            } else if (service.name == 'Magazine') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const MagazineHomePage(),
                ),
              );
            } else if (service.name == 'Travel') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const TravelHomePage(),
                ),
              );
            } else if (service.name == 'Virtual room') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const VirtualRoomModule(),
                ),
              );
            } else if (service.name == 'Nearby') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const NearbyModule(),
                ),
              );
            } else if (service.name == 'New Project') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const NewProjectModule(),
                ),
              );
            } else if (service.name == 'Sysind Products') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SysindProductsModule(),
                ),
              );
            } else if (service.name == 'Grow+') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const GrowPlusModule(),
                ),
              );
            } else if (service.name == 'Rent') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const RentModule(),
                ),
              );
            } else if (service.name == 'Team+') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const TeamPlusModule(),
                ),
              );
            } else if (service.name == 'E-commerce') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const EcommerceModule(),
                ),
              );
            } else if (service.name == 'Service') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ServiceModule(),
                ),
              );
            } else if (service.name == 'Take care') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const TakeCareModule(),
                ),
              );
            } else if (service.name == 'Meet+') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const MeetPlusModule(),
                ),
              );
            } else if (service.name == 'Consultant') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ConsultantModule(),
                ),
              );
            } else if (service.name == 'InHouse') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const InHouseModule(),
                ),
              );
            } else {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ServiceDetailPage(
                    serviceName: service.name,
                    icon: service.icon,
                    color: service.color,
                  ),
                ),
              );
            }
          },
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: service.color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    service.icon,
                    color: service.color,
                    size: 24,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  service.name,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                    height: 1.1,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNavigationBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Container(
          height: 60,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(Icons.home, 'Home', 0),
              _buildNavItem(Icons.dashboard_outlined, 'Features', 1),
              _buildNavItem(Icons.security_outlined, 'Security', 2),
              _buildNavItem(Icons.help_outline, 'Help', 3),
              _buildNavItem(Icons.person_outline, 'About', 4),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    final isSelected = _selectedIndex == index;
    return InkWell(
      onTap: () {
        _navigateToPage(index);
      },
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected ? const Color(0xFF0066FF) : Colors.grey,
              size: 26,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: isSelected ? const Color(0xFF0066FF) : Colors.grey,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ServiceItem {
  final String name;
  final IconData icon;
  final Color color;

  ServiceItem(this.name, this.icon, this.color);
}

class NetworkLinesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF0066FF).withOpacity(0.1)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    // Draw network-like lines
    final path = Path();
    
    // Horizontal lines
    for (var i = 0; i < 8; i++) {
      final y = (size.height / 8) * i;
      path.moveTo(0, y);
      path.lineTo(size.width, y);
    }
    
    // Vertical lines
    for (var i = 0; i < 8; i++) {
      final x = (size.width / 8) * i;
      path.moveTo(x, 0);
      path.lineTo(x, size.height);
    }
    
    // Diagonal lines
    for (var i = -5; i < 10; i++) {
      final startX = i * 20.0;
      path.moveTo(startX, 0);
      path.lineTo(startX + size.height, size.height);
    }

    canvas.drawPath(path, paint);

    // Draw some dots
    final dotPaint = Paint()
      ..color = const Color(0xFF0066FF).withOpacity(0.2)
      ..style = PaintingStyle.fill;

    for (var i = 0; i < 15; i++) {
      final x = (i * 17.0) % size.width;
      final y = (i * 13.0) % size.height;
      canvas.drawCircle(Offset(x, y), 2, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
