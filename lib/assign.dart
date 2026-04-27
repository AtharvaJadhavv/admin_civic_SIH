/*
// lib/assign.dart

import 'package:flutter/material.dart';
import 'issue_model.dart';

class AssignScreen extends StatefulWidget {
  final Issue? issue;

  const AssignScreen({Key? key, this.issue}) : super(key: key);

  @override
  State<AssignScreen> createState() => _AssignScreenState();
}

class _AssignScreenState extends State<AssignScreen> {
  String? _selectedDepartment;
  String? _selectedStaff;
  int _currentStep = 1; // 1: Reported, 2: Assign, 3: Resolved

  final List<String> _departments = [
    'Public Works',
    'Water Department',
    'Transportation',
    'Emergency Services',
    'Parks & Recreation',
    'Environmental Services'
  ];

  final Map<String, List<String>> _departmentStaff = {
    'Public Works': ['John Smith', 'Sarah Johnson', 'Mike Wilson', 'Emma Davis'],
    'Water Department': ['Robert Brown', 'Lisa Garcia', 'David Miller', 'Anna Taylor'],
    'Transportation': ['Chris Anderson', 'Jennifer White', 'Mark Thompson', 'Amy Clark'],
    'Emergency Services': ['Steve Martinez', 'Rachel Lee', 'Tom Jackson', 'Laura Rodriguez'],
    'Parks & Recreation': ['Kevin Moore', 'Michelle Hall', 'Brian Adams', 'Susan Wright'],
    'Environmental Services': ['Paul Nelson', 'Diana King', 'Andrew Baker', 'Nicole Hill']
  };

  // Default issue if none provided
  late Issue _currentIssue;

  @override
  void initState() {
    super.initState();
    _currentIssue = widget.issue ?? Issue(
      title: 'Water Main Break',
      location: 'Oak Street & 7th Avenue',
      description: 'Large leak causing flooding',
      aiTag: 'AI: WATER',
      category: 'Water',
      timeAgo: '2 hours ago',
      icon: Icons.water_drop,
      iconBgColor: Colors.blue.shade100,
    );

    // Set default department based on issue category
    _selectedDepartment = _getDepartmentForCategory(_currentIssue.category);
  }

  String _getDepartmentForCategory(String category) {
    switch (category.toLowerCase()) {
      case 'water': return 'Water Department';
      case 'roads': return 'Transportation';
      case 'garbage': return 'Environmental Services';
      case 'electrical': return 'Public Works';
      default: return 'Public Works';
    }
  }

  void _assignTask() {
    if (_selectedDepartment != null && _selectedStaff != null) {
      setState(() {
        _currentStep = 3; // Move to resolved step
      });

      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Row(
            children: [
              Icon(Icons.check_circle, color: Colors.green, size: 28),
              SizedBox(width: 12),
              Text('Task Assigned Successfully'),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Issue: ${_currentIssue.title}'),
              SizedBox(height: 8),
              Text('Department: $_selectedDepartment'),
              SizedBox(height: 8),
              Text('Assigned to: $_selectedStaff'),
              SizedBox(height: 16),
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.green.shade200),
                ),
                child: Row(
                  children: [
                    Icon(Icons.notifications_active, color: Colors.green, size: 20),
                    SizedBox(width: 8),
                    Expanded(child: Text('Notification sent to assigned staff member')),
                  ],
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pushReplacementNamed(context, '/dashboard');
              },
              child: Text('Back to Dashboard'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pushReplacementNamed(context, '/issues');
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
              child: Text('View All Issues', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please select both department and staff member'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    _buildIssueCard(),
                    SizedBox(height: 24),
                    _buildAIRecommendation(),
                    SizedBox(height: 24),
                    _buildAssignmentForm(),
                    SizedBox(height: 24),
                    _buildProgressIndicator(),
                    SizedBox(height: 32),
                    _buildAssignButton(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CircleAvatar(
            backgroundColor: Colors.deepPurple,
            child: IconButton(
              icon: Icon(Icons.chevron_left, color: Colors.white),
              onPressed: () => Navigator.pushReplacementNamed(context, '/dashboard'),
            ),
          ),
          Column(
            children: [
              Text('Task Assignment', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              Text('1 issue to assign', style: TextStyle(color: Colors.grey)),
            ],
          ),
          CircleAvatar(
            backgroundColor: Colors.deepPurple,
            child: IconButton(
              icon: Icon(Icons.more_vert, color: Colors.white),
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  builder: (context) => Container(
                    padding: EdgeInsets.all(20),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ListTile(
                          leading: Icon(Icons.history),
                          title: Text('Assignment History'),
                          onTap: () => Navigator.pop(context),
                        ),
                        ListTile(
                          leading: Icon(Icons.priority_high),
                          title: Text('Mark as Priority'),
                          onTap: () => Navigator.pop(context),
                        ),
                        ListTile(
                          leading: Icon(Icons.share),
                          title: Text('Share Issue'),
                          onTap: () => Navigator.pop(context),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIssueCard() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: _currentIssue.iconBgColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(_currentIssue.icon, color: Colors.black54, size: 24),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_currentIssue.title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.location_on, size: 16, color: Colors.red),
                    SizedBox(width: 4),
                    Text(_currentIssue.location, style: TextStyle(color: Colors.grey[600])),
                  ],
                ),
                SizedBox(height: 8),
                Text(_currentIssue.description, style: TextStyle(color: Colors.grey[700])),
              ],
            ),
          ),
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: Colors.red,
              shape: BoxShape.circle,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAIRecommendation() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.purple.shade50, Colors.blue.shade50],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.purple.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.psychology, color: Colors.purple, size: 20),
              SizedBox(width: 8),
              Text('AI Recommendation', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.purple)),
            ],
          ),
          SizedBox(height: 12),
          Text('Public Works → Emergency Team', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          SizedBox(height: 8),
          Text('High priority water issue requires immediate response', style: TextStyle(color: Colors.grey[700])),
        ],
      ),
    );
  }

  Widget _buildAssignmentForm() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Department', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          SizedBox(height: 12),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(12),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                isExpanded: true,
                value: _selectedDepartment,
                hint: Text('Select Department'),
                items: _departments.map((String department) {
                  return DropdownMenuItem<String>(
                    value: department,
                    child: Text(department),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedDepartment = newValue;
                    _selectedStaff = null; // Reset staff selection
                  });
                },
              ),
            ),
          ),
          SizedBox(height: 20),
          Text('Staff Member', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          SizedBox(height: 12),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(12),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                isExpanded: true,
                value: _selectedStaff,
                hint: Text('Select Staff'),
                items: _selectedDepartment != null
                    ? _departmentStaff[_selectedDepartment!]?.map((String staff) {
                  return DropdownMenuItem<String>(
                    value: staff,
                    child: Text(staff),
                  );
                }).toList()
                    : [],
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedStaff = newValue;
                  });
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressIndicator() {
    return Row(
      children: [
        _buildStepIndicator(1, 'Reported', Colors.green, true),
        Expanded(child: _buildProgressLine(1)),
        _buildStepIndicator(2, 'Assign', Colors.orange, _currentStep >= 2),
        Expanded(child: _buildProgressLine(2)),
        _buildStepIndicator(3, 'Resolved', Colors.grey, _currentStep >= 3),
      ],
    );
  }

  Widget _buildStepIndicator(int step, String label, Color color, bool isActive) {
    return Column(
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: isActive ? color : Colors.grey.shade300,
            shape: BoxShape.circle,
          ),
          child: isActive
              ? Icon(Icons.check, color: Colors.white, size: 16)
              : null,
        ),
        SizedBox(height: 8),
        Text(label, style: TextStyle(
          fontSize: 12,
          color: isActive ? color : Colors.grey,
          fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
        )),
      ],
    );
  }

  Widget _buildProgressLine(int step) {
    return Container(
      height: 2,
      color: _currentStep > step ? Colors.green : Colors.grey.shade300,
    );
  }

  Widget _buildAssignButton() {
    return Container(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _assignTask,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        ).copyWith(
          backgroundColor: MaterialStateProperty.all(Colors.transparent),
        ),
        child: Ink(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.purple, Colors.blue],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            borderRadius: BorderRadius.circular(30),
          ),
          child: Container(
            alignment: Alignment.center,
            child: Text('Assign Task', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNavBar() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(Icons.dashboard, 'Dashboard', false, '/dashboard'),
          _buildNavItem(Icons.list_alt, 'Issues', false, '/issues'),
          _buildNavItem(Icons.person_add, 'Assign', true, '/assign'),
          _buildNavItem(Icons.settings, 'Settings', false, '/settings'),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isActive, String route) {
    return GestureDetector(
      onTap: () {
        if (route != '/assign') {
          Navigator.pushReplacementNamed(context, route);
        }
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: isActive
                  ? LinearGradient(colors: [Colors.purple, Colors.blue])
                  : null,
              color: isActive ? null : Colors.transparent,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              icon,
              color: isActive ? Colors.white : Colors.grey,
              size: 24,
            ),
          ),
          SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: isActive ? Colors.black : Colors.grey,
              fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}*/
