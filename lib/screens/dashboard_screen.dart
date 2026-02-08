import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/inventory_provider.dart';
import '../providers/movement_provider.dart';
import '../models/movement.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('首页'),
      ),
      body: Consumer2<InventoryProvider, MovementProvider>(
        builder: (context, inventory, movements, child) {
          final totalQuantity = inventory.getTotalQuantity();
          final lowStockCount = inventory.getLowStockItems().length;
          final movementStats = movements.getMovementStats();
          final categoryStats = inventory.getCategoryStats();

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSummaryCard(context, totalQuantity, lowStockCount, movementStats),
                const SizedBox(height: 20),
                _buildMovementStatusCard(context, movementStats),
                const SizedBox(height: 20),
                _buildCategoryDistributionCard(context, categoryStats),
                const SizedBox(height: 20),
                _buildLowStockAlert(context, inventory),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSummaryCard(
    BuildContext context,
    int totalQuantity,
    int lowStockCount,
    Map<String, int> movementStats,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '总览',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildStatItem(
                    context,
                    Icons.inventory_2,
                    '总库存',
                    '$totalQuantity',
                    Colors.blue,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildStatItem(
                    context,
                    Icons.warning_amber,
                    '低库存',
                    '$lowStockCount',
                    Colors.orange,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildStatItem(
                    context,
                    Icons.pending,
                    '待处理',
                    '${movementStats['pending'] ?? 0}',
                    Colors.amber,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildStatItem(
                    context,
                    Icons.check_circle,
                    '已完成',
                    '${movementStats['completed'] ?? 0}',
                    Colors.green,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(
    BuildContext context,
    IconData icon,
    String label,
    String value,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 32),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }

  Widget _buildMovementStatusCard(BuildContext context, Map<String, int> stats) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '流转状态',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildMovementStatusItem(
              context,
              '待处理',
              stats['pending'] ?? 0,
              Colors.amber,
            ),
            const SizedBox(height: 12),
            _buildMovementStatusItem(
              context,
              '处理中',
              stats['processing'] ?? 0,
              Colors.blue,
            ),
            const SizedBox(height: 12),
            _buildMovementStatusItem(
              context,
              '已完成',
              stats['completed'] ?? 0,
              Colors.green,
            ),
            const SizedBox(height: 12),
            _buildMovementStatusItem(
              context,
              '已取消',
              stats['cancelled'] ?? 0,
              Colors.red,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMovementStatusItem(
    BuildContext context,
    String label,
    int count,
    Color color,
  ) {
    final total = [label == '待处理' ? count : 0, label == '处理中' ? count : 0, 
                   label == '已完成' ? count : 0, label == '已取消' ? count : 0].reduce((a, b) => a + b);
    final percentage = total > 0 ? count / total : 0.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label),
            Text(
              '$count',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const SizedBox(height: 4),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: percentage,
            backgroundColor: color.withOpacity(0.2),
            valueColor: AlwaysStoppedAnimation<Color>(color),
            minHeight: 8,
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryDistributionCard(
    BuildContext context,
    Map<String, int> categoryStats,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '分类分布',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ...categoryStats.entries.map((entry) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(entry.key),
                        Text(
                          '${entry.value}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: (entry.value / categoryStats.values.reduce((a, b) => a + b)).clamp(0.0, 1.0),
                        backgroundColor: Theme.of(context).colorScheme.primary.withOpacity(0.2),
                        minHeight: 8,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildLowStockAlert(
    BuildContext context,
    InventoryProvider inventory,
  ) {
    final lowStockItems = inventory.getLowStockItems();
    
    if (lowStockItems.isEmpty) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              const Icon(Icons.check_circle, color: Colors.green),
              const SizedBox(width: 12),
              Text(
                '库存充足',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
        ),
      );
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.warning_amber, color: Colors.orange),
                const SizedBox(width: 8),
                Text(
                  '低库存预警 (${lowStockItems.length})',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...lowStockItems.take(5).map((item) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  dense: true,
                  leading: const Icon(Icons.inventory_2_outlined),
                  title: Text(item.name),
                  subtitle: Text('${item.sku} | ${item.location}'),
                  trailing: Text(
                    '${item.quantity}${item.unit}',
                    style: TextStyle(
                      color: Colors.red.shade600,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );
            }).toList(),
            if (lowStockItems.length > 5)
              Center(
                child: TextButton(
                  onPressed: () {},
                  child: Text('查看全部 ${lowStockItems.length} 项'),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
