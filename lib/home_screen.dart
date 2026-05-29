import 'package:flutter/material.dart';
import 'profile_screen.dart';
import 'add_report_screen.dart';
import 'auth_screens.dart';

class HomeScreen extends StatefulWidget {
  final Map<String, String> userData; // nangkep data yang dikirim dari halaman login tadi
  
  const HomeScreen({super.key, required this.userData});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String activeFilter = 'Semua'; // status awal filter laporan yang kepilih

  // data palsu buat nampilin daftar laporan di bawah
  final List<Map<String, dynamic>> seluruhLaporan = [
    {'title': 'Jalan Rusak', 'status': 'Diproses', 'date': '19 Mei 2022', 'hasDana': true},
    {'title': 'Jalan Rusak', 'status': 'Pending', 'date': '19 Mei 2022', 'hasDana': false},
    {'title': 'Jalan Rusak', 'status': 'Selesai', 'date': '19 Mei 2022', 'hasDana': true},
  ];

  void _navigateToAddReport(BuildContext context) {
    // pindah ke halaman nambah laporan
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddReportScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    //filter laporan sesuai status
    List<Map<String, dynamic>> filteredLaporan = seluruhLaporan.where((laporan) {
      if (activeFilter == 'Semua') return true; // kalau milih semua, tampil aja semua
      return laporan['status'] == activeFilter; // cek kecocokan status sama filter
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              accountName: Text(widget.userData['nama'] ?? 'User'), // nampilin nama dari data login
              accountEmail: Text(widget.userData['email'] ?? 'user@email.com'), // nampilin emailnya
              currentAccountPicture: const CircleAvatar( // bulatan profilnya
                backgroundColor: Colors.white,
                child: Icon(Icons.person, size: 40, color: Color(0xFF1A64F2)),
              ),
              decoration: const BoxDecoration(color: Color(0xFF1A64F2)),
            ),
            ListTile( // item menu edit profile
              leading: const Icon(Icons.edit, color: Color(0xFF1A64F2)),
              title: const Text('Edit Profile'),
              onTap: () {
                Navigator.pop(context); // nutup menu sampingnya dulu
                // trus lari ke halaman profil
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ProfileScreen(userData: widget.userData)),
                );
              },
            ),
            //logout
            const Divider(),
            ListTile( // buat log out
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text('Keluar Akun', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
              onTap: () {
                Navigator.pop(context);
                // berpindah ke layar Login dan menghapus seluruh tumpukan halaman sebelumnya
                Navigator.pushAndRemoveUntil( // pake remove until biar halaman baliknya pada kehapus
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                  (Route<dynamic> route) => false,
                );
              },
            ),//logout

          ],
        ),
      ),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A64F2),
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Halo, ${widget.userData['nama']}!', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
            Text('Warga ${widget.userData['domisili']}', style: const TextStyle(fontSize: 12, color: Colors.white70)),
          ],
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          Builder(
            builder: (context) => IconButton(
              icon: const Icon(Icons.menu, size: 28), // icon garis tiga di kanan
              onPressed: () => Scaffold.of(context).openDrawer(), // fungsi buat ngebuka drawer dari kanan
            ),
          ),
        ],
        automaticallyImplyLeading: false,
      ),
      
      //icon kamera sebagai button laporan baru
      floatingActionButton: FloatingActionButton(
        onPressed: () => _navigateToAddReport(context), // manggil fungsi pindah halaman tadi
        backgroundColor: const Color(0xFF10B981),
        shape: const CircleBorder(),
        elevation: 4,
        child: const Icon(Icons.camera_alt, color: Colors.white, size: 28),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat, // posisinya persis di tengah bawah

      body: SingleChildScrollView( // seluruh badan layar bisa discroll
        padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 16.0, bottom: 80.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('Status Geo Tracker', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
              ],
            ),
            const SizedBox(height: 8),
            Container( // nampilin kotak status lokasi sekarang
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blue.shade100),
              ),
              child: Row(
                children: [
                  const Icon(Icons.my_location, color: Color(0xFF1A64F2)),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('Lokasi Anda Saat Ini', style: TextStyle(fontSize: 12, color: Colors.grey)),
                      Text('Jl. Cengkareng 23, Jakarta', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    ],
                  )
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text('Riwayat Laporan Anda', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildCounterCard('3', 'Semua'), // manggil fungsi pembantu bikin kartu
                _buildCounterCard('1', 'Proses'),
                _buildCounterCard('1', 'Selesai'),
              ],
            ),
            const SizedBox(height: 16),
            Row( // tombol filter status laporan
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: ['Semua', 'Pending', 'Diproses', 'Selesai'].map((status) {
                bool isSelected = activeFilter == status; // cek apa tombol ini lagi kepilih sekarang
                return GestureDetector( // biar teksnya bisa diklik
                  onTap: () => setState(() => activeFilter = status), // update status aktif pas diklik biar ngerefresh layarnya
                  child: Text(
                    status,
                    style: TextStyle(
                      color: isSelected ? const Color(0xFF1A64F2) : Colors.grey,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                );
              }).toList(),
            ),
            const Divider(height: 24),
            ListView.builder( // ngerender list laporan satu per satu
              shrinkWrap: true, // wajib dihidupin biar listview mau dimasukin dalem singlechildscrollview
              physics: const NeverScrollableScrollPhysics(), // listviewnya dibikin kaku ga bisa discroll, karena udah discroll dari luar (parent)
              itemCount: filteredLaporan.length, // jumlahnya ngambil dari array yang udah kefilter
              itemBuilder: (context, index) {
                final item = filteredLaporan[index]; // ambil datanya ke berapa
                return _buildReportItem(item); // lempar datanya buat dibikin komponen card
              },
            ),
          ],
        ),
      ),
    );
  }

  //buat bikin kartu kecil yang nampilin jumlah laporan sesuai statusnya di atas
  Widget _buildCounterCard(String count, String title) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.28,
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Text(count, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1A64F2))),
          Text(title, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        ],
      ),
    );
  }

  //buat bikin kartu laporan di bawah sesuai data yang ada, nanti dipanggil di listview builder
  Widget _buildReportItem(Map<String, dynamic> item) {
    Color statusColor = const Color(0xFF1A64F2);
    if (item['status'] == 'Pending') statusColor = Colors.red;
    if (item['status'] == 'Selesai') statusColor = const Color(0xFF10B981);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 4, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(item['title'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              Container( // bungkus kotak kecil buat nampilin label status laporan
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(color: statusColor, borderRadius: BorderRadius.circular(12)),
                child: Text(item['status'], style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
              )
            ],
          ),
          const SizedBox(height: 4),
          const Text(
            'Lubang besar di tengah jalan raya sangat membahayakan pengendara motor.',
            style: TextStyle(fontSize: 11, color: Colors.grey),
          ),
          const SizedBox(height: 8),
          
          if (item['hasDana'] && item['status'] == 'Selesai') ...[
            Container( // kotak rincian dana
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: const Color(0xFFE8F5E9), borderRadius: BorderRadius.circular(6)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.account_balance, size: 14, color: Color(0xFF10B981)),
                      SizedBox(width: 4),
                      Text('Transparansi Dana Hibah', style: TextStyle(color: Color(0xFF10B981), fontWeight: FontWeight.bold, fontSize: 11)),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text('Dana turun:\nPenerima dana:', style: TextStyle(fontSize: 9, color: Colors.grey)),
                      Text('Rp 4.500.000\nCV Iis Goreng', style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold), textAlign: TextAlign.end),
                    ],
                  )
                ],
              ),
            ),
            const SizedBox(height: 8),
          ],
          Row(
            children: const [
              Icon(Icons.location_on, size: 12, color: Colors.grey),
              SizedBox(width: 4),
              Text('Indonesia, Jawa Barat, Bandung', style: TextStyle(fontSize: 10, color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(Icons.calendar_today, size: 12, color: Colors.grey),
              const SizedBox(width: 4),
              Text('Dilaporkan pada: ${item['date']}',
              style: const TextStyle(
                fontSize: 10,
                color: Colors.grey)
                ),
            ],
          ),
        ],
      ),
    );
  }
}