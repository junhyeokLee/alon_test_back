import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../providers/sensor_provider.dart';
import '../models/sensor_data.dart';
import '../widgets/stat_tile.dart';
import '../widgets/status_overview_card.dart';
import '../widgets/sensor_list_card.dart';
import '../widgets/filter_widgets.dart';
import '../widgets/filter_header_delegate.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statsAsync = ref.watch(statsProvider);
    final sensorsAsync = ref.watch(sensorDataProvider);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: theme.brightness == Brightness.dark
                ? [const Color(0xFF0F0C29), const Color(0xFF302B63), const Color(0xFF24243E)]
                : [const Color(0xFFF8FAFC), const Color(0xFFE2E8F0)],
          ),
        ),
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            _buildAppBar(context, ref),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: statsAsync.when(
                  data: (stats) => _buildHeroSection(context, stats),
                  loading: () => const SizedBox(height: 180, child: Center(child: CircularProgressIndicator())),
                  error: (e, _) => Center(child: Text('에러 발생: $e')),
                ),
              ),
            ),
            SliverPersistentHeader(
              pinned: true,
              delegate: FilterHeaderDelegate(
                height: 70,
                child: _buildFilterSection(context, ref),
              ),
            ),
            _buildSensorList(sensorsAsync, colorScheme),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context, WidgetRef ref) {
    return SliverAppBar(
      expandedHeight: 120,
      backgroundColor: Colors.transparent,
      elevation: 0,
      pinned: true,
      flexibleSpace: FlexibleSpaceBar(
        titlePadding: const EdgeInsetsDirectional.only(start: 20, bottom: 16),
        centerTitle: false,
        title: Text(
          'A L O N',
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.w700,
            letterSpacing: 4,
            fontSize: 24,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
      ),
      actions: [
        IconButton(
          onPressed: () {
            ref.invalidate(sensorDataProvider);
            ref.invalidate(statsProvider);
          },
          icon: const Icon(Icons.refresh_rounded),
        ),
        const SizedBox(width: 10),
      ],
    );
  }

  Widget _buildHeroSection(BuildContext context, StatsData stats) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: StatTile(
                label: '평균 온도',
                value: '${stats.averageTemperature.toStringAsFixed(1)}°C',
                subValue: '시스템 전체 평균',
                icon: Icons.thermostat_outlined,
                color: Colors.orangeAccent,
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: StatTile(
                label: '평균 습도',
                value: '${stats.averageHumidity.toStringAsFixed(1)}%',
                subValue: '현재 시스템 평균',
                icon: Icons.water_drop_outlined,
                color: Colors.lightBlueAccent,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        StatusOverviewCard(stats: stats),
      ],
    );
  }

  Widget _buildFilterSection(BuildContext context, WidgetRef ref) {
    final filter = ref.watch(filterProvider);
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      height: 70,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface.withOpacity(0.95),
        border: Border(bottom: BorderSide(color: theme.dividerColor.withOpacity(0.05))),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              child: Row(
                children: [
                  FancyChip(
                    label: '전체',
                    selected: filter.mode == null,
                    onTap: () => ref.read(filterProvider.notifier).updateState(filter.copyWith(clearMode: true)),
                  ),
                  FancyChip(
                    label: '일반(Normal)',
                    selected: filter.mode == 'NORMAL',
                    onTap: () => ref.read(filterProvider.notifier).updateState(filter.copyWith(mode: 'NORMAL')),
                  ),
                  FancyChip(
                    label: '응급(Emergency)',
                    selected: filter.mode == 'EMERGENCY',
                    onTap: () => ref.read(filterProvider.notifier).updateState(filter.copyWith(mode: 'EMERGENCY')),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          ActionIcon(
            icon: Icons.search_outlined,
            isActive: filter.serialNumber != null,
            onTap: () => _showSearchDialog(context, ref, filter.serialNumber),
          ),
          ActionIcon(
            icon: Icons.date_range_outlined,
            isActive: filter.startTime != null,
            onTap: () => _showDateRangePicker(context, ref),
          ),
          if (filter.mode != null || filter.serialNumber != null || filter.startTime != null)
            ActionIcon(
              icon: Icons.filter_alt_off_outlined,
              isActive: false,
              color: Colors.redAccent,
              onTap: () => ref.read(filterProvider.notifier).updateState(FilterState()),
            ),
        ],
      ),
    );
  }

  Widget _buildSensorList(AsyncValue<PaginatedSensorResponse> sensorsAsync, ColorScheme colorScheme) {
    return sensorsAsync.when(
      data: (response) {
        if (response.data.isEmpty) {
          return const SliverFillRemaining(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.query_stats_outlined, size: 64, color: Colors.grey),
                  SizedBox(height: 16),
                  Text('활성화된 센서 데이터가 없습니다.', style: TextStyle(color: Colors.grey, fontSize: 16)),
                ],
              ),
            ),
          );
        }
        return SliverPadding(
          padding: const EdgeInsets.only(top: 10, bottom: 40),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => SensorListCard(sensor: response.data[index], index: index),
              childCount: response.data.length,
            ),
          ),
        );
      },
      loading: () => const SliverFillRemaining(child: Center(child: CircularProgressIndicator())),
      error: (e, _) => SliverFillRemaining(child: Center(child: Text('데이터 로딩 오류: $e'))),
    );
  }

  void _showSearchDialog(BuildContext context, WidgetRef ref, String? current) {
    final controller = TextEditingController(text: current);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('센서 검색', style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: '시리얼 번호 입력',
            prefixIcon: const Icon(Icons.vpn_key_outlined),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
          ),
          autofocus: true,
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('취소')),
          FilledButton(
            onPressed: () {
              ref.read(filterProvider.notifier).updateState(
                    ref.read(filterProvider).copyWith(
                          serialNumber: controller.text.trim().isEmpty ? null : controller.text.trim(),
                          clearSerial: controller.text.trim().isEmpty,
                        ),
                  );
              Navigator.pop(context);
            },
            child: const Text('적용'),
          ),
        ],
      ),
    );
  }

  Future<void> _showDateRangePicker(BuildContext context, WidgetRef ref) async {
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2024),
      lastDate: DateTime.now().add(const Duration(days: 1)),
    );

    if (picked != null) {
      ref.read(filterProvider.notifier).updateState(
            ref.read(filterProvider).copyWith(
                  startTime: picked.start,
                  endTime: picked.end.add(const Duration(hours: 23, minutes: 59, seconds: 59)),
                ),
          );
    }
  }
}
