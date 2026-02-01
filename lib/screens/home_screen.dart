import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../widgets/map/map_view.dart';
import '../widgets/sidebar/sidebar_panel.dart';
import 'navtex_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedTab = 0; // 0: Rota Planlama, 1: Navtex
  bool _isPanelOpen = false; // Panel açık mı?
  
  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 800;
    
    return Scaffold(
      body: Stack(
        children: [
          // Map (her zaman arka planda)
          const MapView(),
          
          // Sidebar - Desktop: yan taraf, Mobile: overlay
          if (!isMobile || _isPanelOpen)
            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              child: Container(
                width: isMobile ? MediaQuery.of(context).size.width * 0.85 : 400,
                decoration: BoxDecoration(
                  color: AppConstants.darkBackground,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.3),
                      blurRadius: 10,
                      offset: const Offset(2, 0),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Logo ve Kapat Butonu
                    Container(
                      padding: const EdgeInsets.all(24),
                      child: Row(
                        children: [
                          const Icon(Icons.navigation, color: AppConstants.primaryBlue, size: 32),
                          const SizedBox(width: 12),
                          const Text(
                            'NaviGuard',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const Spacer(),
                          // Mobilde kapat butonu
                          if (isMobile)
                            IconButton(
                              icon: const Icon(Icons.close, color: Colors.white),
                              onPressed: () {
                                setState(() {
                                  _isPanelOpen = false;
                                });
                              },
                            ),
                        ],
                      ),
                    ),
                    
                    const Divider(color: Colors.white24, thickness: 1),
                    
                    // Tabs
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: Row(
                        children: [
                          Expanded(
                            child: _buildTab(
                              index: 0,
                              icon: Icons.map,
                              label: 'Rota Planlama',
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: _buildTab(
                              index: 1,
                              icon: Icons.radio,
                              label: 'Navtex',
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    // Tab content
                    Expanded(
                      child: _selectedTab == 0
                          ? const SidebarPanel()
                          : const NavtexScreen(),
                    ),
                  ],
                ),
              ),
            ),
          
          // Mobilde overlay kapatma alanı
          if (isMobile && _isPanelOpen)
            Positioned.fill(
              left: MediaQuery.of(context).size.width * 0.85,
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _isPanelOpen = false;
                  });
                },
                child: Container(
                  color: Colors.black.withValues(alpha: 0.5),
                ),
              ),
            ),
          
          // Toggle butonu (mobilde panel kapalıyken veya desktop'ta her zaman)
          if (isMobile && !_isPanelOpen)
            Positioned(
              top: 16,
              right: 16,
              child: FloatingActionButton(
                mini: true,
                backgroundColor: AppConstants.primaryBlue,
                onPressed: () {
                  setState(() {
                    _isPanelOpen = true;
                  });
                },
                child: const Icon(Icons.menu, color: Colors.white),
              ),
            ),
        ],
      ),
    );
  }
  
  Widget _buildTab({
    required int index,
    required IconData icon,
    required String label,
  }) {
    final isSelected = _selectedTab == index;
    
    return InkWell(
      onTap: () {
        setState(() {
          _selectedTab = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? AppConstants.primaryBlue : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 18,
              color: isSelected ? Colors.white : Colors.white70,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.white70,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
