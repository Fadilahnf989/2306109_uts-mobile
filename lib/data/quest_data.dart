class Quest {
  final String id;
  final String title;
  final String rank;
  final String reward;
  final String image;
  final String desc;
  bool isTaken;

  Quest({
    required this.id,
    required this.title,
    required this.rank,
    required this.reward,
    required this.image,
    required this.desc,
    this.isTaken = false,
  });
}

final List<Quest> questList = [
  Quest(
    id: '1',
    title: 'Belanja Bulanan',
    rank: 'A',
    reward: 'Makan Enak Malam Ini',
    image: 'https://picsum.photos/id/102/400/200',
    desc:
        'Stok bahan makanan di rumah sudah hampir habis. Pergi ke supermarket dan beli semua kebutuhan bulanan sesuai daftar belanja. Jangan lupa cek promo dan bawa tas belanja sendiri.',
    isTaken: true,
  ),
  Quest(
    id: '2',
    title: 'Bersihkan Kamar',
    rank: 'C',
    reward: 'Tidur Nyenyak',
    image: 'https://picsum.photos/id/164/400/200',
    desc:
        'Kamar sudah berantakan sejak seminggu lalu. Saatnya beberes — rapikan tempat tidur, sapu lantai, lap meja, dan buang sampah. Kamar bersih bikin pikiran lebih tenang.',
    isTaken: false,
  ),
  Quest(
    id: '3',
    title: 'Bayar Semua Tagihan',
    rank: 'SSS',
    reward: 'Ketenangan Jiwa',
    image: 'https://picsum.photos/id/20/400/200',
    desc:
        'Tagihan listrik, air, internet, dan cicilan semuanya jatuh tempo bulan ini. Segera lunasi sebelum kena denda. Cek saldo rekening dulu sebelum mulai membayar satu per satu.',
    isTaken: false,
  ),
  Quest(
    id: '4',
    title: 'Masak Sarapan',
    rank: 'F',
    reward: 'Energi untuk Seharian',
    image: 'https://picsum.photos/id/292/400/200',
    desc:
        'Jangan skip sarapan! Siapkan nasi goreng atau telur dadar sederhana untuk memulai hari. Hanya butuh 15 menit tapi manfaatnya besar buat konsentrasi dan stamina.',
    isTaken: false,
  ),
  Quest(
    id: '5',
    title: 'Cuci Baju',
    rank: 'E',
    reward: 'Baju Wangi Segar',
    image: 'https://picsum.photos/id/425/400/200',
    desc:
        'Keranjang cucian sudah penuh dan baju favoritmu ada di sana. Masukkan ke mesin cuci, pilih deterjen yang tepat, lalu jemur setelah selesai. Jangan lupa pisahkan baju putih dan berwarna.',
    isTaken: false,
  ),
  Quest(
    id: '6',
    title: 'Rapikan Meja Kerja',
    rank: 'F',
    reward: 'Fokus Kerja Meningkat',
    image: 'https://picsum.photos/id/3/400/200',
    desc:
        'Meja kerja penuh dengan kertas, kabel, dan gelas bekas kopi. Rapikan semua dokumen, lap permukaan meja, dan atur kabel agar tidak semrawut. Lingkungan kerja rapi = produktivitas naik.',
    isTaken: false,
  ),
];