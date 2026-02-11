class DummyData {
  static List<Map<String, dynamic>> categories = [
    {'id': 1, 'name': 'Coffee'},
    {'id': 2, 'name': 'Non-Coffee'},
    {'id': 3, 'name': 'Pastry'},
    {'id': 4, 'name': 'Main Course'},
  ];

  static List<Map<String, dynamic>> products = [
    // --- Coffee ---
    {
      'id': 101,
      'name': 'Caffé Latte',
      'price': 28000,
      'category': 'Coffee',
      'stock': 15,
      'image': 'https://images.unsplash.com/photo-1509042239860-f550ce710b93',
    },
    {
      'id': 102,
      'name': 'Cappuccino',
      'price': 26000,
      'category': 'Coffee',
      'stock': 8,
      'image': 'https://images.unsplash.com/photo-1511920170033-f8396924c348',
    },
    {
      'id': 103,
      'name': 'Espresso',
      'price': 20000,
      'category': 'Coffee',
      'stock': 25,
      'image': 'https://images.unsplash.com/photo-1510707577719-ae7c14805e3a',
    },
    {
      'id': 104,
      'name': 'Americano',
      'price': 24000,
      'category': 'Coffee',
      'stock': 3, // Stok kritis (Warna Oranye)
      'image': 'https://images.unsplash.com/photo-1551030173-122aabc4489c',
    },
    {
      'id': 105,
      'name': 'Caramel Macchiato',
      'price': 32000,
      'category': 'Coffee',
      'stock': 0, // Stok habis (Warna Merah)
      'image': 'https://images.unsplash.com/photo-1512568400610-62da28bc8a13',
    },

    // --- Non-Coffee ---
    {
      'id': 201,
      'name': 'Chocolate Milk',
      'price': 25000,
      'category': 'Non-Coffee',
      'stock': 12,
      'image': 'https://images.unsplash.com/photo-1542444459-db63c0a7c1e4',
    },
    {
      'id': 202,
      'name': 'Matcha Latte',
      'price': 30000,
      'category': 'Non-Coffee',
      'stock': 10,
      'image': 'https://images.unsplash.com/photo-1515823662972-da6a2e4d3002',
    },
    {
      'id': 203,
      'name': 'Thai Tea',
      'price': 23000,
      'category': 'Non-Coffee',
      'stock': 20,
      'image': 'https://images.unsplash.com/photo-1563805042-7684c019e1cb',
    },
    {
      'id': 204,
      'name': 'Lemon Tea',
      'price': 22000,
      'category': 'Non-Coffee',
      'stock': 5, // Stok kritis
      'image': 'https://images.unsplash.com/photo-1556679343-c7306c1976bc',
    },
    {
      'id': 205,
      'name': 'Strawberry Smoothie',
      'price': 28000,
      'category': 'Non-Coffee',
      'stock': 0, // Stok habis
      'image': 'https://images.unsplash.com/photo-1572490122747-3968b75cc699',
    },

    // --- Pastry ---
    {
      'id': 301,
      'name': 'Croissant Butter',
      'price': 22000,
      'category': 'Pastry',
      'stock': 6,
      'image': 'https://images.unsplash.com/photo-1509440159596-0249088772ff',
    },
    {
      'id': 302,
      'name': 'Croissant Cheese',
      'price': 24000,
      'category': 'Pastry',
      'stock': 4, // Stok kritis
      'image': 'https://images.unsplash.com/photo-1588195538326-c5b1e9f80a1b',
    },
    {
      'id': 303,
      'name': 'Chocolate Muffin',
      'price': 20000,
      'category': 'Pastry',
      'stock': 7,
      'image': 'https://images.unsplash.com/photo-1608198093002-dee0a61c94b8',
    },
    {
      'id': 304,
      'name': 'Donut Sugar',
      'price': 18000,
      'category': 'Pastry',
      'stock': 15,
      'image': 'https://images.unsplash.com/photo-1504674900247-0877df9cc836',
    },
    {
      'id': 305,
      'name': 'Cinnamon Roll',
      'price': 26000,
      'category': 'Pastry',
      'stock': 0, // Stok habis
      'image': 'https://images.unsplash.com/photo-1542826438-bd32f43d626f',
    },

    // --- Main Course ---
    {
      'id': 401,
      'name': 'Chicken Katsu Rice',
      'price': 38000,
      'category': 'Main Course',
      'stock': 10,
      'image': 'https://images.unsplash.com/photo-1604909053045-2b45b99d8b49',
    },
    {
      'id': 402,
      'name': 'Beef Blackpepper',
      'price': 42000,
      'category': 'Main Course',
      'stock': 5, // Stok kritis
      'image': 'https://images.unsplash.com/photo-1600891964599-f61ba0e24092',
    },
    {
      'id': 403,
      'name': 'Spaghetti Bolognese',
      'price': 36000,
      'category': 'Main Course',
      'stock': 8,
      'image': 'https://images.unsplash.com/photo-1589302168068-964664d93dc0',
    },
    {
      'id': 404,
      'name': 'Fried Rice Special',
      'price': 30000,
      'category': 'Main Course',
      'stock': 20,
      'image': 'https://images.unsplash.com/photo-1603133872878-684f208fb84b',
    },
    {
      'id': 405,
      'name': 'Chicken Teriyaki',
      'price': 40000,
      'category': 'Main Course',
      'stock': 0, // Stok habis
      'image': 'https://images.unsplash.com/photo-1605475129362-5f6d8b5d7c4c',
    },
  ];
}

