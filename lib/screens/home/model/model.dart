class Vendor {
  final int id;
  final String vendorid;
  final String area;
  final String phone;
  final String vendorname;
  final String image;
  final String status;
  final num ratingTotal;
  final num reviewCount;
  final num deliveryTime;
  Vendor(
      {this.id,
      this.vendorid,
      this.vendorname,
      this.area,
      this.image,
      this.phone,
      this.status,
      this.deliveryTime,
      this.ratingTotal,
      this.reviewCount});
}
