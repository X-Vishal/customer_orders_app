import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/customer_controller.dart';
import '../widgets/customer_card.dart';
import '../widgets/filter_drawer.dart';

class CustomerListScreen extends StatelessWidget {
  final CustomerController controller = Get.put(CustomerController());
  final ScrollController scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Customer Management',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF1976D2),
        foregroundColor: Colors.white,

        elevation: 2,
        actions: [
          // Filter button
          Builder(
            builder: (context) => IconButton(
              icon: const Icon(Icons.filter_list),
              onPressed: () {
                Scaffold.of(context).openEndDrawer();
              },
              tooltip: 'Filter & Sort',
            ),
          ),
          // Stats badge
          Obx(() {
            final stats = controller.stats;
            return Container(
              margin: const EdgeInsets.only(right: 16),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: Row(
                children: [
                  Text(
                    '${stats['filtered']}/${stats['total']}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(Icons.people, size: 16, color: Colors.blue),
                ],
              ),
            );
          }),
        ],
      ),
      endDrawer: FilterDrawer(controller: controller),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Obx(() => TextField(
                decoration: InputDecoration(
                  hintText: "Search by name, mobile or email...",
                  border: InputBorder.none,
                  prefixIcon: const Icon(Icons.search, color: Colors.blue),
                  suffixIcon: controller.searchText.value.isNotEmpty
                      ? IconButton(
                    icon: const Icon(Icons.clear, color: Colors.grey),
                    onPressed: () => controller.search(''),
                  )
                      : const SizedBox(width: 48, height: 48), // FIXED: Return SizedBox instead of null
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                ),
                onChanged: controller.search,
              )),
            ),
          ),

          // Active filters chips
          Obx(() {
            final hasFilters = controller.selectedCity.value != 'All' ||
                controller.showOnlyActive.value ||
                controller.sortBy.value != 'Name (A-Z)' ||
                controller.searchText.value.isNotEmpty;

            if (!hasFilters) return const SizedBox.shrink();

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  if (controller.selectedCity.value != 'All')
                    FilterChip(
                      label: Text('City: ${controller.selectedCity.value}'),
                      onSelected: (_) => controller.filterByCity('All'),
                      selectedColor: Colors.blue.shade100,
                      backgroundColor: Colors.grey.shade200,
                      labelStyle: const TextStyle(color: Colors.black),
                      deleteIcon: const Icon(Icons.close, size: 16),
                    ),
                  if (controller.showOnlyActive.value)
                    FilterChip(
                      label: const Text('Active only'),
                      onSelected: (_) => controller.toggleActiveFilter(false),
                      selectedColor: Colors.blue.shade100,
                      backgroundColor: Colors.grey.shade200,
                      labelStyle: const TextStyle(color: Colors.black),
                      deleteIcon: const Icon(Icons.close, size: 16),
                    ),
                  if (controller.sortBy.value != 'Name (A-Z)')
                    FilterChip(
                      label: Text('Sort: ${controller.sortBy.value}'),
                      onSelected: (_) => controller.sortByOption('Name (A-Z)'),
                      selectedColor: Colors.blue.shade100,
                      backgroundColor: Colors.grey.shade200,
                      labelStyle: const TextStyle(color: Colors.black),
                      deleteIcon: const Icon(Icons.close, size: 16),
                    ),
                  if (controller.searchText.value.isNotEmpty)
                    FilterChip(
                      label: Text('Search: "${controller.searchText.value}"'),
                      selectedColor: Colors.blue.shade100,
                      backgroundColor: Colors.grey.shade200,
                      labelStyle: const TextStyle(color: Colors.black),
                      onSelected: (_) => controller.search(''),
                      deleteIcon: const Icon(Icons.close, size: 16),
                    ),
                  if (hasFilters)
                    FilterChip(
                      label: const Text('Clear all'),
                      onSelected: (_) => controller.clearFilters(),
                      selectedColor: Colors.blue.shade100,
                      backgroundColor: Colors.grey.shade200,
                      labelStyle: const TextStyle(color: Colors.black),

                      avatar: const Icon(Icons.clear_all, size: 16),
                    ),
                ],
              ),
            );
          }),

          const SizedBox(height: 8),

          // Stats summary
          Obx(() {
            final stats = controller.stats;
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildStatItem('Total', stats['total']!, Colors.blue),
                  _buildStatItem('Active', stats['active']!, Colors.green),
                  _buildStatItem('Inactive', stats['inactive']!, Colors.red),
                  _buildStatItem('Showing', stats['filtered']!, Colors.purple),
                ],
              ),
            );
          }),

          const SizedBox(height: 16),

          // Customer list with scrollbar
          Expanded(
            child: Obx(() {
              if (controller.filtered.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.search_off,
                        size: 64,
                        color: Colors.grey.shade400,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'No customers found',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey.shade600,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Try adjusting your search or filters',
                        style: TextStyle(color: Colors.grey.shade500),
                      ),
                    ],
                  ),
                );
              }

              return Scrollbar(
                controller: scrollController,
                thumbVisibility: true,
                child: ListView.builder(
                  controller: scrollController,
                  itemCount: controller.filtered.length,
                  padding: const EdgeInsets.only(bottom: 20),
                  itemBuilder: (context, index) {
                    final customer = controller.filtered[index];
                    return CustomerCard(customer: customer);
                  },
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, int value, Color color) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Text(
            value.toString(),
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }
}