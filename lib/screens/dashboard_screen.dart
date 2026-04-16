import 'package:flutter/material.dart'; 
import 'package:flutter_screenutil/flutter_screenutil.dart'; 
 
class DashboardScreen extends StatelessWidget { 
  const DashboardScreen({super.key}); 
 
  @override 
  Widget build(BuildContext context) { 
    return Scaffold( 
      backgroundColor: const Color(0xFFF8F9FB), 
      body: SafeArea( 
        // Menambahkan ScrollView agar jika layar pendek (di desktop) tidak overflow
        child: SingleChildScrollView( 
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: 20.w), 
          child: Column( 
            crossAxisAlignment: CrossAxisAlignment.start, 
            children: [ 
              SizedBox(height: 20.h), 
              // --- HEADER SECTION --- 
              Row( 
                mainAxisAlignment: MainAxisAlignment.spaceBetween, 
                children: [ 
                  Column( 
                    crossAxisAlignment: CrossAxisAlignment.start, 
                    children: [ 
                      Text( 
                        "Hello, Tranquilitys!", 
                        style: TextStyle( 
                          fontSize: 14.sp, 
                          color: Colors.grey[600], 
                        ), 
                      ), 
                      Text( 
                        "Mau Liburan Ke Mana?", 
                        style: TextStyle( 
                          fontSize: 20.sp, 
                          fontWeight: FontWeight.bold, 
                          color: Colors.black87, 
                        ), 
                      ), 
                    ], 
                  ), 
                  CircleAvatar( 
                    radius: 25.r, 
                    backgroundColor: Colors.blueAccent.withOpacity(0.1), 
                    child: const Icon( 
                      Icons.notifications_none, 
                      color: Colors.blueAccent, 
                    ), 
                  ), 
                ], 
              ), 
              SizedBox(height: 25.h), 

              // --- SEARCH BAR --- 
              Container( 
                padding: EdgeInsets.symmetric(horizontal: 15.w), 
                decoration: BoxDecoration( 
                  color: Colors.white, 
                  borderRadius: BorderRadius.circular(15.r), 
                  boxShadow: [ 
                    BoxShadow( 
                      color: Colors.black.withOpacity(0.05), 
                      blurRadius: 10, 
                      offset: const Offset(0, 5), 
                    ), 
                  ], 
                ), 
                child: TextField( 
                  decoration: InputDecoration( 
                    hintText: "Cari destinasi impianmu...", 
                    hintStyle: TextStyle(color: Colors.grey, fontSize: 14.sp), 
                    border: InputBorder.none, 
                    icon: const Icon(Icons.search, color: Colors.blueAccent), 
                  ), 
                ), 
              ), 
              SizedBox(height: 25.h), 

              // --- KATEGORI --- 
              // Menggunakan Wrap agar jika layar sempit di desktop, item akan turun ke bawah secara otomatis
              Wrap( 
                spacing: 15.w,
                runSpacing: 10.h,
                alignment: WrapAlignment.spaceBetween,
                children: [ 
                  _buildCategoryItem("Pantai", Icons.beach_access), 
                  _buildCategoryItem("Gunung", Icons.terrain), 
                  _buildCategoryItem("Kota", Icons.location_city), 
                  _buildCategoryItem("Hutan", Icons.forest), 
                ], 
              ), 
              SizedBox(height: 30.h), 

              // --- DESTINASI POPULER --- 
              Row( 
                mainAxisAlignment: MainAxisAlignment.spaceBetween, 
                children: [ 
                  Text( 
                    "Destinasi Populer", 
                    style: TextStyle( 
                      fontSize: 18.sp, 
                      fontWeight: FontWeight.bold, 
                    ), 
                  ), 
                  TextButton( 
                    onPressed: () {}, 
                    child: const Text("Lihat Semua"), 
                  ), 
                ], 
              ), 
              SizedBox(height: 10.h), 

              // Horizontal List Wisata
              // Gunakan ConstrainedBox agar tingginya tidak dipaksa kaku (mencegah overflow)
              ConstrainedBox(
                constraints: BoxConstraints(maxHeight: 280.h),
                child: ListView( 
                  scrollDirection: Axis.horizontal, 
                  shrinkWrap: true,
                  physics: const BouncingScrollPhysics(),
                  children: [ 
                    _buildPopularCard( 
                      "Pantai Selat Baru", 
                      "Bantan, Bengkalis, Riau", 
                      "4.9", 
                      "assets/images/pantai_selat_baru.jpg", 
                    ), 
                    _buildPopularCard( 
                      "Pantai Beting Aceh", 
                      "Rupat, Bengkalis, Riau", 
                      "4.8", 
                      "assets/images/pantai_beting_aceh.jpg", 
                    ), 
                  ], 
                ), 
              ), 
              SizedBox(height: 100.h), 
            ], 
          ), 
        ), 
      ), 
    ); 
  } 

  Widget _buildCategoryItem(String title, IconData icon) { 
    return SizedBox(
      width: 65.w, // Berikan lebar pasti agar rapi di desktop & mobile
      child: Column( 
        children: [ 
          Container( 
            padding: EdgeInsets.all(12.w), 
            decoration: BoxDecoration( 
              color: Colors.white, 
              borderRadius: BorderRadius.circular(12.r), 
              boxShadow: [ 
                BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 5), 
              ], 
            ), 
            child: Icon(icon, color: Colors.blueAccent, size: 28.sp), 
          ), 
          SizedBox(height: 8.h), 
          Text( 
            title, 
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 11.sp, fontWeight: FontWeight.w500), 
          ), 
        ], 
      ),
    ); 
  } 

  Widget _buildPopularCard(String title, String location, String rating, String imagePath) { 
    return Container( 
      width: 200.w, 
      margin: EdgeInsets.only(right: 15.w, bottom: 10.h), 
      decoration: BoxDecoration( 
        color: Colors.white, 
        borderRadius: BorderRadius.circular(20.r), 
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))
        ]
      ), 
      child: Column( 
        crossAxisAlignment: CrossAxisAlignment.start, 
        mainAxisSize: MainAxisSize.min, // Agar column tidak memakan ruang berlebih
        children: [ 
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
            child: Container( 
              height: 140.h, 
              width: double.infinity,
              color: Colors.grey[300], 
              child: Image.asset(imagePath, fit: BoxFit.cover, errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.broken_image, color: Colors.grey);
              }),
            ), 
          ), 
          Padding( 
            padding: EdgeInsets.all(12.w), 
            child: Column( 
              crossAxisAlignment: CrossAxisAlignment.start, 
              children: [ 
                Text( 
                  title, 
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15.sp), 
                ), 
                SizedBox(height: 4.h), 
                Row( 
                  children: [ 
                    const Icon(Icons.location_on, size: 14, color: Colors.grey), 
                    SizedBox(width: 4.w), 
                    Expanded(
                      child: Text(
                        location, 
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: Colors.grey, fontSize: 11.sp)
                      )
                    ), 
                  ], 
                ), 
                SizedBox(height: 8.h), 
                Row( 
                  children: [ 
                    const Icon(Icons.star, size: 16, color: Colors.amber), 
                    SizedBox(width: 4.w), 
                    Text(rating, style: const TextStyle(fontWeight: FontWeight.bold)), 
                  ], 
                ), 
              ], 
            ), 
          ), 
        ], 
      ), 
    ); 
  } 
}