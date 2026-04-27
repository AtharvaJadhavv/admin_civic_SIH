import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'issuemanagement.dart';
import 'communication.dart';
import 'analytics.dart'; // Add this import

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;
  final List<Marker> _markers = [];
  static const LatLng _initialPosition = LatLng(18.5204, 73.8567);
  int _selectedFilterIndex = 0;

  @override
  void initState() {
    super.initState();
    _addSampleMarkers();
  }

  void _addSampleMarkers() {
    setState(() {
      _markers.add(
        Marker(
            point: const LatLng(18.5314, 73.8450),
            width: 80,
            height: 80,
            child: Tooltip(
              message: 'Pothole: Urgent attention needed',
              child: Icon(Icons.location_pin, size: 40, color: Colors.red.shade700),
            )
        ),
      );
      _markers.add(
        Marker(
          point: const LatLng(18.5204, 73.8567),
          width: 80,
          height: 80,
          child: Tooltip(
            message: 'Streetlight Out: Reported 2 days ago',
            child: Icon(Icons.location_pin, size: 40, color: Colors.orange.shade700),
          ),
        ),
      );
      _markers.add(
        Marker(
          point: const LatLng(18.5144, 73.8780),
          width: 80,
          height: 80,
          child: Tooltip(
            message: 'Garbage Overflow: Collection pending',
            child: Icon(Icons.location_pin, size: 40, color: Colors.green.shade700),
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    // Define the pages for each tab
    final List<Widget> pages = [
      _buildDashboardContent(),         // Index 0 - Dashboard
      const IssueManagementScreen(),    // Index 1 - Issues
      const CommunicationScreen(),      // Index 2 - Communication
      const AnalyticsScreen(),          // Index 3 - Analytics (moved from settings placeholder)
    ];

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.indigo.shade50.withOpacity(0.5),
              Colors.grey.shade50,
            ],
          ),
        ),
        child: pages[_selectedIndex],
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildDashboardContent() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildAppBar(),
            const SizedBox(height: 24),
            _buildStatsGrid(),
            const SizedBox(height: 24),
            _buildAIPriorityAlert(),
            const SizedBox(height: 24),
            _buildQuickFilters(),
            const SizedBox(height: 24),
            _buildIssueLocationsMap(),
          ],
        ),
      ),
    );
  }

  Widget _buildIssueLocationsMap() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Issue Locations',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 200,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: FlutterMap(
              options: const MapOptions(
                initialCenter: _initialPosition,
                initialZoom: 12.0,
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.example.civicconnect_admin',
                ),
                MarkerLayer(
                  markers: _markers,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAppBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Dashboard',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            Text(
              'Welcome back, Admin',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ],
        ),
        CircleAvatar(
          backgroundColor: Colors.deepPurple.shade300,
          child: const Text(
            'A',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }

  Widget _buildStatsGrid() {
    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        _buildStatCard('Pending', '12', Icons.pending_actions, Colors.orange, 'Awaiting review'),
        _buildStatCard('In Progress', '8', Icons.construction, Colors.blue, 'Being worked on'),
        _buildStatCard('Resolved', '24', Icons.check_circle, Colors.green, 'Completed today'),
        _buildStatCard('Escalated', '3', Icons.warning, Colors.red, 'Urgent attention'),
      ],
    );
  }

  Widget _buildStatCard(String title, String count, IconData icon, Color color, String subtitle) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color),
              const Spacer(),
              Text(
                count,
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const Spacer(),
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          Text(
            subtitle,
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildAIPriorityAlert() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.amber.shade100,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.amber.shade400),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.flash_on, color: Colors.amber),
              SizedBox(width: 8),
              Text('AI Priority Alert', style: TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 8),
          const Text('Water main break on Oak Street requires immediate attention.'),
          const SizedBox(height: 12),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text('Critical', style: TextStyle(color: Colors.white, fontSize: 12)),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.location_on, size: 16, color: Colors.grey),
              const Text('Oak St & 7th Ave', style: TextStyle(color: Colors.grey)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickFilters() {
    final filters = [
      {'label': 'All Issues', 'icon': Icons.all_inclusive},
      {'label': 'Garbage', 'icon': Icons.delete},
      {'label': 'Roads', 'icon': Icons.edit_road},
      {'label': 'Water', 'icon': Icons.water_drop},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Quick Filters',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 40,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: filters.length,
            itemBuilder: (context, index) {
              bool isSelected = _selectedFilterIndex == index;
              return GestureDetector(
                onTap: () => setState(() => _selectedFilterIndex = index),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.only(right: 10),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.deepPurple.shade400 : Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      Icon(filters[index]['icon'] as IconData,
                          size: 18,
                          color: isSelected ? Colors.white : Colors.grey.shade600),
                      const SizedBox(width: 8),
                      Text(
                        filters[index]['label'] as String,
                        style: TextStyle(
                            color: isSelected ? Colors.white : Colors.black,
                            fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildBottomNavBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            spreadRadius: 1,
            blurRadius: 10,
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        type: BottomNavigationBarType.fixed,
        showUnselectedLabels: true,
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(Icons.list_alt), label: 'Issues'),
          BottomNavigationBarItem(icon: Icon(Icons.send), label: 'Communication'),
          BottomNavigationBarItem(icon: Icon(Icons.analytics), label: 'Analytics'),
        ],
      ),
    );
  }
}