import 'package:flutter/material.dart';
import 'package:vision_iq/model/gemini_model.dart';
import 'package:vision_iq/service/export_service.dart';
import 'package:vision_iq/ui/card_widgets.dart';

class AnalysisResultsView extends StatefulWidget {
  final GeminiModel model;

  const AnalysisResultsView({super.key, required this.model});

  @override
  State<AnalysisResultsView> createState() => _AnalysisResultsViewState();
}

class _AnalysisResultsViewState extends State<AnalysisResultsView>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutBack,
    ));

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title and Export Button Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Expanded(
                    child: Text(
                      "Analysis Results",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                  ),
                  // Export Button
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF6366F1).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: IconButton(
                      onPressed: () {
                        ExportService.showExportOptions(context, widget.model);
                      },
                      icon: const Icon(
                        Icons.download_outlined,
                        color: Color(0xFF6366F1),
                      ),
                      tooltip: 'Export Data',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              InfoCard(
                title: "Environment",
                content: widget.model.environmentType.isNotEmpty
                    ? widget.model.environmentType
                    : "Unknown",
                icon: Icons.location_on_outlined,
              ),
              const SizedBox(height: 16),
              InfoCard(
                title: "Total Items",
                content: "${widget.model.totalItemsCount} items detected",
                icon: Icons.inventory_2_outlined,
              ),
              const SizedBox(height: 16),
              if (widget.model.detectedItems.isNotEmpty)
                DetectedItemsCard(items: widget.model.detectedItems),
              const SizedBox(height: 16),
              if (widget.model.infrastructure.isNotEmpty)
                InfrastructureCard(items: widget.model.infrastructure),
              const SizedBox(height: 16),
              if (widget.model.inventory.isNotEmpty)
                InventoryCard(items: widget.model.inventory),
              const SizedBox(height: 16),
              ConfidenceCard(confidence: widget.model.confidenceSummary),
              const SizedBox(height: 16),
              if (widget.model.locationContext.isNotEmpty)
                InfoCard(
                  title: "Location Context",
                  content: widget.model.locationContext,
                  icon: Icons.place_outlined,
                ),
              if (widget.model.locationContext.isNotEmpty)
                const SizedBox(height: 16),
              if (widget.model.useCase.isNotEmpty)
                InfoCard(
                  title: "Use Case",
                  content: widget.model.useCase,
                  icon: Icons.lightbulb_outlined,
                ),

              // Export Options Card
              const SizedBox(height: 24),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: const Color(0xFF6366F1).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.download_outlined,
                              color: Color(0xFF6366F1),
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: 16),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Export Analysis",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF1F2937),
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  "Save your analysis results",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () {
                                ExportService.exportAsJson(
                                    widget.model, context);
                              },
                              icon: const Icon(Icons.code, size: 18),
                              label: const Text('JSON'),
                              style: OutlinedButton.styleFrom(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 12),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () {
                                ExportService.exportAsCsv(
                                    widget.model, context);
                              },
                              icon: const Icon(Icons.table_chart, size: 18),
                              label: const Text('CSV'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF6366F1),
                                foregroundColor: Colors.white,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 12),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }
}