class DummyTableData {
  static List<Map<String, dynamic>> tables = [
    {'id': 1, 'name': 'Meja 1', 'status': 'available'},
    {'id': 2, 'name': 'Meja 2', 'status': 'available'},
    {'id': 3, 'name': 'Meja 3', 'status': 'occupied'},
    {'id': 4, 'name': 'Meja 4', 'status': 'available'},
    {'id': 5, 'name': 'Meja 5', 'status': 'reserved'},

    {'id': 6, 'name': 'Meja 6', 'status': 'available'},
    {'id': 7, 'name': 'Meja 7', 'status': 'occupied'},
    {'id': 8, 'name': 'Meja 8', 'status': 'available'},
    {'id': 9, 'name': 'Meja 9', 'status': 'available'},
    {'id': 10, 'name': 'Meja 10', 'status': 'reserved'},

    {'id': 11, 'name': 'Meja 11', 'status': 'available'},
    {'id': 12, 'name': 'Meja 12', 'status': 'occupied'},
    {'id': 13, 'name': 'Meja 13', 'status': 'available'},
    {'id': 14, 'name': 'Meja 14', 'status': 'available'},
    {'id': 15, 'name': 'Meja 15', 'status': 'reserved'},

    {'id': 16, 'name': 'Meja 16', 'status': 'available'},
    {'id': 17, 'name': 'Meja 17', 'status': 'occupied'},
    {'id': 18, 'name': 'Meja 18', 'status': 'available'},
    {'id': 19, 'name': 'Meja 19', 'status': 'available'},
    {'id': 20, 'name': 'Meja 20', 'status': 'reserved'},

    {'id': 21, 'name': 'Meja 21', 'status': 'available'},
    {'id': 22, 'name': 'Meja 22', 'status': 'occupied'},
    {'id': 23, 'name': 'Meja 23', 'status': 'available'},
    {'id': 24, 'name': 'Meja 24', 'status': 'available'},
    {'id': 25, 'name': 'Meja 25', 'status': 'reserved'},

    {'id': 26, 'name': 'Meja 26', 'status': 'available'},
    {'id': 27, 'name': 'Meja 27', 'status': 'occupied'},
    {'id': 28, 'name': 'Meja 28', 'status': 'available'},
    {'id': 29, 'name': 'Meja 29', 'status': 'available'},
    {'id': 30, 'name': 'Meja 30', 'status': 'reserved'},

    {'id': 31, 'name': 'Meja 31', 'status': 'available'},
    {'id': 32, 'name': 'Meja 32', 'status': 'occupied'},
    {'id': 33, 'name': 'Meja 33', 'status': 'available'},
    {'id': 34, 'name': 'Meja 34', 'status': 'available'},
    {'id': 35, 'name': 'Meja 35', 'status': 'reserved'},

    {'id': 36, 'name': 'Meja 36', 'status': 'available'},
    {'id': 37, 'name': 'Meja 37', 'status': 'occupied'},
    {'id': 38, 'name': 'Meja 38', 'status': 'available'},
    {'id': 39, 'name': 'Meja 39', 'status': 'available'},
    {'id': 40, 'name': 'Meja 40', 'status': 'reserved'},
  ];
}
