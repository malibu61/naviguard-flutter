import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import '../providers/navtex_provider.dart';
import '../utils/constants.dart';

class NavtexScreen extends StatefulWidget {
  const NavtexScreen({super.key});
  
  @override
  State<NavtexScreen> createState() => _NavtexScreenState();
}

class _NavtexScreenState extends State<NavtexScreen> {
  @override
  void initState() {
    super.initState();
    // Navtex verilerini yükle
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<NavtexProvider>().loadNavtexData();
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Consumer<NavtexProvider>(
      builder: (context, navtexProvider, child) {
        return Column(
          children: [
            // Search Bar
            Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Duyurularda ara...',
                  prefixIcon: const Icon(Icons.search, color: Colors.white70),
                  suffixIcon: navtexProvider.searchQuery.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear, color: Colors.white70),
                          onPressed: () {
                            navtexProvider.setSearchQuery('');
                          },
                        )
                      : null,
                ),
                style: const TextStyle(color: Colors.white),
                onChanged: navtexProvider.setSearchQuery,
              ),
            ),
            
            // Header with counts and buttons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Text(
                    navtexProvider.searchQuery.isEmpty
                        ? 'Toplam ${navtexProvider.announcements.length} duyuru'
                        : '${navtexProvider.filteredAnnouncements.length} / ${navtexProvider.announcements.length} duyuru',
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                  const Spacer(),
                  TextButton.icon(
                    onPressed: navtexProvider.selectAllFiltered,
                    icon: const Icon(Icons.check_circle, size: 16),
                    label: const Text('Tümünü Göster'),
                    style: TextButton.styleFrom(
                      foregroundColor: AppConstants.primaryBlue,
                    ),
                  ),
                  const SizedBox(width: 8),
                  TextButton.icon(
                    onPressed: navtexProvider.selectedIndices.isEmpty
                        ? null
                        : navtexProvider.clearSelection,
                    icon: const Icon(Icons.clear, size: 16),
                    label: const Text('Temizle'),
                    style: TextButton.styleFrom(
                      foregroundColor: AppConstants.redColor,
                    ),
                  ),
                ],
              ),
            ),
            
            const Divider(color: Colors.white24),
            
            // Content
            Expanded(
              child: _buildContent(navtexProvider),
            ),
          ],
        );
      },
    );
  }
  
  Widget _buildContent(NavtexProvider navtexProvider) {
    if (navtexProvider.isLoading) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: AppConstants.primaryBlue),
            SizedBox(height: 16),
            Text('Yükleniyor...', style: TextStyle(color: Colors.white70)),
          ],
        ),
      );
    }
    
    if (navtexProvider.error != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 48, color: AppConstants.redColor),
            const SizedBox(height: 16),
            const Text(
              'Hata',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              navtexProvider.error!,
              style: const TextStyle(color: Colors.white70),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }
    
    final filtered = navtexProvider.filteredAnnouncements;
    if (filtered.isEmpty) {
      return const Center(
        child: Text(
          'Duyuru bulunamadı',
          style: TextStyle(color: Colors.white54),
        ),
      );
    }
    
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: filtered.length,
      itemBuilder: (context, index) {
        final announcement = filtered[index];
        final fullIndex = navtexProvider.announcements.indexOf(announcement);
        final isSelected = navtexProvider.selectedIndices.contains(fullIndex);
        final hasCoords = announcement.ltdlng != null && announcement.ltdlng!.isNotEmpty;
        
        return _NavtexCard(
          announcement: announcement,
          isSelected: isSelected,
          hasCoords: hasCoords,
          onToggleSelection: hasCoords
              ? () => navtexProvider.toggleSelection(fullIndex)
              : null,
        );
      },
    );
  }
}

class _NavtexCard extends StatelessWidget {
  final dynamic announcement;
  final bool isSelected;
  final bool hasCoords;
  final VoidCallback? onToggleSelection;
  
  const _NavtexCard({
    required this.announcement,
    required this.isSelected,
    required this.hasCoords,
    this.onToggleSelection,
  });
  
  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('dd.MM.yyyy');
    
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppConstants.secondaryDark,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isSelected ? AppConstants.primaryBlue : Colors.transparent,
          width: 2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.2),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(6),
                topRight: Radius.circular(6),
              ),
            ),
            child: Row(
              children: [
                if (hasCoords)
                  Checkbox(
                    value: isSelected,
                    onChanged: (_) => onToggleSelection?.call(),
                    activeColor: AppConstants.primaryBlue,
                  )
                else
                  const Padding(
                    padding: EdgeInsets.only(left: 12),
                    child: Text(
                      'Koordinat yok',
                      style: TextStyle(color: Colors.white38, fontSize: 11),
                    ),
                  ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppConstants.primaryBlue.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    announcement.id,
                    style: const TextStyle(
                      color: AppConstants.primaryBlue,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
                const Spacer(),
                if (announcement.date != null)
                  Text(
                    dateFormat.format(DateTime.parse(announcement.date!)),
                    style: const TextStyle(color: Colors.white54, fontSize: 11),
                  ),
              ],
            ),
          ),
          
          // Content
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (announcement.title != null) ...[
                  Text(
                    announcement.title!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
                if (announcement.content != null) ...[
                  Text(
                    announcement.content!,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                      height: 1.4,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                ],
                if (announcement.detailUrl != null)
                  InkWell(
                    onTap: () => _launchUrl(announcement.detailUrl!),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.open_in_new,
                          size: 14,
                          color: AppConstants.primaryBlue,
                        ),
                        SizedBox(width: 4),
                        Text(
                          'Detay',
                          style: TextStyle(
                            color: AppConstants.primaryBlue,
                            fontSize: 12,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }
}
