import 'package:flutter/material.dart';
import '../models/station.dart';
import '../models/train_line.dart';

// GPS coordinates are approximate. Verify against official sources before production use.

const List<TrainLine> kTrainLines = [
  TrainLine(
    id: 'bts_sukhumvit',
    nameEn: 'BTS Sukhumvit Line',
    nameTh: 'รถไฟฟ้า BTS สายสุขุมวิท',
    color: Color(0xFF76B743),
    operator: 'BTS',
    abbreviation: 'BTS-S',
  ),
  TrainLine(
    id: 'bts_silom',
    nameEn: 'BTS Silom Line',
    nameTh: 'รถไฟฟ้า BTS สายสีลม',
    color: Color(0xFF007A4D),
    operator: 'BTS',
    abbreviation: 'BTS-L',
  ),
  TrainLine(
    id: 'bts_gold',
    nameEn: 'BTS Gold Line',
    nameTh: 'รถไฟฟ้า BTS สายสีทอง',
    color: Color(0xFFBF8F00),
    operator: 'BTS',
    abbreviation: 'Gold',
  ),
  TrainLine(
    id: 'mrt_blue',
    nameEn: 'MRT Blue Line',
    nameTh: 'รถไฟฟ้า MRT สายสีน้ำเงิน',
    color: Color(0xFF1A3A8A),
    operator: 'MRTA',
    abbreviation: 'MRT-B',
  ),
  TrainLine(
    id: 'mrt_purple',
    nameEn: 'MRT Purple Line',
    nameTh: 'รถไฟฟ้า MRT สายสีม่วง',
    color: Color(0xFF7B2C8C),
    operator: 'MRTA',
    abbreviation: 'MRT-P',
  ),
  TrainLine(
    id: 'mrt_yellow',
    nameEn: 'MRT Yellow Line',
    nameTh: 'รถไฟฟ้า MRT สายสีเหลือง',
    color: Color(0xFFF5C518),
    textColor: Color(0xFF1A1A1A),
    operator: 'MRTA',
    abbreviation: 'MRT-Y',
  ),
  TrainLine(
    id: 'mrt_pink',
    nameEn: 'MRT Pink Line',
    nameTh: 'รถไฟฟ้า MRT สายสีชมพู',
    color: Color(0xFFE91E8C),
    operator: 'MRTA',
    abbreviation: 'MRT-K',
  ),
  TrainLine(
    id: 'arl',
    nameEn: 'Airport Rail Link',
    nameTh: 'รถไฟฟ้า Airport Rail Link',
    color: Color(0xFF9D1A1E),
    operator: 'SRTET',
    abbreviation: 'ARL',
  ),
];

