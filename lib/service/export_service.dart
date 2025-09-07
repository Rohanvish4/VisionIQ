import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:vision_iq/model/gemini_model.dart';

class ExportService {
  static Future<void> exportAsJson(
      GeminiModel model, BuildContext context) async {
    try {
      // Convert model to JSON
      final jsonString = jsonEncode(model.toJson());

      // Get temporary directory
      final directory = await getTemporaryDirectory();
      final fileName =
          'visioniq_analysis_${DateTime.now().millisecondsSinceEpoch}.json';
      final file = File('${directory.path}/$fileName');

      // Write JSON to file
      await file.writeAsString(jsonString);

      // Share the file
      await Share.shareXFiles(
        [XFile(file.path)],
        text: 'VisionIQ Analysis Results - JSON Export',
        subject: 'VisionIQ Analysis Export',
      );

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('JSON export completed successfully!'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Export failed: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  static Future<void> exportAsCsv(
      GeminiModel model, BuildContext context) async {
    try {
      // Create CSV content
      final csvContent = _generateCsvContent(model);

      // Get temporary directory
      final directory = await getTemporaryDirectory();
      final fileName =
          'visioniq_analysis_${DateTime.now().millisecondsSinceEpoch}.csv';
      final file = File('${directory.path}/$fileName');

      // Write CSV to file
      await file.writeAsString(csvContent);

      // Share the file
      await Share.shareXFiles(
        [XFile(file.path)],
        text: 'VisionIQ Analysis Results - CSV Export',
        subject: 'VisionIQ Analysis Export',
      );

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('CSV export completed successfully!'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Export failed: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  // Clipboard export methods as fallback
  static Future<void> copyJsonToClipboard(
      GeminiModel model, BuildContext context) async {
    try {
      final jsonString =
          const JsonEncoder.withIndent('  ').convert(model.toJson());
      await Clipboard.setData(ClipboardData(text: jsonString));

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('JSON data copied to clipboard!'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Copy failed: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  static Future<void> copyCsvToClipboard(
      GeminiModel model, BuildContext context) async {
    try {
      final csvContent = _generateCsvContent(model);
      await Clipboard.setData(ClipboardData(text: csvContent));

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('CSV data copied to clipboard!'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Copy failed: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  static String _generateCsvContent(GeminiModel model) {
    final buffer = StringBuffer();

    // Header
    buffer.writeln('Analysis Summary');
    buffer.writeln('Environment Type,${_csvEscape(model.environmentType)}');
    buffer.writeln('Total Items Count,${model.totalItemsCount}');
    buffer.writeln('Location Context,${_csvEscape(model.locationContext)}');
    buffer.writeln('Use Case,${_csvEscape(model.useCase)}');
    buffer.writeln(
        'Confidence Summary,${(model.confidenceSummary * 100).toStringAsFixed(1)}%');
    buffer.writeln('');

    // Detected Items
    if (model.detectedItems.isNotEmpty) {
      buffer.writeln('Detected Items');
      buffer.writeln('Item Name,Quantity,Confidence Score');
      for (final item in model.detectedItems) {
        buffer.writeln(
            '${_csvEscape(item.itemName)},${item.quantity},${(item.confidenceScore * 100).toStringAsFixed(1)}%');
      }
      buffer.writeln('');
    }

    // Infrastructure
    if (model.infrastructure.isNotEmpty) {
      buffer.writeln('Infrastructure');
      buffer.writeln('Item Name,Quantity,Confidence Score');
      for (final item in model.infrastructure) {
        buffer.writeln(
            '${_csvEscape(item.itemName)},${item.quantity},${(item.confidenceScore * 100).toStringAsFixed(1)}%');
      }
      buffer.writeln('');
    }

    // Inventory
    if (model.inventory.isNotEmpty) {
      buffer.writeln('Inventory');
      buffer.writeln('Item Name,Quantity,Confidence Score');
      for (final item in model.inventory) {
        buffer.writeln(
            '${_csvEscape(item.itemName)},${item.quantity},${(item.confidenceScore * 100).toStringAsFixed(1)}%');
      }
    }

    return buffer.toString();
  }

  static String _csvEscape(String value) {
    if (value.contains(',') || value.contains('"') || value.contains('\n')) {
      return '"${value.replaceAll('"', '""')}"';
    }
    return value;
  }

  static void showExportOptions(BuildContext context, GeminiModel model) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Export Analysis',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1F2937),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Choose your preferred export format',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 24),

            // File Export Section
            const Text(
              'Export as File',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1F2937),
              ),
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                // JSON Export Option
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                      exportAsJson(model, context);
                    },
                    icon: const Icon(Icons.code, size: 18),
                    label: const Text('JSON File'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                // CSV Export Option
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                      exportAsCsv(model, context);
                    },
                    icon: const Icon(Icons.table_chart, size: 18),
                    label: const Text('CSV File'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6366F1),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Copy to Clipboard Section
            const Text(
              'Copy to Clipboard',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1F2937),
              ),
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                // Copy JSON
                Expanded(
                  child: TextButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                      copyJsonToClipboard(model, context);
                    },
                    icon: const Icon(Icons.copy, size: 18),
                    label: const Text('Copy JSON'),
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                        side: BorderSide(color: Colors.grey.shade300),
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                // Copy CSV
                Expanded(
                  child: TextButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                      copyCsvToClipboard(model, context);
                    },
                    icon: const Icon(Icons.copy, size: 18),
                    label: const Text('Copy CSV'),
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                        side: BorderSide(color: Colors.grey.shade300),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
