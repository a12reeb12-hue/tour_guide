import 'package:material_ui/material_ui.dart';

void main() => runApp(const TravelDNAApp());

class TravelDNAApp extends StatelessWidget {
  const TravelDNAApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFFEAF3EC),
        body: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ============ LEFT SIDEBAR ============
            Container(
              width: 265,
              color: const Color(0xFF0B4A32),
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Container(padding: const EdgeInsets.all(10), decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle), child: const Icon(Icons.explore, color: Color(0xFF0B4A32), size: 28)),
                    const SizedBox(width: 10),
                    const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('AI Travel DNA', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)), Text('Punjab', style: TextStyle(color: Color(0xFF7ABF99), fontSize: 16))]),
                  ]),
                  const SizedBox(height: 30),
                  _side('🏠  Dashboard', true),
                  _side('👤  AI Matched Travelers', false),
                  _side('🧳  My Tours', false),
                  _side('📋  Tour Requests', false),
                  _side('💰  My Earnings', false),
                  _side('📅  My Schedule', false),
                  _side('⭐  Reviews', false),
                  _side('👤  Profile', false),
                  _side('⚙️  Settings', false),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(color: Colors.white.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                    child: Row(children: [
                      const CircleAvatar(radius: 22, backgroundImage: NetworkImage('https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=200')),
                      const SizedBox(width: 10),
                      const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Sneha Ejaz', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), Text('Heritage Explorer Specialist', style: TextStyle(color: Colors.white70, fontSize: 11))])),
                    ]),
                  ),
                ],
              ),
            ),

            // ============ RIGHT MAIN AREA ============
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Top Bar
                    Row(children: [
                      const Text('Dashboard', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      const Spacer(),
                      Container(width: 320, height: 42, padding: const EdgeInsets.symmetric(horizontal: 12), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)), child: const TextField(decoration: InputDecoration(hintText: 'Search travelers, tours...', border: InputBorder.none, icon: Icon(Icons.search, size: 20)))),
                      const SizedBox(width: 12),
                      Stack(children: [const Icon(Icons.notifications_none, size: 28), Positioned(right: 0, child: Container(padding: const EdgeInsets.all(4), decoration: const BoxDecoration(color: Colors.orange, shape: BoxShape.circle), child: const Text('1', style: TextStyle(fontSize: 9, color: Colors.white))))]),
                      const SizedBox(width: 12),
                      const CircleAvatar(backgroundImage: NetworkImage('https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=200')),
                    ]),
                    const SizedBox(height: 18),
                    const Text('Welcome back, Guide Sneha Ejaz', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF0B3D1E))),
                    const Text('Heritage Explorer Specialist • Punjab-Based AI Travel Planner', style: TextStyle(fontSize: 14)),
                    const SizedBox(height: 16),

                    // 4 Stat Cards
                    Row(children: [
                      Expanded(child: _stat('🧳', 'My Tours', '12', '+2 this month ↑', false)),
                      const SizedBox(width: 12),
                      Expanded(child: _stat('👥', 'AI Matches', '3 New', 'Ready to review', true)),
                      const SizedBox(width: 12),
                      Expanded(child: _stat('💰', 'Total Earnings', 'Rs 85,000', '+12% vs last month', false)),
                      const SizedBox(width: 12),
                      Expanded(child: _stat('⭐', 'Rating', '4.8', '124 reviews', false)),
                    ]),
                    const SizedBox(height: 16),

                    Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      // LEFT COLUMN
                      Expanded(
                        flex: 2,
                        child: Column(children: [
                          // AI Matched Travelers - FIXED
                          _whiteBox(Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Row(children: [const Text('AI Matched Travelers', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)), const SizedBox(width: 10), Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4), decoration: BoxDecoration(color: const Color(0xFF0B6B44), borderRadius: BorderRadius.circular(20)), child: const Text('3 New', style: TextStyle(color: Colors.white)))]),
                            const SizedBox(height: 6),
                            Row(children: [
                              const CircleAvatar(radius: 30, backgroundImage: NetworkImage('https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=200')),
                              const SizedBox(width: 12),
                              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('Travel DNA — Heritage Explorer', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)), const Text('📍 Lahore • 2 Days • Budget Rs 15,000 • from Gujranwala', style: TextStyle(fontSize: 12)), const SizedBox(height: 6), Row(children: [ _tag('Food Explorer'), const SizedBox(width: 6), _tag('Nature Lover') ])])),
                              Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5), decoration: BoxDecoration(color: const Color(0xFFE6F4EB), borderRadius: BorderRadius.circular(8)), child: const Text('97% Match', style: TextStyle(color: Colors.green))),
                            ]),
                            const SizedBox(height: 12),
                            Row(children: [Expanded(child: ElevatedButton(onPressed: () {}, style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0B6B44), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))), child: const Text('Accept'))), const SizedBox(width: 10), Expanded(child: OutlinedButton(onPressed: () {}, style: OutlinedButton.styleFrom(side: const BorderSide(color: Colors.green)), child: const Text('Decline', style: TextStyle(color: Colors.green))))]),
                          ])),
                          const SizedBox(height: 14),
                          // Today's Schedule
                          _whiteBox(Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: const [Text("Today's Schedule", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)), Text('Today • 24 Oct 2024', style: TextStyle(fontSize: 13))]),
                            const SizedBox(height: 12),
                            _schedule('08:30 AM', 'Depart from Gujranwala', 'Pickup from traveler location'),
                            _schedule('10:15 AM', 'Lahore Fort', 'Guided tour • 1.5 hours'),
                            _schedule('01:00 PM', 'Badshahi Mosque', 'Heritage tour • 1 hour • Prayer break'),
                            _schedule('03:30 PM', 'Food Street', 'Food exploration • Local cuisine tasting'),
                          ])),
                        ]),
                      ),
                      const SizedBox(width: 14),
                      // RIGHT COLUMN
                      Expanded(
                        flex: 1,
                        child: Column(children: [
                          _whiteBox(Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: const [Text('Earnings Overview', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)), Text('Last 30 Days ⌄', style: TextStyle(fontSize: 12))]),
                            const SizedBox(height: 10),
                            Container(height: 70, width: double.infinity, decoration: BoxDecoration(color: const Color(0xFFEAF5EE), borderRadius: BorderRadius.circular(10)), child: const Center(child: Text('📈  Week 1   Week 2   Week 3   Week 4', style: TextStyle(fontSize: 12)))),
                            const SizedBox(height: 8),
                            const Text('Total: Rs 85,000 • +12% ▲', style: TextStyle(fontSize: 13)),
                            const SizedBox(height: 16),
                            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: const [Text('Upcoming Tours', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)), Text('View all →', style: TextStyle(color: Colors.green))]),
                            const SizedBox(height: 10),
                            _tour('Historical Lahore Tour', 'Oct 26 • 2 Guests • Rs 18,000', 'Confirmed', Colors.green),
                            _tour('Potohar Nature Trail', 'Oct 29 • 4 Guests • Rs 22,000', 'Pending', Colors.orange),
                            _tour('Cultural Heritage Walk', 'Nov 02 • 2 Guests • Rs 15,000', 'Confirmed', Colors.green),
                          ])),
                          const SizedBox(height: 14),
                          _whiteBox(Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            const Text('Punjab — 5 Zones Filter', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 10),
                            Wrap(spacing: 6, runSpacing: 6, children: [_zone('Central', true), _zone('Northern', false), _zone('Southern', false), _zone('Western', false), _zone('Potohar', false)]),
                          ])),
                        ]),
                      ),
                    ]),
                    const SizedBox(height: 14),

                    // BOTTOM ROW - 4 Cards
                    Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Expanded(child: _whiteBox(Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: const [Text('Active Travelers', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), Text('View all →', style: TextStyle(color: Colors.green))]),
                        const SizedBox(height: 10),
                        _person('Travel DNA', 'Lahore • Tour in Progress', 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=200'),
                        _person('Adnan', 'Murree • Arriving 25 Oct', 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200'),
                        _person('Ali', 'Lahore • Tour in Progress', 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=200'),
                      ]))),
                      const SizedBox(width: 12),
                      Expanded(child: _whiteBox(Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: const [Text('Tourist Reviews', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), Text('View all →', style: TextStyle(color: Colors.green))]),
                        const SizedBox(height: 10),
                        const Text('★★★★★  "Amazing guide, very knowledgeable!"', style: TextStyle(fontSize: 13)),
                        const Text('- Adnan', style: TextStyle(fontSize: 12, color: Colors.grey)),
                        const SizedBox(height: 8),
                        const Text('★★★★★  "Great food tour in Lahore!"', style: TextStyle(fontSize: 13)),
                        const Text('- Ali', style: TextStyle(fontSize: 12, color: Colors.grey)),
                      ]))),
                      const SizedBox(width: 12),
                      Expanded(child: _whiteBox(Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        const Text('AI Recommendations', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 10),
                        _reco('📍 Offer a Food Tour in Lahore', 'High demand • 4 travelers searching'),
                        _reco('💰 Raise your price to Rs 4,500/day', 'Based on your rating'),
                      ]))),
                      const SizedBox(width: 12),
                      Expanded(child: _whiteBox(Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: const [Text('Pending Approvals', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), Text('View all →', style: TextStyle(color: Colors.green))]),
                        const SizedBox(height: 10),
                        _pending('👤 Tour Request from Travel DNA', 'Pending', Colors.orange),
                        _pending('💳 Payment Approval Rs 8,000', 'Pending', Colors.orange),
                      ]))),
                    ]),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _side(String t, bool active) => Container(margin: const EdgeInsets.only(bottom: 5), padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 14), decoration: BoxDecoration(color: active ? const Color(0xFF146B4A) : Colors.transparent, borderRadius: BorderRadius.circular(10)), child: Text(t, style: const TextStyle(color: Colors.white, fontSize: 15)));

  static Widget _whiteBox(Widget child) => Container(width: double.infinity, padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)), child: child);

  static Widget _stat(String icon, String title, String value, String sub, bool dark) => Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: dark ? const Color(0xFF0B6B44) : Colors.white, borderRadius: BorderRadius.circular(14)), child: Column(children: [Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: dark ? Colors.white.withOpacity(0.2) : const Color(0xFF0B6B44), borderRadius: BorderRadius.circular(12)), child: Text(icon, style: const TextStyle(fontSize: 22))), const SizedBox(height: 8), Text(title, style: TextStyle(color: dark ? Colors.white : Colors.black)), Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: dark ? Colors.white : const Color(0xFF0B3D1E))), Text(sub, style: TextStyle(color: dark ? Colors.white70 : Colors.black54, fontSize: 12))]));

  static Widget _tag(String t) => Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: const Color(0xFFDFF0E3), borderRadius: BorderRadius.circular(8)), child: Text(t, style: const TextStyle(fontSize: 11, color: Colors.green)));

  static Widget _schedule(String time, String title, String sub) => Padding(padding: const EdgeInsets.only(bottom: 10), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [const Icon(Icons.circle, size: 12, color: Colors.green), const SizedBox(width: 10), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('$time  $title', style: const TextStyle(fontWeight: FontWeight.bold)), Text(sub, style: const TextStyle(color: Colors.black54, fontSize: 12))]))]));

  static Widget _tour(String name, String detail, String status, Color c) => Container(margin: const EdgeInsets.only(bottom: 8), padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: const Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(10)), child: Row(children: [const Icon(Icons.image, size: 32, color: Colors.grey), const SizedBox(width: 8), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)), Text(detail, style: const TextStyle(fontSize: 11))])), Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: c.withOpacity(0.15), borderRadius: BorderRadius.circular(8)), child: Text(status, style: TextStyle(color: c, fontSize: 11)))]));
  static Widget _zone(String t, bool active) => Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6), decoration: BoxDecoration(color: active ? const Color(0xFF0B6B44) : Colors.white, border: Border.all(color: Colors.grey.shade300), borderRadius: BorderRadius.circular(8)), child: Text(t, style: TextStyle(color: active ? Colors.white : Colors.black, fontSize: 13)));
  static Widget _person(String name, String sub, String img) => Padding(padding: const EdgeInsets.only(bottom: 8), child: Row(children: [CircleAvatar(backgroundImage: NetworkImage(img)), const SizedBox(width: 8), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)), Text(sub, style: const TextStyle(fontSize: 11))]))]));
  static Widget _reco(String title, String sub) => Container(margin: const EdgeInsets.only(bottom: 8), padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: const Color(0xFFEAF5EE), borderRadius: BorderRadius.circular(10)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)), Text(sub, style: const TextStyle(fontSize: 11))] ));
  static Widget _pending(String title, String status, Color c) => Container(margin: const EdgeInsets.only(bottom: 8), padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: const Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(10)), child: Row(children: [Expanded(child: Text(title, style: const TextStyle(fontSize: 13))), Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: c.withOpacity(0.15), borderRadius: BorderRadius.circular(8)), child: Text(status, style: TextStyle(color: c, fontSize: 11)))]));
}