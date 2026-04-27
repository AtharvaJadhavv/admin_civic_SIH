/*
import 'package:flutter/material.dart';
import 'issue_model.dart'; // Import the model

class IssueManagementScreen extends StatefulWidget {
  const IssueManagementScreen({Key? key}) : super(key: key);

  @override
  State<IssueManagementScreen> createState() => _IssueManagementScreenState();
}

class _IssueManagementScreenState extends State<IssueManagementScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Issue> _filteredIssues = [];

  // Sample data for the list of issues with actual problem images
  final List<Issue> _allIssues = [
    Issue(
      title: 'Multiple Potholes on Main Road',
      location: 'Oak Street & 7th Avenue',
      description: 'Multiple deep potholes causing vehicle damage and safety hazards. Water accumulation makes the issue worse during rains. Urgent repair needed.',
      aiTag: 'AI: ROADS',
      category: 'Roads',
      timeAgo: '2 hours ago',
      icon: Icons.edit_road,
      iconBgColor: Colors.orange.shade100,
      imageUrl: 'https://images.unsplash.com/photo-158312176-b5d3be6d5c0c?w=400&h=200&fit=crop&crop=center', // Real pothole image
    ),
    Issue(
      title: 'Broken Traffic Light',
      location: 'Elm Street near School Zone',
      description: 'Traffic signal is completely non-functional with exposed wiring. Creating major safety hazard especially during school hours. Emergency repair required.',
      aiTag: 'AI: ELECTRICAL',
      category: 'Electrical',
      timeAgo: '4 hours ago',
      icon: Icons.traffic,
      iconBgColor: Colors.red.shade100,
      imageUrl: 'https://images.unsplash.com/photo-15581689-0e28dd1d3ebd?w=400&h=200&fit=crop&crop=center', // Broken traffic light
    ),
    Issue(
      title: 'Water Main Break',
      location: 'Pine Avenue & 3rd Street',
      description: 'Large water leak causing street flooding. Multiple residents affected, water pressure low in surrounding area. Pipe replacement needed.',
      aiTag: 'AI: WATER',
      category: 'Water',
      timeAgo: '6 hours ago',
      icon: Icons.water_drop,
      iconBgColor: Colors.blue.shade100,
      imageUrl: 'https://images.unsplash.com/photo-158183358-2c8b550f87b3?w=400&h=200&fit=crop&crop=center', // Water leak image
    ),
    Issue(
      title: 'Garbage Overflow',
      location: 'Market Street Commercial Area',
      description: 'Dumpster overflow attracting pests and creating unsanitary conditions. Collection schedule needs adjustment for this high-traffic area.',
      aiTag: 'AI: WASTE',
      category: 'Garbage',
      timeAgo: '1 day ago',
      icon: Icons.delete_outline,
      iconBgColor: Colors.green.shade100,
      imageUrl: 'https://images.unsplash.com/photo-15586166-fcd25c85cd64?w=400&h=200&fit=crop&crop=center', // Garbage overflow image
    ),
  ];

  @override
  void initState() {
    super.initState();
    _filteredIssues = List.from(_allIssues);
    _searchController.addListener(_filterIssues);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterIssues() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        _filteredIssues = List.from(_allIssues);
      } else {
        _filteredIssues = _allIssues.where((issue) {
          return issue.title.toLowerCase().contains(query) ||
              issue.location.toLowerCase().contains(query) ||
              issue.description.toLowerCase().contains(query) ||
              issue.category.toLowerCase().contains(query);
        }).toList();
      }
    });
  }

  void _removeIssue(Issue issue) {
    setState(() {
      _allIssues.remove(issue);
      _filteredIssues.remove(issue);
    });
  }

  void _navigateToAssign(Issue issue) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Assign Issue'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Issue: ${issue.title}', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('Location: ${issue.location}', style: TextStyle(color: Colors.grey.shade600)),
            SizedBox(height: 16),
            Text('Assign to:', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
            SizedBox(height: 12),
            _buildAssignOption(context, issue, 'Nearest NGO', Icons.volunteer_activism, Colors.green),
            SizedBox(height: 8),
            _buildAssignOption(context, issue, 'Political Organization', Icons.account_balance, Colors.blue),
            SizedBox(height: 8),
            _buildAssignOption(context, issue, 'PMC', Icons.business, Colors.orange),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
        ],
      ),
    );
  }

  Widget _buildAssignOption(BuildContext context, Issue issue, String organization, IconData icon, Color color) {
    return InkWell(
      onTap: () {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Issue "${issue.title}" assigned to $organization'),
            backgroundColor: color,
            duration: Duration(seconds: 3),
          ),
        );
      },
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                organization,
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),
            _buildSearchBar(),
            _buildStatsHeader(),
            Expanded(
              child: _filteredIssues.isEmpty && _searchController.text.isNotEmpty
                  ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.search_off, size: 64, color: Colors.grey),
                    SizedBox(height: 16),
                    Text('No issues found', style: TextStyle(fontSize: 18, color: Colors.grey)),
                  ],
                ),
              )
                  : ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _filteredIssues.length,
                itemBuilder: (context, index) {
                  return _IssueCard(
                    issue: _filteredIssues[index],
                    onRemove: _removeIssue,
                    onAssign: _navigateToAssign,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CircleAvatar(
            backgroundColor: Colors.deepPurple.withOpacity(0.1),
            child: IconButton(
              icon: const Icon(Icons.chevron_left, color: Colors.deepPurple),
              onPressed: () {
                Navigator.pushReplacementNamed(context, '/dashboard');
              },
            ),
          ),
          Column(
            children: [
              Text('Issue Management', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              Text('${_allIssues.length} active reports', style: TextStyle(color: Colors.grey)),
            ],
          ),
          CircleAvatar(
            backgroundColor: Colors.deepPurple.withOpacity(0.1),
            child: IconButton(
              icon: const Icon(Icons.refresh, color: Colors.deepPurple),
              onPressed: () {
                setState(() {
                  _filteredIssues = List.from(_allIssues);
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Issues refreshed'),
                    backgroundColor: Colors.green,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: 'Search citizen reports by location, type, or description',
          prefixIcon: const Icon(Icons.search, color: Colors.grey),
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(
            icon: Icon(Icons.clear, color: Colors.grey),
            onPressed: () {
              _searchController.clear();
            },
          )
              : null,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _buildStatsHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 5,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildStatItem('Total Reports', '${_allIssues.length}', Colors.blue),
            _buildStatItem('Pending', '${_allIssues.length - 1}', Colors.orange),
            _buildStatItem('High Priority', '2', Colors.red),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String count, Color color) {
    return Column(
      children: [
        Text(
          count,
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color),
        ),
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey),
        ),
      ],
    );
  }
}

class _IssueCard extends StatefulWidget {
  final Issue issue;
  final Function(Issue) onRemove;
  final Function(Issue) onAssign;

  const _IssueCard({
    required this.issue,
    required this.onRemove,
    required this.onAssign,
  });

  @override
  State<_IssueCard> createState() => _IssueCardState();
}

class _IssueCardState extends State<_IssueCard> {
  late String _selectedCategory;
  bool _isAcknowledged = false;
  final List<String> _categories = ['Water', 'Roads', 'Garbage', 'Electrical'];

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.issue.category;
  }

  void _acknowledgeIssue() {
    setState(() {
      _isAcknowledged = !_isAcknowledged;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isAcknowledged
            ? 'Report "${widget.issue.title}" acknowledged'
            : 'Report "${widget.issue.title}" unacknowledged'),
        backgroundColor: _isAcknowledged ? Colors.orange : Colors.grey,
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _markResolved() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Mark as Resolved'),
        content: Text('Are you sure you want to mark "${widget.issue.title}" as resolved? This will remove it from active reports.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              widget.onRemove(widget.issue);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Report "${widget.issue.title}" marked as resolved'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            child: Text('Resolve', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _viewFullImage() {
    if (widget.issue.imageUrl != null) {
      showDialog(
        context: context,
        builder: (context) => Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Issue Photo', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    IconButton(
                      icon: Icon(Icons.close, color: Colors.grey.shade600),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
              Container(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height * 0.6,
                  maxWidth: MediaQuery.of(context).size.width * 0.9,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(16),
                    bottomRight: Radius.circular(16),
                  ),
                  child: Image.network(
                    widget.issue.imageUrl!,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 200,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.error, size: 50, color: Colors.grey),
                            Text('Could not load image'),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.issue.title,
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 8),
                    Text(
                      widget.issue.description,
                      style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: widget.issue.iconBgColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(widget.issue.icon, color: Colors.black54),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.issue.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      Text(widget.issue.location, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                      Text('Citizen Report', style: const TextStyle(color: Colors.blue, fontSize: 11, fontWeight: FontWeight.w500)),
                    ],
                  ),
                ),
                Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                        color: _isAcknowledged ? Colors.orange : Colors.red,
                        shape: BoxShape.circle
                    )
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Highly compressed image in small box
            if (widget.issue.imageUrl != null)
              GestureDetector(
                onTap: _viewFullImage,
                child: Container(
                  height: 80, // Much smaller height for compression
                  width: double.infinity,
                  margin: EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey.shade300, width: 1),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Stack(
                      children: [
                        Container(
                          width: double.infinity,
                          height: 80,
                          color: Colors.grey.shade100,
                          child: Image.network(
                            widget.issue.imageUrl!,
                            width: double.infinity,
                            height: 80,
                            fit: BoxFit.cover,
                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null) return child;
                              return Container(
                                height: 80,
                                child: Center(
                                  child: SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(strokeWidth: 2),
                                  ),
                                ),
                              );
                            },
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                height: 80,
                                color: Colors.grey.shade200,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.image_not_supported, size: 24, color: Colors.grey),
                                    Text('No image', style: TextStyle(color: Colors.grey, fontSize: 10)),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                        // Semi-transparent overlay
                        Container(
                          height: 80,
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.05),
                          ),
                        ),
                        Positioned(
                          top: 4,
                          right: 4,
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.6),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.fullscreen, color: Colors.white, size: 12),
                                SizedBox(width: 2),
                                Text('View', style: TextStyle(color: Colors.white, fontSize: 9)),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

            Text(widget.issue.description, style: TextStyle(color: Colors.grey.shade700, fontSize: 13)),
            const SizedBox(height: 12),
            Row(
              children: [
                _buildTag(widget.issue.aiTag, Colors.orange.shade100),
                const SizedBox(width: 8),
                _buildDropdown(),
                const Spacer(),
                Text(widget.issue.timeAgo, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildActionButton(
                    _isAcknowledged ? 'Acknowledged' : 'Acknowledge',
                    _isAcknowledged ? Colors.orange.shade300 : Colors.orange,
                    _acknowledgeIssue,
                    flex: 2
                ),
                const SizedBox(width: 6),
                _buildActionButton('Assign', Colors.blue, () => widget.onAssign(widget.issue), flex: 2),
                const SizedBox(width: 6),
                _buildActionButton('Mark Resolved', Colors.green, _markResolved, flex: 3),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildTag(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(8)),
      child: Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      height: 24,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedCategory,
          items: _categories.map((String value) {
            return DropdownMenuItem<String>(value: value, child: Text(value, style: const TextStyle(fontSize: 12)));
          }).toList(),
          onChanged: (newValue) {
            setState(() => _selectedCategory = newValue!);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Category updated to $newValue'),
                duration: Duration(seconds: 1),
              ),
            );
          },
          icon: const Icon(Icons.arrow_drop_down, size: 18),
        ),
      ),
    );
  }

  Widget _buildActionButton(String text, Color color, VoidCallback onPressed, {int flex = 1}) {
    return Expanded(
      flex: flex,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
            backgroundColor: color,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            padding: const EdgeInsets.symmetric(vertical: 10),
            textStyle: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)
        ),
        child: Text(text),
      ),
    );
  }
}*/
import 'package:flutter/material.dart';
import 'issue_model.dart'; // Import the model