const List<Station> kStations = [
  // ──────────────────────────────────────────
  // BTS SUKHUMVIT LINE
  // ──────────────────────────────────────────
  Station(id: 'N8_MO_CHIT',      nameEn: 'Mo Chit',            nameTh: 'หมอชิต',         lat: 13.8028, lng: 100.5534, lineId: 'bts_sukhumvit', order: 1,  interchangeLineIds: ['mrt_blue']),
  Station(id: 'N7_SAPHAN_KHWAI', nameEn: 'Saphan Khwai',       nameTh: 'สะพานควาย',      lat: 13.7927, lng: 100.5510, lineId: 'bts_sukhumvit', order: 2),
  Station(id: 'N6_SENA_NIKHOM',  nameEn: 'Sena Nikhom',        nameTh: 'เสนานิคม',        lat: 13.7841, lng: 100.5491, lineId: 'bts_sukhumvit', order: 3),
  Station(id: 'N5_ARI',          nameEn: 'Ari',                 nameTh: 'อารีย์',          lat: 13.7761, lng: 100.5501, lineId: 'bts_sukhumvit', order: 4),
  Station(id: 'N4_SANAM_PAO',    nameEn: 'Sanam Pao',          nameTh: 'สนามเป้า',         lat: 13.7688, lng: 100.5482, lineId: 'bts_sukhumvit', order: 5),
  Station(id: 'N3_VICTORY_MON',  nameEn: 'Victory Monument',   nameTh: 'อนุสาวรีย์ชัย',   lat: 13.7650, lng: 100.5378, lineId: 'bts_sukhumvit', order: 6),
  Station(id: 'N2_PHAYA_THAI',   nameEn: 'Phaya Thai',         nameTh: 'พญาไท',            lat: 13.7546, lng: 100.5331, lineId: 'bts_sukhumvit', order: 7,  interchangeLineIds: ['arl']),
  Station(id: 'N1_RATCHATHEWI',  nameEn: 'Ratchathewi',        nameTh: 'ราชเทวี',          lat: 13.7473, lng: 100.5340, lineId: 'bts_sukhumvit', order: 8),
  Station(id: 'CEN_SIAM_S',      nameEn: 'Siam',               nameTh: 'สยาม',             lat: 13.7455, lng: 100.5331, lineId: 'bts_sukhumvit', order: 9,  interchangeLineIds: ['bts_silom']),
  Station(id: 'E1_CHIT_LOM',     nameEn: 'Chit Lom',           nameTh: 'ชิดลม',            lat: 13.7441, lng: 100.5448, lineId: 'bts_sukhumvit', order: 10),
  Station(id: 'E2_PHLOEN_CHIT',  nameEn: 'Phloen Chit',        nameTh: 'เพลินจิต',         lat: 13.7421, lng: 100.5498, lineId: 'bts_sukhumvit', order: 11),
  Station(id: 'E3_NANA',         nameEn: 'Nana',               nameTh: 'นานา',             lat: 13.7382, lng: 100.5557, lineId: 'bts_sukhumvit', order: 12),
  Station(id: 'E4_ASOK',         nameEn: 'Asok',               nameTh: 'อโศก',             lat: 13.7357, lng: 100.5604, lineId: 'bts_sukhumvit', order: 13, interchangeLineIds: ['mrt_blue']),
  Station(id: 'E5_PHROM_PHONG',  nameEn: 'Phrom Phong',        nameTh: 'พร้อมพงษ์',        lat: 13.7298, lng: 100.5692, lineId: 'bts_sukhumvit', order: 14),
  Station(id: 'E6_THONG_LO',     nameEn: 'Thong Lo',           nameTh: 'ทองหล่อ',          lat: 13.7240, lng: 100.5803, lineId: 'bts_sukhumvit', order: 15),
  Station(id: 'E7_EKKAMAI',      nameEn: 'Ekkamai',            nameTh: 'เอกมัย',           lat: 13.7183, lng: 100.5866, lineId: 'bts_sukhumvit', order: 16),
  Station(id: 'E8_PHRA_KHANONG', nameEn: 'Phra Khanong',       nameTh: 'พระโขนง',          lat: 13.7131, lng: 100.5913, lineId: 'bts_sukhumvit', order: 17),
  Station(id: 'E9_ON_NUT',       nameEn: 'On Nut',             nameTh: 'อ่อนนุช',          lat: 13.7025, lng: 100.5994, lineId: 'bts_sukhumvit', order: 18),
  Station(id: 'E10_BANG_CHAK',   nameEn: 'Bang Chak',          nameTh: 'บางจาก',           lat: 13.6933, lng: 100.6031, lineId: 'bts_sukhumvit', order: 19),
  Station(id: 'E11_PUNNAWITHI',  nameEn: 'Punnawithi',         nameTh: 'ปุณณวิถี',         lat: 13.6892, lng: 100.6066, lineId: 'bts_sukhumvit', order: 20),
  Station(id: 'E12_UDOM_SUK',    nameEn: 'Udom Suk',           nameTh: 'อุดมสุข',          lat: 13.6816, lng: 100.6114, lineId: 'bts_sukhumvit', order: 21),
  Station(id: 'E13_BANG_NA',     nameEn: 'Bang Na',            nameTh: 'บางนา',            lat: 13.6714, lng: 100.6154, lineId: 'bts_sukhumvit', order: 22),
  Station(id: 'E14_BEARING',     nameEn: 'Bearing',            nameTh: 'แบริ่ง',           lat: 13.6644, lng: 100.6205, lineId: 'bts_sukhumvit', order: 23),
  Station(id: 'E15_SAMRONG',     nameEn: 'Samrong',            nameTh: 'สำโรง',            lat: 13.6575, lng: 100.6219, lineId: 'bts_sukhumvit', order: 24, interchangeLineIds: ['mrt_yellow']),
  Station(id: 'E16_PU_CHAO',     nameEn: 'Pu Chao',            nameTh: 'ปู่เจ้า',          lat: 13.6425, lng: 100.6173, lineId: 'bts_sukhumvit', order: 25),
  Station(id: 'E17_CHANG_ERAWAN',nameEn: 'Chang Erawan',       nameTh: 'ช้างเอราวัณ',      lat: 13.6325, lng: 100.6133, lineId: 'bts_sukhumvit', order: 26),
  Station(id: 'E18_RTNA',        nameEn: 'Royal Thai Naval Academy', nameTh: 'โรงเรียนนายเรือ', lat: 13.6241, lng: 100.6086, lineId: 'bts_sukhumvit', order: 27),
  Station(id: 'E19_PAK_NAM',     nameEn: 'Pak Nam',            nameTh: 'ปากน้ำ',           lat: 13.6160, lng: 100.6028, lineId: 'bts_sukhumvit', order: 28),
  Station(id: 'E20_SAI_LUAT',    nameEn: 'Sai Luat',           nameTh: 'สายลวด',           lat: 13.6081, lng: 100.5996, lineId: 'bts_sukhumvit', order: 29),
  Station(id: 'E21_KHEHA_S',     nameEn: 'Kheha',              nameTh: 'เคหะ',             lat: 13.5998, lng: 100.5951, lineId: 'bts_sukhumvit', order: 30),

  // ──────────────────────────────────────────
  // BTS SILOM LINE
  // ──────────────────────────────────────────
  Station(id: 'W1_NAT_STADIUM',  nameEn: 'National Stadium',   nameTh: 'สนามกีฬาแห่งชาติ', lat: 13.7460, lng: 100.5291, lineId: 'bts_silom', order: 1),
  Station(id: 'CEN_SIAM_L',      nameEn: 'Siam',               nameTh: 'สยาม',             lat: 13.7455, lng: 100.5331, lineId: 'bts_silom', order: 2, interchangeLineIds: ['bts_sukhumvit']),
  Station(id: 'S1_RATCHADAMRI',  nameEn: 'Ratchadamri',        nameTh: 'ราชดำริ',          lat: 13.7399, lng: 100.5398, lineId: 'bts_silom', order: 3),
  Station(id: 'S2_SALA_DAENG',   nameEn: 'Sala Daeng',         nameTh: 'ศาลาแดง',          lat: 13.7290, lng: 100.5336, lineId: 'bts_silom', order: 4, interchangeLineIds: ['mrt_blue']),
  Station(id: 'S3_CHONG_NONSI',  nameEn: 'Chong Nonsi',        nameTh: 'ช่องนนทรี',        lat: 13.7213, lng: 100.5281, lineId: 'bts_silom', order: 5),
  Station(id: 'S4_SURASAK',      nameEn: 'Surasak',            nameTh: 'สุรศักดิ์',         lat: 13.7164, lng: 100.5195, lineId: 'bts_silom', order: 6),
  Station(id: 'S5_SAPHAN_TAKSIN',nameEn: 'Saphan Taksin',      nameTh: 'สะพานตากสิน',      lat: 13.7196, lng: 100.5131, lineId: 'bts_silom', order: 7),
  Station(id: 'S6_KRUNG_THON',   nameEn: 'Krung Thon Buri',    nameTh: 'กรุงธนบุรี',       lat: 13.7229, lng: 100.5008, lineId: 'bts_silom', order: 8, interchangeLineIds: ['bts_gold']),
  Station(id: 'S7_WONGWIAN_YAI', nameEn: 'Wongwian Yai',       nameTh: 'วงเวียนใหญ่',      lat: 13.7237, lng: 100.4872, lineId: 'bts_silom', order: 9),
  Station(id: 'S8_PHO_NIMIT',    nameEn: 'Pho Nimit',          nameTh: 'โพธิ์นิมิตร',      lat: 13.7210, lng: 100.4755, lineId: 'bts_silom', order: 10),
  Station(id: 'S9_TALAT_PHU',    nameEn: 'Talat Phlu',         nameTh: 'ตลาดพลู',          lat: 13.7192, lng: 100.4636, lineId: 'bts_silom', order: 11),
  Station(id: 'S10_WUTTHAKAT',   nameEn: 'Wutthakat',          nameTh: 'วุฒากาศ',          lat: 13.7080, lng: 100.4635, lineId: 'bts_silom', order: 12),
  Station(id: 'S11_BANG_WA',     nameEn: 'Bang Wa',            nameTh: 'บางหว้า',           lat: 13.7021, lng: 100.4556, lineId: 'bts_silom', order: 13),

  // ──────────────────────────────────────────
  // BTS GOLD LINE
  // ──────────────────────────────────────────
  Station(id: 'G0_KRUNG_THON',   nameEn: 'Krung Thon Buri',    nameTh: 'กรุงธนบุรี',       lat: 13.7229, lng: 100.5008, lineId: 'bts_gold', order: 1, interchangeLineIds: ['bts_silom']),
  Station(id: 'G1_CHAROEN',      nameEn: 'Charoen Nakhon',     nameTh: 'เจริญนคร',         lat: 13.7270, lng: 100.5116, lineId: 'bts_gold', order: 2),
  Station(id: 'G2_KHLONG_SAN',   nameEn: 'Khlong San',         nameTh: 'คลองสาน',          lat: 13.7287, lng: 100.5036, lineId: 'bts_gold', order: 3),

  // ──────────────────────────────────────────
  // MRT BLUE LINE
  // ──────────────────────────────────────────
  Station(id: 'BL_LAK_SONG',     nameEn: 'Lak Song',           nameTh: 'หลักสอง',          lat: 13.7093, lng: 100.4297, lineId: 'mrt_blue', order: 1),
  Station(id: 'BL_BANG_KHAE',    nameEn: 'Bang Khae',          nameTh: 'บางแค',            lat: 13.7190, lng: 100.4374, lineId: 'mrt_blue', order: 2),
  Station(id: 'BL_PHASI_CHAROEN',nameEn: 'Phasi Charoen',      nameTh: 'ภาษีเจริญ',        lat: 13.7281, lng: 100.4465, lineId: 'mrt_blue', order: 3),
  Station(id: 'BL_BANG_PHAI',    nameEn: 'Bang Phai',          nameTh: 'บางไผ่',           lat: 13.7340, lng: 100.4534, lineId: 'mrt_blue', order: 4),
  Station(id: 'BL_THA_PHRA',     nameEn: 'Tha Phra',           nameTh: 'ท่าพระ',           lat: 13.7388, lng: 100.4580, lineId: 'mrt_blue', order: 5),
  Station(id: 'BL_CHARAN_13',    nameEn: 'Charan 13',          nameTh: 'จรัญ 13',          lat: 13.7408, lng: 100.4680, lineId: 'mrt_blue', order: 6),
  Station(id: 'BL_FAI_CHAI',     nameEn: 'Fai Chai',           nameTh: 'ฝั่งธน',           lat: 13.7418, lng: 100.4760, lineId: 'mrt_blue', order: 7),
  Station(id: 'BL_BANG_KHUN_NON',nameEn: 'Bang Khun Non',      nameTh: 'บางขุนนนท์',       lat: 13.7533, lng: 100.4733, lineId: 'mrt_blue', order: 8),
  Station(id: 'BL_BANG_YI_KHAN', nameEn: 'Bang Yi Khan',       nameTh: 'บางยี่ขัน',        lat: 13.7588, lng: 100.4840, lineId: 'mrt_blue', order: 9),
  Station(id: 'BL_SIRINDHORN',   nameEn: 'Sirindhorn',         nameTh: 'สิรินธร',          lat: 13.7614, lng: 100.4911, lineId: 'mrt_blue', order: 10),
  Station(id: 'BL_BANG_PHLAT',   nameEn: 'Bang Phlat',         nameTh: 'บางพลัด',          lat: 13.7621, lng: 100.4975, lineId: 'mrt_blue', order: 11),
  Station(id: 'BL_BANG_O',       nameEn: 'Bang O',             nameTh: 'บางอ้อ',           lat: 13.7622, lng: 100.5062, lineId: 'mrt_blue', order: 12),
  Station(id: 'BL_BANG_PHO',     nameEn: 'Bang Pho',           nameTh: 'บางโพ',            lat: 13.7611, lng: 100.5152, lineId: 'mrt_blue', order: 13),
  Station(id: 'BL_TAO_POON',     nameEn: 'Tao Poon',           nameTh: 'เตาปูน',           lat: 13.7577, lng: 100.5263, lineId: 'mrt_blue', order: 14, interchangeLineIds: ['mrt_purple']),
  Station(id: 'BL_BANG_SUE',     nameEn: 'Bang Sue Grand Station', nameTh: 'สถานีกลางบางซื่อ', lat: 13.7621, lng: 100.5391, lineId: 'mrt_blue', order: 15),
  Station(id: 'BL_KAMPHAENG_PH', nameEn: 'Kamphaeng Phet',     nameTh: 'กำแพงเพชร',        lat: 13.7990, lng: 100.5485, lineId: 'mrt_blue', order: 16),
  Station(id: 'BL_CHATUCHAK',    nameEn: 'Chatuchak Park',     nameTh: 'สวนจตุจักร',       lat: 13.8013, lng: 100.5537, lineId: 'mrt_blue', order: 17),
  Station(id: 'BL_MO_CHIT',      nameEn: 'Mo Chit',            nameTh: 'หมอชิต',           lat: 13.8028, lng: 100.5534, lineId: 'mrt_blue', order: 18, interchangeLineIds: ['bts_sukhumvit']),
  Station(id: 'BL_PHAHON',       nameEn: 'Phahon Yothin',      nameTh: 'พหลโยธิน',         lat: 13.8037, lng: 100.5606, lineId: 'mrt_blue', order: 19),
  Station(id: 'BL_LAT_PHRAO',    nameEn: 'Lat Phrao',          nameTh: 'ลาดพร้าว',         lat: 13.8157, lng: 100.5628, lineId: 'mrt_blue', order: 20, interchangeLineIds: ['mrt_yellow']),
  Station(id: 'BL_RATCHADAPISEK',nameEn: 'Ratchadaphisek',     nameTh: 'รัชดาภิเษก',       lat: 13.7993, lng: 100.5743, lineId: 'mrt_blue', order: 21),
  Station(id: 'BL_SUTTHISAN',    nameEn: 'Sutthisan',          nameTh: 'สุทธิสาร',         lat: 13.7892, lng: 100.5797, lineId: 'mrt_blue', order: 22),
  Station(id: 'BL_HUAI_KHWANG',  nameEn: 'Huai Khwang',        nameTh: 'ห้วยขวาง',         lat: 13.7766, lng: 100.5751, lineId: 'mrt_blue', order: 23),
  Station(id: 'BL_CULTURAL',     nameEn: 'Thailand Cultural Centre', nameTh: 'ศูนย์วัฒนธรรม', lat: 13.7621, lng: 100.5711, lineId: 'mrt_blue', order: 24),
  Station(id: 'BL_PHRA_RAM_9',   nameEn: 'Phra Ram 9',         nameTh: 'พระรามเก้า',       lat: 13.7553, lng: 100.5748, lineId: 'mrt_blue', order: 25),
  Station(id: 'BL_PHETCHABURI',  nameEn: 'Phetchaburi',        nameTh: 'เพชรบุรี',         lat: 13.7484, lng: 100.5666, lineId: 'mrt_blue', order: 26),
  Station(id: 'BL_SUKHUMVIT',    nameEn: 'Sukhumvit',          nameTh: 'สุขุมวิท',         lat: 13.7357, lng: 100.5604, lineId: 'mrt_blue', order: 27, interchangeLineIds: ['bts_sukhumvit']),
  Station(id: 'BL_QUEEN_SIRIKIT',nameEn: 'Queen Sirikit NECC', nameTh: 'ศูนย์ประชุมแห่งชาติสิริกิติ์', lat: 13.7218, lng: 100.5593, lineId: 'mrt_blue', order: 28),
  Station(id: 'BL_KHLONG_TOEI',  nameEn: 'Khlong Toei',        nameTh: 'คลองเตย',          lat: 13.7222, lng: 100.5517, lineId: 'mrt_blue', order: 29),
  Station(id: 'BL_LUMPHINI',     nameEn: 'Lumphini',           nameTh: 'ลุมพินี',          lat: 13.7261, lng: 100.5430, lineId: 'mrt_blue', order: 30),
  Station(id: 'BL_SI_LOM',       nameEn: 'Si Lom',             nameTh: 'สีลม',             lat: 13.7261, lng: 100.5296, lineId: 'mrt_blue', order: 31, interchangeLineIds: ['bts_silom']),
  Station(id: 'BL_SAM_YAN',      nameEn: 'Sam Yan',            nameTh: 'สามย่าน',          lat: 13.7306, lng: 100.5248, lineId: 'mrt_blue', order: 32),
  Station(id: 'BL_HUA_LAMPHONG', nameEn: 'Hua Lamphong',       nameTh: 'หัวลำโพง',         lat: 13.7381, lng: 100.5163, lineId: 'mrt_blue', order: 33),
  Station(id: 'BL_WANG_BURAPHA', nameEn: 'Wang Burapha Phirom',nameTh: 'วังบูรพาภิรมย์',   lat: 13.7499, lng: 100.4977, lineId: 'mrt_blue', order: 34),
  Station(id: 'BL_SANAM_CHAI',   nameEn: 'Sanam Chai',         nameTh: 'สนามไชย',          lat: 13.7450, lng: 100.4934, lineId: 'mrt_blue', order: 35),
  Station(id: 'BL_ITSARAPHAP',   nameEn: 'Itsaraphap',         nameTh: 'อิสรภาพ',          lat: 13.7412, lng: 100.4784, lineId: 'mrt_blue', order: 36),

  // ──────────────────────────────────────────
  // MRT PURPLE LINE
  // ──────────────────────────────────────────
  Station(id: 'PP_TAO_POON',     nameEn: 'Tao Poon',           nameTh: 'เตาปูน',           lat: 13.7577, lng: 100.5263, lineId: 'mrt_purple', order: 1, interchangeLineIds: ['mrt_blue']),
  Station(id: 'PP_BANG_SON',     nameEn: 'Bang Son',           nameTh: 'บางซ่อน',          lat: 13.8077, lng: 100.5362, lineId: 'mrt_purple', order: 2),
  Station(id: 'PP_WONG_SAWANG',  nameEn: 'Wong Sawang',        nameTh: 'วงศ์สว่าง',        lat: 13.8213, lng: 100.5250, lineId: 'mrt_purple', order: 3),
  Station(id: 'PP_KHAE_RAI',     nameEn: 'Khae Rai',           nameTh: 'แคราย',            lat: 13.8334, lng: 100.5171, lineId: 'mrt_purple', order: 4, interchangeLineIds: ['mrt_pink']),
  Station(id: 'PP_YAEK_NTB',     nameEn: 'Yaek Nonthaburi 1',  nameTh: 'แยกนนทบุรี 1',    lat: 13.8572, lng: 100.5112, lineId: 'mrt_purple', order: 5),
  Station(id: 'PP_NONTHABURI',   nameEn: 'Nonthaburi Civic Centre', nameTh: 'ศูนย์ราชการนนทบุรี', lat: 13.8639, lng: 100.5130, lineId: 'mrt_purple', order: 6),
  Station(id: 'PP_BANG_KRASOR',  nameEn: 'Bang Krasor',        nameTh: 'บางกระสอ',         lat: 13.8712, lng: 100.5157, lineId: 'mrt_purple', order: 7),
  Station(id: 'PP_PAK_KRET',     nameEn: 'Pak Kret Bypass',    nameTh: 'ปากเกร็ด',         lat: 13.8811, lng: 100.5213, lineId: 'mrt_purple', order: 8),
  Station(id: 'PP_SAI_MA',       nameEn: 'Sai Ma',             nameTh: 'ไทรม้า',           lat: 13.8887, lng: 100.5236, lineId: 'mrt_purple', order: 9),
  Station(id: 'PP_PHON_KLANG',   nameEn: 'Phon Klang',         nameTh: 'พลขวาง',           lat: 13.8977, lng: 100.5238, lineId: 'mrt_purple', order: 10),
  Station(id: 'PP_KHLONG_BANG_P',nameEn: 'Khlong Bang Phai',   nameTh: 'คลองบางไผ่',       lat: 13.9068, lng: 100.5172, lineId: 'mrt_purple', order: 11),

  // ──────────────────────────────────────────
  // MRT YELLOW LINE (Monorail)
  // ──────────────────────────────────────────
  Station(id: 'YL_LAT_PHRAO',    nameEn: 'Lat Phrao',          nameTh: 'ลาดพร้าว',         lat: 13.8157, lng: 100.5628, lineId: 'mrt_yellow', order: 1, interchangeLineIds: ['mrt_blue']),
  Station(id: 'YL_PHAWANA',      nameEn: 'Phawana',            nameTh: 'ภาวนา',            lat: 13.8063, lng: 100.5790, lineId: 'mrt_yellow', order: 2),
  Station(id: 'YL_CHOK_CHAI_4',  nameEn: 'Chok Chai 4',        nameTh: 'โชคชัย 4',         lat: 13.7996, lng: 100.5805, lineId: 'mrt_yellow', order: 3),
  Station(id: 'YL_LADPRAO_71',   nameEn: 'Ladprao 71',         nameTh: 'ลาดพร้าว 71',      lat: 13.7929, lng: 100.5839, lineId: 'mrt_yellow', order: 4),
  Station(id: 'YL_LADPRAO_83',   nameEn: 'Ladprao 83',         nameTh: 'ลาดพร้าว 83',      lat: 13.7844, lng: 100.5871, lineId: 'mrt_yellow', order: 5),
  Station(id: 'YL_LADPRAO_101',  nameEn: 'Ladprao 101',        nameTh: 'ลาดพร้าว 101',     lat: 13.7756, lng: 100.5889, lineId: 'mrt_yellow', order: 6),
  Station(id: 'YL_RAM_12',       nameEn: 'Ramkhamhaeng 12',    nameTh: 'รามคำแหง 12',      lat: 13.7660, lng: 100.5985, lineId: 'mrt_yellow', order: 7),
  Station(id: 'YL_HUA_MAK',      nameEn: 'Hua Mak',            nameTh: 'หัวหมาก',          lat: 13.7453, lng: 100.6476, lineId: 'mrt_yellow', order: 8),
  Station(id: 'YL_NIMIT_MAI',    nameEn: 'Nimit Mai',          nameTh: 'นิมิตรใหม่',       lat: 13.6700, lng: 100.6280, lineId: 'mrt_yellow', order: 9),
  Station(id: 'YL_SAMRONG',      nameEn: 'Samrong',            nameTh: 'สำโรง',            lat: 13.6575, lng: 100.6219, lineId: 'mrt_yellow', order: 10, interchangeLineIds: ['bts_sukhumvit']),

  // ──────────────────────────────────────────
  // MRT PINK LINE (Monorail)
  // ──────────────────────────────────────────
  Station(id: 'PK_KHAE_RAI',     nameEn: 'Khae Rai',           nameTh: 'แคราย',            lat: 13.8334, lng: 100.5171, lineId: 'mrt_pink', order: 1, interchangeLineIds: ['mrt_purple']),
  Station(id: 'PK_YAEK_PAK_KRET',nameEn: 'Yaek Pak Kret',      nameTh: 'แยกปากเกร็ด',      lat: 13.8442, lng: 100.5350, lineId: 'mrt_pink', order: 2),
  Station(id: 'PK_KASEM_RAT',    nameEn: 'Kasem Rat',          nameTh: 'เกษมราษฎร์',       lat: 13.8519, lng: 100.5453, lineId: 'mrt_pink', order: 3),
  Station(id: 'PK_MIN_PH',       nameEn: 'Ministry of Public Health', nameTh: 'กระทรวงสาธารณสุข', lat: 13.8479, lng: 100.5639, lineId: 'mrt_pink', order: 4),
  Station(id: 'PK_SUAN_SOMBAT',  nameEn: 'Suan Sombat',        nameTh: 'สวนสมบัติ',        lat: 13.8440, lng: 100.5776, lineId: 'mrt_pink', order: 5),
  Station(id: 'PK_MUANG_THONG',  nameEn: 'Muang Thong Thani',  nameTh: 'เมืองทองธานี',     lat: 13.9027, lng: 100.5573, lineId: 'mrt_pink', order: 6),
  Station(id: 'PK_CHAENG_WATTHANA',nameEn:'Chaeng Watthana-Pak Kret 28', nameTh: 'แจ้งวัฒนะ-ปากเกร็ด 28', lat: 13.8887, lng: 100.5490, lineId: 'mrt_pink', order: 7),
  Station(id: 'PK_MIN_BURI',     nameEn: 'Min Buri',           nameTh: 'มีนบุรี',          lat: 13.8139, lng: 100.7354, lineId: 'mrt_pink', order: 8),

  // ──────────────────────────────────────────
  // AIRPORT RAIL LINK
  // ──────────────────────────────────────────
  Station(id: 'ARL_PHAYA_THAI',  nameEn: 'Phaya Thai',         nameTh: 'พญาไท',            lat: 13.7546, lng: 100.5331, lineId: 'arl', order: 1, interchangeLineIds: ['bts_sukhumvit']),
  Station(id: 'ARL_RATCHAPRAROP',nameEn: 'Ratchaprarop',       nameTh: 'ราชปรารภ',         lat: 13.7565, lng: 100.5434, lineId: 'arl', order: 2),
  Station(id: 'ARL_MAKKASAN',    nameEn: 'Makkasan',           nameTh: 'มักกะสัน',         lat: 13.7600, lng: 100.5614, lineId: 'arl', order: 3),
  Station(id: 'ARL_RAMKHAMHAENG',nameEn: 'Ramkhamhaeng',       nameTh: 'รามคำแหง',         lat: 13.7677, lng: 100.5850, lineId: 'arl', order: 4),
  Station(id: 'ARL_HUA_MAK',     nameEn: 'Hua Mak',            nameTh: 'หัวหมาก',          lat: 13.7471, lng: 100.6517, lineId: 'arl', order: 5),
  Station(id: 'ARL_BAN_THAP',    nameEn: 'Ban Thap Chang',     nameTh: 'บ้านทับช้าง',      lat: 13.7287, lng: 100.6680, lineId: 'arl', order: 6),
  Station(id: 'ARL_LAT_KRABANG', nameEn: 'Lat Krabang',        nameTh: 'ลาดกระบัง',        lat: 13.7255, lng: 100.7429, lineId: 'arl', order: 7),
  Station(id: 'ARL_SUVARNABHUMI',nameEn: 'Suvarnabhumi',       nameTh: 'สุวรรณภูมิ',       lat: 13.6907, lng: 100.7501, lineId: 'arl', order: 8),
];

TrainLine? getLineById(String id) {
  try {
    return kTrainLines.firstWhere((l) => l.id == id);
  } catch (_) {
    return null;
  }
}

List<Station> getStationsForLine(String lineId) {
  final stations = kStations.where((s) => s.lineId == lineId).toList();
  stations.sort((a, b) => a.order.compareTo(b.order));
  return stations;
}
