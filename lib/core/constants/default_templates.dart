typedef MeasurementField = ({
  String key,
  String labelEn,
  String labelUr,
  String labelRoman,
  String defaultUnit,
});

typedef BuiltInTemplate = ({
  String garmentName,
  String gender,
  List<MeasurementField> fields,
});

const maleSuitFields = <MeasurementField>[
  (
    key: 'length',
    labelEn: 'Length',
    labelUr: 'لمبائی',
    labelRoman: 'Lambai',
    defaultUnit: 'inch',
  ),
  (
    key: 'shoulder',
    labelEn: 'Shoulder',
    labelUr: 'تیرا',
    labelRoman: 'Teera',
    defaultUnit: 'inch',
  ),
  (
    key: 'sleeve',
    labelEn: 'Sleeve',
    labelUr: 'بازو',
    labelRoman: 'Bazu',
    defaultUnit: 'inch',
  ),
  (
    key: 'chest',
    labelEn: 'Chest',
    labelUr: 'چھاتی',
    labelRoman: 'Chaati',
    defaultUnit: 'inch',
  ),
  (
    key: 'waist',
    labelEn: 'Waist',
    labelUr: 'کمر',
    labelRoman: 'Kamar',
    defaultUnit: 'inch',
  ),
  (
    key: 'hem',
    labelEn: 'Hem',
    labelUr: 'دامن',
    labelRoman: 'Daman',
    defaultUnit: 'inch',
  ),
  (
    key: 'collar',
    labelEn: 'Collar',
    labelUr: 'گلا',
    labelRoman: 'Gala',
    defaultUnit: 'inch',
  ),
  (
    key: 'cuff',
    labelEn: 'Cuff',
    labelUr: 'کف',
    labelRoman: 'Cuff',
    defaultUnit: 'inch',
  ),
  (
    key: 'shalwar',
    labelEn: 'Shalwar',
    labelUr: 'شلوار',
    labelRoman: 'Shalwar',
    defaultUnit: 'inch',
  ),
  (
    key: 'pancha',
    labelEn: 'Pancha',
    labelUr: 'پانچہ',
    labelRoman: 'Pancha',
    defaultUnit: 'inch',
  ),
  (
    key: 'aasaan',
    labelEn: 'Aasaan',
    labelUr: 'آسن',
    labelRoman: 'Aasan',
    defaultUnit: 'inch',
  ),
  (
    key: 'gher',
    labelEn: 'Ghera',
    labelUr: 'گھیرا',
    labelRoman: 'Ghera',
    defaultUnit: 'inch',
  ),
];

const builtInTemplates = <BuiltInTemplate>[
  (garmentName: 'Male Shalwar Kameez', gender: 'male', fields: maleSuitFields),
  (garmentName: 'Kurta', gender: 'male', fields: maleSuitFields),
  (garmentName: 'Waistcoat', gender: 'male', fields: maleSuitFields),
  (garmentName: 'Coat', gender: 'male', fields: maleSuitFields),
  (garmentName: 'Pant', gender: 'male', fields: maleSuitFields),
  (garmentName: 'Shirt', gender: 'male', fields: maleSuitFields),
  (garmentName: 'Jubba / Thobe', gender: 'male', fields: maleSuitFields),
  (garmentName: 'Ladies Suit', gender: 'female', fields: maleSuitFields),
];