class IssueManagementScreen extends StatefulWidget {
  const IssueManagementScreen({Key? key}) : super(key: key);

  @override
  State<IssueManagementScreen> createState() => _IssueManagementScreenState();
}

class _IssueManagementScreenState extends State<IssueManagementScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Issue> _filteredIssues = [];

  // Sample data for the list of issues with actual problem images
  final List<Issue> _allIssues = [
    Issue(
      title: 'Multiple Potholes on Main Road',
      location: 'Oak Street & 7th Avenue',
      description:
      'Multiple deep potholes causing vehicle damage and safety hazards. Water accumulation makes the issue worse during rains. Urgent repair needed.',
      aiTag: 'AI: ROADS',
      category: 'Roads',
      timeAgo: '2 hours ago',
      icon: Icons.edit_road,
      iconBgColor: Colors.orange.shade100,
      imageUrl: 'assets/images/pothole.png', // ✅ Local asset
    ),
    Issue(
      title: 'Broken Traffic Light',
      location: 'Elm Street near School Zone',
      description:
      'Traffic signal is completely non-functional with exposed wiring. Creating major safety hazard especially during school hours. Emergency repair required.',
      aiTag: 'AI: ELECTRICAL',
      category: 'Electrical',
      timeAgo: '4 hours ago',
      icon: Icons.traffic,
      iconBgColor: Colors.red.shade100,
      imageUrl: 'assets/images/streetlight.png', // ✅ Local asset
    ),
    Issue(
      title: 'Water Main Break',
      location: 'Pine Avenue & 3rd Street',
      description:
      'Large water leak causing street flooding. Multiple residents affected, water pressure low in surrounding area. Pipe replacement needed.',
      aiTag: 'AI: WATER',
      category: 'Water',
      timeAgo: '6 hours ago',
      icon: Icons.water_drop,
      iconBgColor: Colors.blue.shade100,
      imageUrl: 'assets/images/waterbreak.png', // Network
    ),
    Issue(
      title: 'Garbage Overflow',
      location: 'Market Street Commercial Area',
      description:
      'Dumpster overflow attracting pests and creating unsanitary conditions. Collection schedule needs adjustment for this high-traffic area.',
      aiTag: 'AI: WASTE',
      category: 'Garbage',
      timeAgo: '1 day ago',
      icon: Icons.delete_outline,
      iconBgColor: Colors.green.shade100,
      imageUrl:
      'https://images.unsplash.com/photo-15586166-fcd25c85cd64?w=400&h=200&fit=crop&crop=center', // Network
    ),
  ];

  @override
  void initState() {
    super.initState();
    _filteredIssues = List.from(_allIssues);
    _searchController.addListener(_filterIssues);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterIssues() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        _filteredIssues = List.from(_allIssues);
      } else {
        _filteredIssues = _allIssues.where((issue) {
          return issue.title.toLowerCase().contains(query) ||
              issue.location.toLowerCase().contains(query) ||
              issue.description.toLowerCase().contains(query) ||
              issue.category.toLowerCase().contains(query);
        }).toList();
      }
    });
  }

  void _removeIssue(Issue issue) {
    setState(() {
      _allIssues.remove(issue);
      _filteredIssues.remove(issue);
    });
  }

  void _navigateToAssign(Issue issue) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Assign Issue'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Issue: ${issue.title}',
                style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('Location: ${issue.location}',
                style: TextStyle(color: Colors.grey.shade600)),
            SizedBox(height: 16),
            Text('Assign to:',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
            SizedBox(height: 12),
            _buildAssignOption(
                context, issue, 'Nearest NGO', Icons.volunteer_activism, Colors.green),
            SizedBox(height: 8),
            _buildAssignOption(context, issue, 'Political Organization',
                Icons.account_balance, Colors.blue),
            SizedBox(height: 8),
            _buildAssignOption(context, issue, 'PMC', Icons.business, Colors.orange),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
        ],
      ),
    );
  }

  Widget _buildAssignOption(BuildContext context, Issue issue, String organization,
      IconData icon, Color color) {
    return InkWell(
      onTap: () {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Issue "${issue.title}" assigned to $organization'),
            backgroundColor: color,
            duration: Duration(seconds: 3),
          ),
        );
      },
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                organization,
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),
            _buildSearchBar(),
            _buildStatsHeader(),
            Expanded(
              child: _filteredIssues.isEmpty && _searchController.text.isNotEmpty
                  ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.search_off, size: 64, color: Colors.grey),
                    SizedBox(height: 16),
                    Text('No issues found',
                        style: TextStyle(fontSize: 18, color: Colors.grey)),
                  ],
                ),
              )
                  : ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _filteredIssues.length,
                itemBuilder: (context, index) {
                  return _IssueCard(
                    issue: _filteredIssues[index],
                    onRemove: _removeIssue,
                    onAssign: _navigateToAssign,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CircleAvatar(
            backgroundColor: Colors.deepPurple.withOpacity(0.1),
            child: IconButton(
              icon: const Icon(Icons.chevron_left, color: Colors.deepPurple),
              onPressed: () {
                Navigator.pushReplacementNamed(context, '/dashboard');
              },
            ),
          ),
          Column(
            children: [
              Text('Issue Management',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              Text('${_allIssues.length} active reports',
                  style: TextStyle(color: Colors.grey)),
            ],
          ),
          CircleAvatar(
            backgroundColor: Colors.deepPurple.withOpacity(0.1),
            child: IconButton(
              icon: const Icon(Icons.refresh, color: Colors.deepPurple),
              onPressed: () {
                setState(() {
                  _filteredIssues = List.from(_allIssues);
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Issues refreshed'),
                    backgroundColor: Colors.green,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: 'Search citizen reports by location, type, or description',
          prefixIcon: const Icon(Icons.search, color: Colors.grey),
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(
            icon: Icon(Icons.clear, color: Colors.grey),
            onPressed: () {
              _searchController.clear();
            },
          )
              : null,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _buildStatsHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 5,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildStatItem('Total Reports', '${_allIssues.length}', Colors.blue),
            _buildStatItem('Pending', '${_allIssues.length - 1}', Colors.orange),
            _buildStatItem('High Priority', '2', Colors.red),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String count, Color color) {
    return Column(
      children: [
        Text(
          count,
          style: TextStyle(
              fontSize: 24, fontWeight: FontWeight.bold, color: color),
        ),
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey),
        ),
      ],
    );
  }
}

class _IssueCard extends StatefulWidget {
  final Issue issue;
  final Function(Issue) onRemove;
  final Function(Issue) onAssign;

  const _IssueCard({
    required this.issue,
    required this.onRemove,
    required this.onAssign,
  });

  @override
  State<_IssueCard> createState() => _IssueCardState();
}

class _IssueCardState extends State<_IssueCard> {
  late String _selectedCategory;
  bool _isAcknowledged = false;
  final List<String> _categories = ['Water', 'Roads', 'Garbage', 'Electrical'];

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.issue.category;
  }

  void _acknowledgeIssue() {
    setState(() {
      _isAcknowledged = !_isAcknowledged;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isAcknowledged
            ? 'Report "${widget.issue.title}" acknowledged'
            : 'Report "${widget.issue.title}" unacknowledged'),
        backgroundColor: _isAcknowledged ? Colors.orange : Colors.grey,
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _markResolved() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Mark as Resolved'),
        content: Text(
            'Are you sure you want to mark "${widget.issue.title}" as resolved? This will remove it from active reports.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              widget.onRemove(widget.issue);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                      'Report "${widget.issue.title}" marked as resolved'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            child: Text('Resolve', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _viewFullImage() {
    if (widget.issue.imageUrl != null) {
      showDialog(
        context: context,
        builder: (context) => Dialog(
          backgroundColor: Colors.white,
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Issue Photo',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    IconButton(
                      icon: Icon(Icons.close, color: Colors.grey.shade600),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
              Container(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height * 0.6,
                  maxWidth: MediaQuery.of(context).size.width * 0.9,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(16),
                    bottomRight: Radius.circular(16),
                  ),
                  child: widget.issue.imageUrl!.startsWith('assets/')
                      ? Image.asset(widget.issue.imageUrl!,
                      fit: BoxFit.cover, width: double.infinity)
                      : Image.network(widget.issue.imageUrl!,
                      fit: BoxFit.cover, width: double.infinity,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          height: 200,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.error,
                                  size: 50, color: Colors.grey),
                              Text('Could not load image'),
                            ],
                          ),
                        );
                      }),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.issue.title,
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                    SizedBox(height: 8),
                    Text(widget.issue.description,
                        style:
                        TextStyle(fontSize: 14, color: Colors.grey.shade700)),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: widget.issue.iconBgColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(widget.issue.icon, color: Colors.black54),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.issue.title,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16)),
                      Text(widget.issue.location,
                          style: const TextStyle(
                              color: Colors.grey, fontSize: 12)),
                      Text('Citizen Report',
                          style: const TextStyle(
                              color: Colors.blue,
                              fontSize: 11,
                              fontWeight: FontWeight.w500)),
                    ],
                  ),
                ),
                Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                        color: _isAcknowledged ? Colors.orange : Colors.red,
                        shape: BoxShape.circle)),
              ],
            ),
            const SizedBox(height: 12),

            // Preview image
            if (widget.issue.imageUrl != null)
              GestureDetector(
                onTap: _viewFullImage,
                child: Container(
                  height: 80,
                  width: double.infinity,
                  margin: EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border:
                    Border.all(color: Colors.grey.shade300, width: 1),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Stack(
                      children: [
                        Container(
                          width: double.infinity,
                          height: 80,
                          color: Colors.grey.shade100,
                          child: widget.issue.imageUrl!.startsWith('assets/')
                              ? Image.asset(widget.issue.imageUrl!,
                              width: double.infinity,
                              height: 80,
                              fit: BoxFit.cover)
                              : Image.network(widget.issue.imageUrl!,
                              width: double.infinity,
                              height: 80,
                              fit: BoxFit.cover,
                              loadingBuilder:
                                  (context, child, loadingProgress) {
                                if (loadingProgress == null) return child;
                                return Center(
                                  child: SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                        strokeWidth: 2),
                                  ),
                                );
                              },
                              errorBuilder:
                                  (context, error, stackTrace) {
                                return Column(
                                  mainAxisAlignment:
                                  MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.image_not_supported,
                                        size: 24, color: Colors.grey),
                                    Text('Error loading image',
                                        style: TextStyle(fontSize: 12)),
                                  ],
                                );
                              }),
                        ),
                        Container(
                          color: Colors.black26,
                          child: Center(
                            child: Icon(Icons.fullscreen,
                                color: Colors.white70, size: 28),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

            Text(widget.issue.description,
                style: TextStyle(color: Colors.black87)),
            const SizedBox(height: 8),
            Row(
              children: [
                Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.deepPurple.shade50,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(widget.issue.aiTag,
                      style:
                      TextStyle(color: Colors.deepPurple, fontSize: 12)),
                ),
                const SizedBox(width: 8),
                DropdownButton<String>(
                  value: _selectedCategory,
                  items: _categories
                      .map((cat) => DropdownMenuItem(
                      value: cat,
                      child: Text(cat, style: TextStyle(fontSize: 12))))
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        _selectedCategory = value;
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                              'Issue "${widget.issue.title}" re-categorized to $value'),
                          backgroundColor: Colors.blue,
                          duration: Duration(seconds: 2),
                        ),
                      );
                    }
                  },
                ),
                const Spacer(),
                Text(widget.issue.timeAgo,
                    style: TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                TextButton.icon(
                  icon: Icon(Icons.check_circle,
                      color: _isAcknowledged ? Colors.orange : Colors.grey),
                  label: Text(
                      _isAcknowledged ? 'Acknowledged' : 'Acknowledge'),
                  onPressed: _acknowledgeIssue,
                ),
                const SizedBox(width: 8),
                TextButton.icon(
                  icon: Icon(Icons.assignment, color: Colors.blue),
                  label: Text('Assign'),
                  onPressed: () => widget.onAssign(widget.issue),
                ),
                const Spacer(),
                IconButton(
                  icon: Icon(Icons.check, color: Colors.green),
                  onPressed: _markResolved,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
