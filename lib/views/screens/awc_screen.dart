import 'package:eccp/model/awc_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/awc_viewmodel.dart';
import 'awc_detail_screen.dart';

class AwcScreen extends StatefulWidget {
  const AwcScreen({super.key});

  @override
  State<AwcScreen> createState() => _AwcScreenState();
}

class _AwcScreenState extends State<AwcScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<String> sectors = ["All", "SECTOR - 1", "SECTOR - 2", "SECTOR - 3"];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: sectors.length, vsync: this);

    // Fetch data from ViewModel
    Future.microtask(() =>
        Provider.of<AwcViewModel>(context, listen: false).fetchAwcData());
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<AwcViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("AWC Details"),
        backgroundColor: const Color(0xFF1F4E79),
        foregroundColor: Colors.white,
        bottom: TabBar(
          controller: _tabController,
          tabs: sectors.map((s) => Tab(text: s)).toList(),
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          indicatorColor: Colors.yellow,
        ),
      ),
      body: Column(
        children: [
          // 🔹 Search Bar
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              onChanged: vm.updateSearch,
              decoration: InputDecoration(
                hintText: "Search by AWC / AWW / AWH / Division / Address",
                prefixIcon: const Icon(Icons.search),
                suffixIcon: vm.searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () => vm.updateSearch(""),
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),

          // 🔹 Tab Views
          Expanded(
            child: vm.isLoading
                ? const Center(child: CircularProgressIndicator())
                : vm.errorMessage.isNotEmpty
                    ? Center(child: Text(vm.errorMessage))
                    : TabBarView(
                        controller: _tabController,
                        children: sectors.map((sector) {
                          return _buildSectorList(
                              vm.filteredBySector(sector));
                        }).toList(),
                      ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectorList(List<AwcModel> awcs) {
    if (awcs.isEmpty) {
      return const Center(child: Text("No Data Found"));
    }

    return ListView.separated(
      padding: const EdgeInsets.all(12),
      itemCount: awcs.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final awc = awcs[index];
        return InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => AwcDetailScreen(awc: awc)),
            );
          },
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                      "DIVISION -${awc.divisionNo} | SECTOR - ${awc.sectorName} | Code: ${awc.awcCode}",
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, color: Colors.blue)),
                  const SizedBox(height: 6),
                  Text.rich(
                    TextSpan(
                      children: [
                        const TextSpan(
                          text: "👩 AWW: ",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                              color: Colors.black87),
                        ),
                        TextSpan(
                          text: awc.awwName,
                          style: const TextStyle(
                              fontSize: 15, color: Colors.black),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text.rich(
                    TextSpan(
                      children: [
                        const TextSpan(
                          text: "👩‍🦰 AWH: ",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                              color: Colors.black87),
                        ),
                        TextSpan(
                          text: awc.awhName,
                          style: const TextStyle(
                              fontSize: 15, color: Colors.black),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text.rich(
                    TextSpan(
                      children: [
                        const TextSpan(
                          text: "📍 Address: ",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                              color: Colors.black87),
                        ),
                        TextSpan(
                          text: awc.awcAddress,
                          style: const TextStyle(
                              fontSize: 15, color: Colors.black),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text.rich(
                    TextSpan(
                      children: [
                        const TextSpan(
                          text: "👶 No of Children: ",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                              color: Colors.black87),
                        ),
                        TextSpan(
                          text: awc.enrolledChildren,
                          style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: Colors.black),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
