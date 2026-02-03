import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/customer_controller.dart';

class FilterDrawer extends StatelessWidget {
  final CustomerController controller;

  const FilterDrawer({Key? key, required this.controller}) : super(key: key);

  static const primary = Color(0xFF1976D2);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: MediaQuery.of(context).size.width * 0.85,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(left: Radius.circular(20)),
      ),
      child: SafeArea(
        child: Column(
          children: [
            // 🔵 HEADER
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
              decoration: const BoxDecoration(
                color: primary,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
              ),
              child: Row(
                children: [
                  const Icon(Icons.filter_list, color: Colors.white, size: 26),
                  const SizedBox(width: 10),
                  const Text(
                    'Filter & Sort',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),

            // BODY
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSectionTitle('Sort By'),
                    Obx(() => Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: controller.sortOptions.map((option) {
                        final isSelected =
                            controller.sortBy.value == option;
                        return _chip(
                          label: option,
                          selected: isSelected,
                          onTap: () =>
                              controller.sortByOption(option),
                        );
                      }).toList(),
                    )),

                    const SizedBox(height: 24),

                    _buildSectionTitle('Filter by City'),
                    Obx(() => Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: controller.cities.map((city) {
                        final isSelected =
                            controller.selectedCity.value == city;
                        return _chip(
                          label: city,
                          selected: isSelected,
                          onTap: () =>
                              controller.filterByCity(city),
                        );
                      }).toList(),
                    )),

                    const SizedBox(height: 24),

                    _buildSectionTitle('Status Filter'),
                    Obx(() => SwitchListTile(
                      value: controller.showOnlyActive.value,
                      onChanged: controller.toggleActiveFilter,
                      activeColor: primary,
                      title: const Text('Show only active customers'),
                      secondary:
                      const Icon(Icons.toggle_on, color: primary),
                    )),

                    const SizedBox(height: 24),

                    _buildSectionTitle('Statistics'),
                    Obx(() {
                      final stats = controller.stats;
                      return Card(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16)),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            children: [
                              _buildStatRow(
                                  'Total Customers', stats['total']!),
                              _buildStatRow(
                                  'Active', stats['active']!, Colors.green),
                              _buildStatRow(
                                  'Inactive', stats['inactive']!, Colors.red),
                              _buildStatRow(
                                  'Showing', stats['filtered']!, primary),
                            ],
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),

            // FOOTER
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: Colors.grey.shade300)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      icon: const Icon(Icons.clear_all, color: primary),
                      label: const Text('Clear All'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: primary,
                        side: const BorderSide(color: primary),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        controller.clearFilters();
                        Get.back();
                        Get.snackbar(
                          'Filters Cleared',
                          'All filters have been reset',
                          snackPosition: SnackPosition.BOTTOM,
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.check),
                      label: const Text('Apply'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primary,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 Chip Style
  Widget _chip({
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
      selectedColor: primary.withOpacity(0.2),
      labelStyle: TextStyle(
        color: selected ? primary : Colors.black87,
        fontWeight: FontWeight.w500,
      ),
      shape: StadiumBorder(
        side: BorderSide(
          color: selected ? primary : Colors.grey.shade300,
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: primary,
        ),
      ),
    );
  }

  Widget _buildStatRow(String label, int value, [Color? color]) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style:
              TextStyle(fontSize: 14, color: Colors.grey.shade700)),
          Text(
            value.toString(),
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: color ?? primary,
            ),
          ),
        ],
      ),
    );
  }
}
