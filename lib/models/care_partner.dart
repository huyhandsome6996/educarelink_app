class CarePartner {
  final int id;
  final String hoTen;
  final String gioiTinh;
  final int namSinh;
  final String kyNang;
  final String kinhNghiem;
  final int giaTheoGio;
  final String khuVuc;

  CarePartner({
    required this.id,
    required this.hoTen,
    required this.gioiTinh,
    required this.namSinh,
    required this.kyNang,
    required this.kinhNghiem,
    required this.giaTheoGio,
    required this.khuVuc,
  });

  factory CarePartner.fromJson(Map<String, dynamic> json) {
    return CarePartner(
      id: json['id'],
      hoTen: json['ho_ten'],
      gioiTinh: json['gioi_tinh'],
      namSinh: json['nam_sinh'],
      kyNang: json['ky_nang'],
      kinhNghiem: json['kinh_nghiem'],
      giaTheoGio: json['gia_theo_gio'],
      khuVuc: json['khu_vuc'],
    );
  }
}
