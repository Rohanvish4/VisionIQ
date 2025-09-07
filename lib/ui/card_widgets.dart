import 'package:flutter/material.dart';
import 'package:vision_iq/model/gemini_model.dart';

class InfoCard extends StatelessWidget {
  final String title;
  final String content;
  final IconData icon;

  const InfoCard({
    super.key,
    required this.title,
    required this.content,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: const Color(0xFF6366F1).withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: const Color(0xFF6366F1),
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    content,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1F2937),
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
}

class DetectedItemsCard extends StatelessWidget {
  final List<DetectedItem> items;

  const DetectedItemsCard({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(
              title: "Detected Items",
              subtitle: "${items.length} items found",
              icon: Icons.category_outlined,
              iconColor: const Color(0xFF10B981),
            ),
            const SizedBox(height: 20),
            ...items
                .map((item) => ItemDetailTile(
                      itemName: item.itemName,
                      quantity: item.quantity,
                      confidenceScore: item.confidenceScore,
                      icon: Icons.inventory_outlined,
                      iconColor: const Color(0xFF6366F1),
                    ))
                .toList(),
          ],
        ),
      ),
    );
  }
}

class InfrastructureCard extends StatelessWidget {
  final List<InfrastructureItem> items;

  const InfrastructureCard({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(
              title: "Infrastructure",
              subtitle: "${items.length} infrastructure items",
              icon: Icons.business_outlined,
              iconColor: const Color(0xFFF59E0B),
            ),
            const SizedBox(height: 20),
            ...items
                .map((item) => ItemDetailTile(
                      itemName: item.itemName,
                      quantity: item.quantity,
                      confidenceScore: item.confidenceScore,
                      icon: Icons.business_outlined,
                      iconColor: const Color(0xFFF59E0B),
                    ))
                .toList(),
          ],
        ),
      ),
    );
  }
}

class InventoryCard extends StatelessWidget {
  final List<InventoryItem> items;

  const InventoryCard({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(
              title: "Inventory",
              subtitle: "${items.length} inventory items",
              icon: Icons.warehouse_outlined,
              iconColor: const Color(0xFF8B5CF6),
            ),
            const SizedBox(height: 20),
            ...items
                .map((item) => ItemDetailTile(
                      itemName: item.itemName,
                      quantity: item.quantity,
                      confidenceScore: item.confidenceScore,
                      icon: Icons.warehouse_outlined,
                      iconColor: const Color(0xFF8B5CF6),
                    ))
                .toList(),
          ],
        ),
      ),
    );
  }
}

class ConfidenceCard extends StatelessWidget {
  final double confidence;

  const ConfidenceCard({super.key, required this.confidence});

  @override
  Widget build(BuildContext context) {
    Color confidenceColor = confidence >= 0.8
        ? const Color(0xFF10B981)
        : confidence >= 0.6
            ? const Color(0xFFF59E0B)
            : const Color(0xFFEF4444);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: confidenceColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.psychology_outlined,
                color: confidenceColor,
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Confidence Score",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "${(confidence * 100).toStringAsFixed(0)}%",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: confidenceColor,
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
}

class ItemDetailTile extends StatelessWidget {
  final String itemName;
  final int quantity;
  final double confidenceScore;
  final IconData icon;
  final Color iconColor;

  const ItemDetailTile({
    super.key,
    required this.itemName,
    required this.quantity,
    required this.confidenceScore,
    required this.icon,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    Color confidenceColor = confidenceScore >= 0.8
        ? const Color(0xFF10B981)
        : confidenceScore >= 0.6
            ? const Color(0xFFF59E0B)
            : const Color(0xFFEF4444);

    return Container(
      margin: const EdgeInsets.only(bottom: 12.0),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.grey.shade200,
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  itemName,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1F2937),
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      "Qty: $quantity",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: confidenceColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        "${(confidenceScore * 100).toStringAsFixed(0)}%",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: confidenceColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Widget _buildHeader({
  required String title,
  required String subtitle,
  required IconData icon,
  required Color iconColor,
}) {
  return Row(
    children: [
      Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: iconColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          icon,
          color: iconColor,
          size: 24,
        ),
      ),
      const SizedBox(width: 16),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1F2937),
              ),
            ),
          ],
        ),
      ),
    ],
  );
}
