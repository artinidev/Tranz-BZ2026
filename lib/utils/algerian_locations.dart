// Comprehensive Algerian locations database
// Includes all 58 wilayas with their major cities and towns

class AlgerianLocations {
  static final List<Map<String, dynamic>> locations = [
    // Wilaya 01 - Adrar
    {'name': 'Adrar', 'wilaya': 'Adrar', 'name_ar': 'أدرار', 'lat': 27.8742, 'lng': -0.2841},
    {'name': 'Reggane', 'wilaya': 'Adrar', 'name_ar': 'رقان', 'lat': 26.7167, 'lng': 0.1667},
    {'name': 'Timimoun', 'wilaya': 'Adrar', 'name_ar': 'تيميمون', 'lat': 29.2631, 'lng': 0.2411},
    
    // Wilaya 02 - Chlef
    {'name': 'Chlef', 'wilaya': 'Chlef', 'name_ar': 'الشلف', 'lat': 36.1647, 'lng': 1.3347},
    {'name': 'Ténès', 'wilaya': 'Chlef', 'name_ar': 'تنس', 'lat': 36.5167, 'lng': 1.3167},
    {'name': 'El Karimia', 'wilaya': 'Chlef', 'name_ar': 'الكريمية', 'lat': 36.2667, 'lng': 1.0667},
    
    // Wilaya 03 - Laghouat
    {'name': 'Laghouat', 'wilaya': 'Laghouat', 'name_ar': 'الأغواط', 'lat': 33.8000, 'lng': 2.8667},
    {'name': 'Aflou', 'wilaya': 'Laghouat', 'name_ar': 'أفلو', 'lat': 34.1167, 'lng': 2.1000},
    
    // Wilaya 04 - Oum El Bouaghi
    {'name': 'Oum El Bouaghi', 'wilaya': 'Oum El Bouaghi', 'name_ar': 'أم البواقي', 'lat': 35.8753, 'lng': 7.1136},
    {'name': 'Aïn Beïda', 'wilaya': 'Oum El Bouaghi', 'name_ar': 'عين البيضاء', 'lat': 35.7964, 'lng': 7.3928},
    
    // Wilaya 05 - Batna
    {'name': 'Batna', 'wilaya': 'Batna', 'name_ar': 'باتنة', 'lat': 35.5559, 'lng': 6.1742},
    {'name': 'Arris', 'wilaya': 'Batna', 'name_ar': 'أريس', 'lat': 35.2594, 'lng': 6.3478},
    {'name': 'Barika', 'wilaya': 'Batna', 'name_ar': 'بريكة', 'lat': 35.3833, 'lng': 5.3667},
    {'name': 'Merouana', 'wilaya': 'Batna', 'name_ar': 'مروانة', 'lat': 35.6333, 'lng': 5.9167},
    
    // Wilaya 06 - Béjaïa
    {'name': 'Béjaïa', 'wilaya': 'Béjaïa', 'name_ar': 'بجاية', 'lat': 36.7525, 'lng': 5.0556},
    {'name': 'Akbou', 'wilaya': 'Béjaïa', 'name_ar': 'أقبو', 'lat': 36.4667, 'lng': 4.5333},
    {'name': 'El Kseur', 'wilaya': 'Béjaïa', 'name_ar': 'القصر', 'lat': 36.6833, 'lng': 4.8500},
    {'name': 'Amizour', 'wilaya': 'Béjaïa', 'name_ar': 'أميزور', 'lat': 36.6417, 'lng': 4.9028},
    
    // Wilaya 07 - Biskra
    {'name': 'Biskra', 'wilaya': 'Biskra', 'name_ar': 'بسكرة', 'lat': 34.8503, 'lng': 5.7242},
    {'name': 'Tolga', 'wilaya': 'Biskra', 'name_ar': 'طولقة', 'lat': 34.7167, 'lng': 5.3833},
    {'name': 'Sidi Okba', 'wilaya': 'Biskra', 'name_ar': 'سيدي عقبة', 'lat': 34.7500, 'lng': 5.9000},
    
    // Wilaya 08 - Béchar
    {'name': 'Béchar', 'wilaya': 'Béchar', 'name_ar': 'بشار', 'lat': 31.6167, 'lng': -2.2167},
    {'name': 'Abadla', 'wilaya': 'Béchar', 'name_ar': 'عبادلة', 'lat': 31.0167, 'lng': -2.7333},
    
    // Wilaya 09 - Blida
    {'name': 'Blida', 'wilaya': 'Blida', 'name_ar': 'البليدة', 'lat': 36.4803, 'lng': 2.8277},
    {'name': 'Boufarik', 'wilaya': 'Blida', 'name_ar': 'بوفاريك', 'lat': 36.5744, 'lng': 2.9111},
    {'name': 'Bougara', 'wilaya': 'Blida', 'name_ar': 'بوقرة', 'lat': 36.5417, 'lng': 3.0833},
    {'name': 'Larbaa', 'wilaya': 'Blida', 'name_ar': 'الأربعاء', 'lat': 36.5667, 'lng': 3.1500},
    
    // Wilaya 10 - Bouira
    {'name': 'Bouira', 'wilaya': 'Bouira', 'name_ar': 'البويرة', 'lat': 36.3689, 'lng': 3.9014},
    {'name': 'Lakhdaria', 'wilaya': 'Bouira', 'name_ar': 'الأخضرية', 'lat': 36.5644, 'lng': 3.5931},
    
    // Wilaya 11 - Tamanrasset
    {'name': 'Tamanrasset', 'wilaya': 'Tamanrasset', 'name_ar': 'تمنراست', 'lat': 22.7850, 'lng': 5.5228},
    
    // Wilaya 12 - Tébessa
    {'name': 'Tébessa', 'wilaya': 'Tébessa', 'name_ar': 'تبسة', 'lat': 35.4042, 'lng': 8.1242},
    {'name': 'Cheria', 'wilaya': 'Tébessa', 'name_ar': 'الشريعة', 'lat': 35.2667, 'lng': 7.7500},
    
    // Wilaya 13 - Tlemcen
    {'name': 'Tlemcen', 'wilaya': 'Tlemcen', 'name_ar': 'تلمسان', 'lat': 34.8783, 'lng': -1.3150},
    {'name': 'Maghnia', 'wilaya': 'Tlemcen', 'name_ar': 'مغنية', 'lat': 34.8667, 'lng': -1.7333},
    {'name': 'Ghazaouet', 'wilaya': 'Tlemcen', 'name_ar': 'الغزوات', 'lat': 35.1000, 'lng': -1.8667},
    {'name': 'Remchi', 'wilaya': 'Tlemcen', 'name_ar': 'الرمشي', 'lat': 35.0667, 'lng': -1.4333},
    
    // Wilaya 14 - Tiaret
    {'name': 'Tiaret', 'wilaya': 'Tiaret', 'name_ar': 'تيارت', 'lat': 35.3708, 'lng': 1.3228},
    {'name': 'Sougueur', 'wilaya': 'Tiaret', 'name_ar': 'السوقر', 'lat': 35.1833, 'lng': 1.4833},
    {'name': 'Frenda', 'wilaya': 'Tiaret', 'name_ar': 'فرندة', 'lat': 35.0667, 'lng': 1.0500},
    
    // Wilaya 15 - Tizi Ouzou
    {'name': 'Tizi Ouzou', 'wilaya': 'Tizi Ouzou', 'name_ar': 'تيزي وزو', 'lat': 36.7117, 'lng': 4.0492},
    {'name': 'Azazga', 'wilaya': 'Tizi Ouzou', 'name_ar': 'عزازقة', 'lat': 36.7500, 'lng': 4.3667},
    {'name': 'Draa El Mizan', 'wilaya': 'Tizi Ouzou', 'name_ar': 'ذراع الميزان', 'lat': 36.5333, 'lng': 3.8333},
    {'name': 'Tigzirt', 'wilaya': 'Tizi Ouzou', 'name_ar': 'تيقزيرت', 'lat': 36.8833, 'lng': 4.1167},
    
    // Wilaya 16 - Algiers
    {'name': 'Algiers', 'wilaya': 'Algiers', 'name_ar': 'الجزائر', 'lat': 36.7538, 'lng': 3.0588},
    {'name': 'Bab Ezzouar', 'wilaya': 'Algiers', 'name_ar': 'باب الزوار', 'lat': 36.7167, 'lng': 3.1833},
    {'name': 'Cheraga', 'wilaya': 'Algiers', 'name_ar': 'الشراقة', 'lat': 36.7667, 'lng': 2.9500},
    {'name': 'Dar El Beida', 'wilaya': 'Algiers', 'name_ar': 'الدار البيضاء', 'lat': 36.7167, 'lng': 3.2167},
    {'name': 'Draria', 'wilaya': 'Algiers', 'name_ar': 'دراريا', 'lat': 36.7167, 'lng': 2.9833},
    {'name': 'El Harrach', 'wilaya': 'Algiers', 'name_ar': 'الحراش', 'lat': 36.7167, 'lng': 3.1333},
    {'name': 'Kouba', 'wilaya': 'Algiers', 'name_ar': 'القبة', 'lat': 36.7333, 'lng': 3.0667},
    {'name': 'Rouiba', 'wilaya': 'Algiers', 'name_ar': 'الرويبة', 'lat': 36.7333, 'lng': 3.2833},
    {'name': 'Zeralda', 'wilaya': 'Algiers', 'name_ar': 'زرالدة', 'lat': 36.7167, 'lng': 2.8333},
    
    // Wilaya 17 - Djelfa
    {'name': 'Djelfa', 'wilaya': 'Djelfa', 'name_ar': 'الجلفة', 'lat': 34.6703, 'lng': 3.2500},
    {'name': 'Aïn Oussera', 'wilaya': 'Djelfa', 'name_ar': 'عين وسارة', 'lat': 35.4500, 'lng': 2.9000},
    {'name': 'Messaad', 'wilaya': 'Djelfa', 'name_ar': 'مسعد', 'lat': 34.1667, 'lng': 3.5000},
    
    // Wilaya 18 - Jijel
    {'name': 'Jijel', 'wilaya': 'Jijel', 'name_ar': 'جيجل', 'lat': 36.8200, 'lng': 5.7667},
    {'name': 'El Milia', 'wilaya': 'Jijel', 'name_ar': 'الميلية', 'lat': 36.7500, 'lng': 6.2667},
    {'name': 'Taher', 'wilaya': 'Jijel', 'name_ar': 'الطاهير', 'lat': 36.7833, 'lng': 5.8833},
    
    // Wilaya 19 - Sétif
    {'name': 'Sétif', 'wilaya': 'Sétif', 'name_ar': 'سطيف', 'lat': 36.1905, 'lng': 5.4122},
    {'name': 'El Eulma', 'wilaya': 'Sétif', 'name_ar': 'العلمة', 'lat': 36.1500, 'lng': 5.6833},
    {'name': 'Aïn Arnat', 'wilaya': 'Sétif', 'name_ar': 'عين أرنات', 'lat': 36.1833, 'lng': 5.3167},
    {'name': 'Bougaa', 'wilaya': 'Sétif', 'name_ar': 'بوقاعة', 'lat': 36.3333, 'lng': 5.0833},
    
    // Wilaya 20 - Saïda
    {'name': 'Saïda', 'wilaya': 'Saïda', 'name_ar': 'سعيدة', 'lat': 34.8333, 'lng': 0.1500},
    
    // Wilaya 21 - Skikda
    {'name': 'Skikda', 'wilaya': 'Skikda', 'name_ar': 'سكيكدة', 'lat': 36.8783, 'lng': 6.9092},
    {'name': 'Azzaba', 'wilaya': 'Skikda', 'name_ar': 'عزابة', 'lat': 36.7333, 'lng': 7.1000},
    {'name': 'Collo', 'wilaya': 'Skikda', 'name_ar': 'القل', 'lat': 37.0167, 'lng': 6.5667},
    
    // Wilaya 22 - Sidi Bel Abbès
    {'name': 'Sidi Bel Abbès', 'wilaya': 'Sidi Bel Abbès', 'name_ar': 'سيدي بلعباس', 'lat': 35.1908, 'lng': -0.6389},
    {'name': 'Telagh', 'wilaya': 'Sidi Bel Abbès', 'name_ar': 'تلاغ', 'lat': 34.7667, 'lng': -0.5167},
    
    // Wilaya 23 - Annaba
    {'name': 'Annaba', 'wilaya': 'Annaba', 'name_ar': 'عنابة', 'lat': 36.9000, 'lng': 7.7667},
    {'name': 'El Hadjar', 'wilaya': 'Annaba', 'name_ar': 'الحجار', 'lat': 36.8000, 'lng': 7.7333},
    {'name': 'Berrahal', 'wilaya': 'Annaba', 'name_ar': 'برحال', 'lat': 36.8333, 'lng': 7.4500},
    
    // Wilaya 24 - Guelma
    {'name': 'Guelma', 'wilaya': 'Guelma', 'name_ar': 'قالمة', 'lat': 36.4628, 'lng': 7.4331},
    {'name': 'Héliopolis', 'wilaya': 'Guelma', 'name_ar': 'هيليوبوليس', 'lat': 36.5000, 'lng': 7.4333},
    
    // Wilaya 25 - Constantine
    {'name': 'Constantine', 'wilaya': 'Constantine', 'name_ar': 'قسنطينة', 'lat': 36.3650, 'lng': 6.6147},
    {'name': 'El Khroub', 'wilaya': 'Constantine', 'name_ar': 'الخروب', 'lat': 36.2667, 'lng': 6.6833},
    {'name': 'Aïn Smara', 'wilaya': 'Constantine', 'name_ar': 'عين السمارة', 'lat': 36.3167, 'lng': 6.5167},
    {'name': 'Hamma Bouziane', 'wilaya': 'Constantine', 'name_ar': 'حمة بوزيان', 'lat': 36.4167, 'lng': 6.5833},
    
    // Wilaya 26 - Médéa
    {'name': 'Médéa', 'wilaya': 'Médéa', 'name_ar': 'المدية', 'lat': 36.2639, 'lng': 2.7539},
    {'name': 'Berrouaghia', 'wilaya': 'Médéa', 'name_ar': 'البرواقية', 'lat': 36.1333, 'lng': 2.9167},
    {'name': 'Ksar El Boukhari', 'wilaya': 'Médéa', 'name_ar': 'قصر البخاري', 'lat': 35.8833, 'lng': 2.7500},
    
    // Wilaya 27 - Mostaganem
    {'name': 'Mostaganem', 'wilaya': 'Mostaganem', 'name_ar': 'مستغانم', 'lat': 35.9311, 'lng': 0.0892},
    {'name': 'Aïn Tedles', 'wilaya': 'Mostaganem', 'name_ar': 'عين تادلس', 'lat': 35.9833, 'lng': 0.2667},
    
    // Wilaya 28 - M'Sila
    {'name': 'M\'Sila', 'wilaya': 'M\'Sila', 'name_ar': 'المسيلة', 'lat': 35.7056, 'lng': 4.5425},
    {'name': 'Bou Saâda', 'wilaya': 'M\'Sila', 'name_ar': 'بوسعادة', 'lat': 35.2167, 'lng': 4.1833},
    
    // Wilaya 29 - Mascara
    {'name': 'Mascara', 'wilaya': 'Mascara', 'name_ar': 'معسكر', 'lat': 35.3967, 'lng': 0.1406},
    {'name': 'Sig', 'wilaya': 'Mascara', 'name_ar': 'سيق', 'lat': 35.5333, 'lng': -0.1833},
    
    // Wilaya 30 - Ouargla
    {'name': 'Ouargla', 'wilaya': 'Ouargla', 'name_ar': 'ورقلة', 'lat': 31.9492, 'lng': 5.3250},
    {'name': 'Touggourt', 'wilaya': 'Ouargla', 'name_ar': 'تقرت', 'lat': 33.1000, 'lng': 6.0667},
    {'name': 'Hassi Messaoud', 'wilaya': 'Ouargla', 'name_ar': 'حاسي مسعود', 'lat': 31.6800, 'lng': 6.0600},
    
    // Wilaya 31 - Oran
    {'name': 'Oran', 'wilaya': 'Oran', 'name_ar': 'وهران', 'lat': 35.6969, 'lng': -0.6331},
    {'name': 'Bir El Djir', 'wilaya': 'Oran', 'name_ar': 'بئر الجير', 'lat': 35.7167, 'lng': -0.5833},
    {'name': 'Es Sénia', 'wilaya': 'Oran', 'name_ar': 'السانية', 'lat': 35.6500, 'lng': -0.6167},
    {'name': 'Arzew', 'wilaya': 'Oran', 'name_ar': 'أرزيو', 'lat': 35.8500, 'lng': -0.3167},
    {'name': 'Aïn El Turk', 'wilaya': 'Oran', 'name_ar': 'عين الترك', 'lat': 35.7333, 'lng': -0.7667},
    
    // Wilaya 32 - El Bayadh
    {'name': 'El Bayadh', 'wilaya': 'El Bayadh', 'name_ar': 'البيض', 'lat': 33.6833, 'lng': 1.0167},
    
    // Wilaya 33 - Illizi
    {'name': 'Illizi', 'wilaya': 'Illizi', 'name_ar': 'إليزي', 'lat': 26.5000, 'lng': 8.4833},
    {'name': 'Djanet', 'wilaya': 'Illizi', 'name_ar': 'جانت', 'lat': 24.5542, 'lng': 9.4844},
    
    // Wilaya 34 - Bordj Bou Arréridj
    {'name': 'Bordj Bou Arréridj', 'wilaya': 'Bordj Bou Arréridj', 'name_ar': 'برج بوعريريج', 'lat': 36.0686, 'lng': 4.7678},
    {'name': 'Ras El Oued', 'wilaya': 'Bordj Bou Arréridj', 'name_ar': 'رأس الوادي', 'lat': 35.9500, 'lng': 5.0333},
    
    // Wilaya 35 - Boumerdès
    {'name': 'Boumerdès', 'wilaya': 'Boumerdès', 'name_ar': 'بومرداس', 'lat': 36.7667, 'lng': 3.4833},
    {'name': 'Dellys', 'wilaya': 'Boumerdès', 'name_ar': 'دلس', 'lat': 36.9167, 'lng': 3.9167},
    {'name': 'Thénia', 'wilaya': 'Boumerdès', 'name_ar': 'الثنية', 'lat': 36.7333, 'lng': 3.5500},
    
    // Wilaya 36 - El Tarf
    {'name': 'El Tarf', 'wilaya': 'El Tarf', 'name_ar': 'الطارف', 'lat': 36.7672, 'lng': 8.3139},
    {'name': 'El Kala', 'wilaya': 'El Tarf', 'name_ar': 'القالة', 'lat': 36.8833, 'lng': 8.4333},
    
    // Wilaya 37 - Tindouf
    {'name': 'Tindouf', 'wilaya': 'Tindouf', 'name_ar': 'تندوف', 'lat': 27.6708, 'lng': -8.1475},
    
    // Wilaya 38 - Tissemsilt
    {'name': 'Tissemsilt', 'wilaya': 'Tissemsilt', 'name_ar': 'تيسمسيلت', 'lat': 35.6050, 'lng': 1.8106},
    
    // Wilaya 39 - El Oued
    {'name': 'El Oued', 'wilaya': 'El Oued', 'name_ar': 'الوادي', 'lat': 33.3667, 'lng': 6.8667},
    {'name': 'Robbah', 'wilaya': 'El Oued', 'name_ar': 'الرباح', 'lat': 33.2833, 'lng': 6.9167},
    
    // Wilaya 40 - Khenchela
    {'name': 'Khenchela', 'wilaya': 'Khenchela', 'name_ar': 'خنشلة', 'lat': 35.4361, 'lng': 7.1433},
    
    // Wilaya 41 - Souk Ahras
    {'name': 'Souk Ahras', 'wilaya': 'Souk Ahras', 'name_ar': 'سوق أهراس', 'lat': 36.2864, 'lng': 7.9511},
    
    // Wilaya 42 - Tipaza
    {'name': 'Tipaza', 'wilaya': 'Tipaza', 'name_ar': 'تيبازة', 'lat': 36.5892, 'lng': 2.4453},
    {'name': 'Koléa', 'wilaya': 'Tipaza', 'name_ar': 'القليعة', 'lat': 36.6333, 'lng': 2.7667},
    {'name': 'Cherchell', 'wilaya': 'Tipaza', 'name_ar': 'شرشال', 'lat': 36.6167, 'lng': 2.1833},
    
    // Wilaya 43 - Mila
    {'name': 'Mila', 'wilaya': 'Mila', 'name_ar': 'ميلة', 'lat': 36.4503, 'lng': 6.2642},
    {'name': 'Chelghoum Laïd', 'wilaya': 'Mila', 'name_ar': 'شلغوم العيد', 'lat': 36.1667, 'lng': 6.1667},
    
    // Wilaya 44 - Aïn Defla
    {'name': 'Aïn Defla', 'wilaya': 'Aïn Defla', 'name_ar': 'عين الدفلى', 'lat': 36.2639, 'lng': 1.9681},
    {'name': 'Khemis Miliana', 'wilaya': 'Aïn Defla', 'name_ar': 'خميس مليانة', 'lat': 36.2611, 'lng': 2.2236},
    
    // Wilaya 45 - Naâma
    {'name': 'Naâma', 'wilaya': 'Naâma', 'name_ar': 'النعامة', 'lat': 33.2667, 'lng': -0.3167},
    {'name': 'Mécheria', 'wilaya': 'Naâma', 'name_ar': 'المشرية', 'lat': 33.5500, 'lng': -0.2833},
    
    // Wilaya 46 - Aïn Témouchent
    {'name': 'Aïn Témouchent', 'wilaya': 'Aïn Témouchent', 'name_ar': 'عين تموشنت', 'lat': 35.2989, 'lng': -1.1394},
    {'name': 'Hammam Bou Hadjar', 'wilaya': 'Aïn Témouchent', 'name_ar': 'حمام بوحجر', 'lat': 35.3667, 'lng': -1.0333},
    
    // Wilaya 47 - Ghardaïa
    {'name': 'Ghardaïa', 'wilaya': 'Ghardaïa', 'name_ar': 'غرداية', 'lat': 32.4911, 'lng': 3.6739},
    {'name': 'Berriane', 'wilaya': 'Ghardaïa', 'name_ar': 'بريان', 'lat': 32.8167, 'lng': 3.7667},
    {'name': 'Metlili', 'wilaya': 'Ghardaïa', 'name_ar': 'متليلي', 'lat': 32.2667, 'lng': 3.6333},
    
    // Wilaya 48 - Relizane
    {'name': 'Relizane', 'wilaya': 'Relizane', 'name_ar': 'غليزان', 'lat': 35.7378, 'lng': 0.5561},
    {'name': 'Oued Rhiou', 'wilaya': 'Relizane', 'name_ar': 'وادي رهيو', 'lat': 35.9667, 'lng': 0.9167},
    
    // Wilaya 49 - Timimoun
    {'name': 'Timimoun', 'wilaya': 'Timimoun', 'name_ar': 'تيميمون', 'lat': 29.2631, 'lng': 0.2411},
    
    // Wilaya 50 - Bordj Badji Mokhtar
    {'name': 'Bordj Badji Mokhtar', 'wilaya': 'Bordj Badji Mokhtar', 'name_ar': 'برج باجي مختار', 'lat': 21.3333, 'lng': 0.9500},
    
    // Wilaya 51 - Ouled Djellal
    {'name': 'Ouled Djellal', 'wilaya': 'Ouled Djellal', 'name_ar': 'أولاد جلال', 'lat': 34.4167, 'lng': 5.0167},
    
    // Wilaya 52 - Béni Abbès
    {'name': 'Béni Abbès', 'wilaya': 'Béni Abbès', 'name_ar': 'بني عباس', 'lat': 30.1333, 'lng': -2.1667},
    
    // Wilaya 53 - In Salah
    {'name': 'In Salah', 'wilaya': 'In Salah', 'name_ar': 'عين صالح', 'lat': 27.1942, 'lng': 2.4603},
    
    // Wilaya 54 - In Guezzam
    {'name': 'In Guezzam', 'wilaya': 'In Guezzam', 'name_ar': 'عين قزام', 'lat': 19.5667, 'lng': 5.7667},
    
    // Wilaya 55 - Touggourt
    {'name': 'Touggourt', 'wilaya': 'Touggourt', 'name_ar': 'تقرت', 'lat': 33.1000, 'lng': 6.0667},
    
    // Wilaya 56 - Djanet
    {'name': 'Djanet', 'wilaya': 'Djanet', 'name_ar': 'جانت', 'lat': 24.5542, 'lng': 9.4844},
    
    // Wilaya 57 - El M'Ghair
    {'name': 'El M\'Ghair', 'wilaya': 'El M\'Ghair', 'name_ar': 'المغير', 'lat': 33.9500, 'lng': 5.9167},
    
    // Wilaya 58 - El Meniaa
    {'name': 'El Meniaa', 'wilaya': 'El Meniaa', 'name_ar': 'المنيعة', 'lat': 30.5833, 'lng': 2.8833},
  ];
}
