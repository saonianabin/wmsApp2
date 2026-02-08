import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/movement_provider.dart';
import '../models/movement.dart';
import 'movement_detail_screen.dart';

class MovementScreen extends StatefulWidget {
  const MovementScreen({super.key});

  @override
  State<MovementScreen> createState() => _MovementScreenState();
}

class _MovementScreenState extends State<MovementScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('流转管理'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: '全部'),
            Tab(text: '入库'),
            Tab(text: '出库'),
            Tab(text: '调整'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildMovementsList(null),
          _buildMovementsList(MovementType.inbound),
          _buildMovementsList(MovementType.outbound),
          _buildMovementsList(MovementType.adjustment),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showNewMovementDialog(context),
        icon: const Icon(Icons.add),
        label: const Text('新建流转'),
      ),
    );
  }

  Widget _buildMovementsList(MovementType? type) {
    return Consumer<MovementProvider>(
      builder: (context, provider, child) {
        final movements = type == null
            ? provider.movements
            : provider.getMovementsByType(type);

        if (movements.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.local_shipping_outlined,
                  size: 64,
                  color: Theme.of(context).colorScheme.outline,
                ),
                const SizedBox(height: 16),
                Text(
                  '暂无流转记录',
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
            return _buildMovementCard(context, movements[index]);
          },
        );
      },
    );
  }

  Widget _buildMovementCard(BuildContext context, Movement movement) {
    Color typeColor;
    switch (movement.type) {
      case MovementType.inbound:
        typeColor = Colors.green;
        break;
      case MovementType.outbound:
        typeColor = Colors.blue;
        break;
      case MovementType.adjustment:
        typeColor = Colors.orange;
        break;
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => MovementDetailScreen(movement: movement),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: typeColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      movement.type == MovementType.inbound
                          ? Icons.arrow_downward
                          : movement.type == MovementType.outbound
                              ? Icons.arrow_upward
                              : Icons.sync,
                      color: typeColor,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          movement.itemName,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'SKU: ${movement.sku}',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        movement.typeLabel,
                        style: TextStyle(
                          color: typeColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '${movement.quantity}${movement.unit}',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const Divider(),
              const SizedBox(height: 8),
              Row(
                children: [
                  _buildInfoChip(
                    context,
                    Icons.receipt_long,
                    '单号: ${movement.documentNumber ?? "无"}',
                  ),
                  const SizedBox(width: 8),
                  _buildStatusChip(context, movement),
                ],
              ),
              if (movement.sourceLocation != null || movement.targetLocation != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Row(
                    children: [
                      if (movement.sourceLocation != null)
                        _buildLocationChip(context, '从', movement.sourceLocation!),
                      if (movement.sourceLocation != null && movement.targetLocation != null)
                        const Icon(Icons.arrow_forward, size: 16),
                      if (movement.targetLocation != null)
                        _buildLocationChip(context, '到', movement.targetLocation!),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoChip(BuildContext context, IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: Theme.of(context).colorScheme.onSurfaceVariant),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusChip(BuildContext context, Movement movement) {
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

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: statusColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        movement.statusLabel,
        style: TextStyle(
          color: statusColor,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildLocationChip(BuildContext context, String prefix, String location) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        '$prefix $location',
        style: TextStyle(
          fontSize: 12,
          color: Theme.of(context).colorScheme.onPrimaryContainer,
        ),
      ),
    );
  }

  void _showNewMovementDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('新建流转'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.arrow_downward, color: Colors.green),
              title: const Text('入库'),
              onTap: () {
                Navigator.pop(context);
                _showMovementForm(context, MovementType.inbound);
              },
            ),
            ListTile(
              leading: const Icon(Icons.arrow_upward, color: Colors.blue),
              title: const Text('出库'),
              onTap: () {
                Navigator.pop(context);
                _showMovementForm(context, MovementType.outbound);
              },
            ),
            ListTile(
              leading: const Icon(Icons.sync, color: Colors.orange),
              title: const Text('调整'),
              onTap: () {
                Navigator.pop(context);
                _showMovementForm(context, MovementType.adjustment);
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('取消'),
          ),
        ],
      ),
    );
  }

  void _showMovementForm(BuildContext context, MovementType type) {
    showDialog(
      context: context,
      builder: (context) => _MovementFormDialog(type: type),
    );
  }
}

class _MovementFormDialog extends StatefulWidget {
  final MovementType type;

  const _MovementFormDialog({required this.type});

  @override
  State<_MovementFormDialog> createState() => _MovementFormDialogState();
}

class _MovementFormDialogState extends State<_MovementFormDialog> {
  final _formKey = GlobalKey<FormState>();
  final _itemController = TextEditingController();
  final _quantityController = TextEditingController();
  final _locationController = TextEditingController();
  final _documentController = TextEditingController();

  @override
  void dispose() {
    _itemController.dispose();
    _quantityController.dispose();
    _locationController.dispose();
    _documentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final typeLabel = widget.type == MovementType.inbound
        ? '入库'
        : widget.type == MovementType.outbound
            ? '出库'
            : '调整';

    return AlertDialog(
      title: Text('新建$typeLabel'),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _itemController,
                decoration: const InputDecoration(
                  labelText: '商品名称',
                  border: OutlineInputBorder(),
                ),
                validator: (value) => value?.isEmpty ?? true ? '请输入商品名称' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _quantityController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: '数量',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value?.isEmpty ?? true) return '请输入数量';
                  final num = int.tryParse(value!);
                  if (num == null || num <= 0) return '请输入有效数量';
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _locationController,
                decoration: InputDecoration(
                  labelText: widget.type == MovementType.inbound ? '目标库位' : '源库位',
                  border: const OutlineInputBorder(),
                ),
                validator: (value) => value?.isEmpty ?? true ? '请输入库位' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _documentController,
                decoration: const InputDecoration(
                  labelText: '单号',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('取消'),
        ),
        FilledButton(
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              final movement = Movement(
                id: 'MOV${DateTime.now().millisecondsSinceEpoch}',
                type: widget.type,
                status: MovementStatus.pending,
                itemId: 'TEMP',
                itemName: _itemController.text,
                sku: 'SKU${DateTime.now().millisecondsSinceEpoch % 10000}',
                quantity: int.parse(_quantityController.text),
                unit: '个',
                sourceLocation: widget.type == MovementType.outbound ? _locationController.text : null,
                targetLocation: widget.type == MovementType.inbound ? _locationController.text : null,
                createdAt: DateTime.now(),
                documentNumber: _documentController.text.isEmpty ? null : _documentController.text,
              );
              context.read<MovementProvider>().addMovement(movement);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('$typeLabel单创建成功')),
              );
            }
          },
          child: const Text('创建'),
        ),
      ],
    );
  }
}
