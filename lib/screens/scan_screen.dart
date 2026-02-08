import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/movement_provider.dart';
import '../models/movement.dart';

class ScanScreen extends StatefulWidget {
  const ScanScreen({super.key});

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _documentController = TextEditingController();
  List<String> _recentDocuments = [
    'DOC20240001',
    'DOC20240002',
    'DOC20240003',
    'DOC20240004',
    'DOC20240005',
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _documentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('扫码入库/出库'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: '扫码模拟'),
            Tab(text: '历史记录'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildScanTab(),
          _buildHistoryTab(),
        ],
      ),
    );
  }

  Widget _buildScanTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Icon(
                    Icons.qr_code_scanner,
                    size: 100,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    '扫码模拟',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '选择或输入单号进行扫码操作',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          _buildDocumentInput(),
          const SizedBox(height: 20),
          _buildRecentDocuments(),
          const SizedBox(height: 20),
          _buildQuickActions(context),
        ],
      ),
    );
  }

  Widget _buildDocumentInput() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '单号输入',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _documentController,
              decoration: InputDecoration(
                hintText: '输入或扫描单号',
                border: const OutlineInputBorder(),
                prefixIcon: const Icon(Icons.document_scanner),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.qr_code_scanner),
                  onPressed: () => _simulateScan(),
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () => _processDocument(),
                icon: const Icon(Icons.check_circle),
                label: const Text('确认处理'),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentDocuments() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  '最近单号',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.refresh, size: 16),
                  label: const Text('刷新'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ..._recentDocuments.map((doc) {
              return ListTile(
                leading: const CircleAvatar(
                  child: Icon(Icons.document_scanner),
                ),
                title: Text(doc),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  _documentController.text = doc;
                },
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '快捷操作',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            _buildQuickActionButton(
              context,
              '生成新入库单',
              Icons.arrow_downward,
              Colors.green,
              () => _generateDocument('入库'),
            ),
            const SizedBox(height: 12),
            _buildQuickActionButton(
              context,
              '生成新出库单',
              Icons.arrow_upward,
              Colors.blue,
              () => _generateDocument('出库'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActionButton(
    BuildContext context,
    String label,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Icon(icon, color: color),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const Icon(Icons.chevron_right),
          ],
        ),
      ),
    );
  }

  Widget _buildHistoryTab() {
    return Consumer<MovementProvider>(
      builder: (context, provider, child) {
        final movements = provider.movements.take(20).toList();

        if (movements.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.history,
                  size: 64,
                  color: Theme.of(context).colorScheme.outline,
                ),
                const SizedBox(height: 16),
                Text(
                  '暂无历史记录',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: movements.length,
          itemBuilder: (context, index) {
            return _buildHistoryItem(context, movements[index]);
          },
        );
      },
    );
  }

  Widget _buildHistoryItem(BuildContext context, Movement movement) {
    Color statusColor;
    switch (movement.status) {
      case MovementStatus.pending:
        statusColor = Colors.amber;
        break;
      case MovementStatus.processing:
        statusColor = Colors.blue;
        break;
      case MovementStatus.completed:
        statusColor = Colors.green;
        break;
      case MovementStatus.cancelled:
        statusColor = Colors.red;
        break;
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: statusColor.withOpacity(0.1),
          child: Icon(
            movement.type == MovementType.inbound
                ? Icons.arrow_downward
                : movement.type == MovementType.outbound
                    ? Icons.arrow_upward
                    : Icons.sync,
            color: statusColor,
          ),
        ),
        title: Text(movement.itemName),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('单号: ${movement.documentNumber ?? "无"}'),
            Text(
              '${movement.createdAt.year}-${movement.createdAt.month.toString().padLeft(2, '0')}-${movement.createdAt.day.toString().padLeft(2, '0')} ${movement.createdAt.hour.toString().padLeft(2, '0')}:${movement.createdAt.minute.toString().padLeft(2, '0')}',
            ),
          ],
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '${movement.quantity}${movement.unit}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                movement.statusLabel,
                style: TextStyle(
                  color: statusColor,
                  fontSize: 11,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _simulateScan() {
    final docNumber = 'DOC${DateTime.now().year}${(DateTime.now().millisecondsSinceEpoch % 10000).toString().padLeft(4, '0')}';
    _documentController.text = docNumber;
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.qr_code, color: Colors.white),
            const SizedBox(width: 12),
            Text('扫描成功: $docNumber'),
          ],
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _processDocument() {
    final docNumber = _documentController.text.trim();
    if (docNumber.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('请输入单号')),
      );
      return;
    }

    _recentDocuments.insert(0, docNumber);
    if (_recentDocuments.length > 5) {
      _recentDocuments.removeLast();
    }

    setState(() {});

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('处理单号'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.check_circle, color: Colors.green, size: 64),
            const SizedBox(height: 16),
            Text('单号: $docNumber'),
            const SizedBox(height: 8),
            const Text('已添加到处理队列'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('关闭'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              _documentController.clear();
            },
            child: const Text('确认'),
          ),
        ],
      ),
    );
  }

  void _generateDocument(String type) {
    final docNumber = 'DOC${DateTime.now().year}${(DateTime.now().millisecondsSinceEpoch % 10000).toString().padLeft(4, '0')}';
    _documentController.text = docNumber;
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              type == '入库' ? Icons.arrow_downward : Icons.arrow_upward,
              color: Colors.white,
            ),
            const SizedBox(width: 12),
            Text('已生成${type}单号: $docNumber'),
          ],
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
