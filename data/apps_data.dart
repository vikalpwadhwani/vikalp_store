import '../models/app_model.dart';

class AppsData {
  static List<AppModel> allApps = [
    // ===== FEATURED APPS =====

    // 1. Surat Jugaad Plus
    AppModel(
      id: "1",
      name: "Surat Jugaad Plus",
      shortDescription: "Community app for collaboration, growth & networking with leaderboard tracking",
      iconUrl: "https://cdn-icons-png.flaticon.com/512/4697/4697260.png",
      category: AppCategories.productivity,
      rating: 4.8,
      downloads: "10K+",
      playStoreUrl: "https://play.google.com/store/apps/details?id=com.suratjugaadplus",
      isFeatured: true,
    ),

    // 2. Pensive
    AppModel(
      id: "2",
      name: "Pensive",
      shortDescription: "Beautiful journal writing app for personal notes, reflections & daily thoughts",
      iconUrl: "https://cdn-icons-png.flaticon.com/512/2541/2541988.png",
      category: AppCategories.lifestyle,
      rating: 4.7,
      downloads: "5K+",
      playStoreUrl: "https://play.google.com/store/apps/details?id=com.pensive",
      isFeatured: true,
    ),

    // 3. Travel Solution
    AppModel(
      id: "3",
      name: "Travel Solution",
      shortDescription: "Web app for travel agencies to create & manage client quotations seamlessly",
      iconUrl: "https://cdn-icons-png.flaticon.com/512/3125/3125713.png",
      category: AppCategories.productivity,
      rating: 4.6,
      downloads: "2K+",
      playStoreUrl: "https://travelsolution.web.app",
      isFeatured: true,
    ),

    // 4. Bhawsar Chemicals
    AppModel(
      id: "4",
      name: "Bhawsar Chemicals",
      shortDescription: "Employee & sales-team app for order management, attendance & location tracking",
      iconUrl: "https://cdn-icons-png.flaticon.com/512/2331/2331966.png",
      category: AppCategories.productivity,
      rating: 4.5,
      downloads: "1K+",
      playStoreUrl: "https://play.google.com/store/apps/details?id=com.bhawsar.chemical",
      isFeatured: true,
    ),

    // 5. Friday.sa - Vendor
    AppModel(
      id: "5",
      name: "Friday.sa - Vendor",
      shortDescription: "Vendor app for managing orders, products & customers for grocery/pharmacy retail",
      iconUrl: "https://cdn-icons-png.flaticon.com/512/3081/3081559.png",
      category: AppCategories.productivity,
      rating: 4.4,
      downloads: "500+",
      playStoreUrl: "https://play.google.com/store/apps/details?id=com.friday.sa.vendor",
      isFeatured: true,
    ),

    // ===== OTHER APPS =====

    // 6. Keep App
    AppModel(
      id: "6",
      name: "Keep App",
      shortDescription: "E-commerce app for seamless product browsing, cart management & purchases",
      iconUrl: "https://cdn-icons-png.flaticon.com/512/3144/3144456.png",
      category: AppCategories.lifestyle,
      rating: 4.3,
      downloads: "1K+",
      playStoreUrl: "https://play.google.com/store/apps/details?id=com.reliable.keep_app",
      isFeatured: false,
    ),

    // 7. AC MAN - User
    AppModel(
      id: "7",
      name: "AC MAN - User",
      shortDescription: "Book AC repair & maintenance services with real-time technician tracking",
      iconUrl: "https://cdn-icons-png.flaticon.com/512/3274/3274231.png",
      category: AppCategories.utilities,
      rating: 4.4,
      downloads: "2K+",
      playStoreUrl: "https://play.google.com/store/apps/details?id=com.acman.user",
      isFeatured: false,
    ),

    // 8. AC MAN - Service
    AppModel(
      id: "8",
      name: "AC MAN - Service",
      shortDescription: "Service provider app for AC technicians to manage bookings & customer requests",
      iconUrl: "https://cdn-icons-png.flaticon.com/512/4635/4635163.png",
      category: AppCategories.utilities,
      rating: 4.3,
      downloads: "500+",
      playStoreUrl: "https://play.google.com/store/apps/details?id=com.acman.service",
      isFeatured: false,
    ),

    // 9. Revalesuva
    AppModel(
      id: "9",
      name: "Revalesuva",
      shortDescription: "Community engagement app for local events, news & social networking",
      iconUrl: "https://cdn-icons-png.flaticon.com/512/4436/4436481.png",
      category: AppCategories.lifestyle,
      rating: 4.2,
      downloads: "1K+",
      playStoreUrl: "https://play.google.com/store/apps/details?id=com.app.revalesuva",
      isFeatured: false,
    ),

    // 10. Buy & Sell
    AppModel(
      id: "10",
      name: "Buy & Sell",
      shortDescription: "Marketplace app to buy & sell products locally with secure transactions",
      iconUrl: "https://cdn-icons-png.flaticon.com/512/3176/3176366.png",
      category: AppCategories.lifestyle,
      rating: 4.1,
      downloads: "2K+",
      playStoreUrl: "https://play.google.com/store/apps/details?id=com.buy.buysell",
      isFeatured: false,
    ),

    // 11. Friday.sa - User
    AppModel(
      id: "11",
      name: "Friday.sa - User",
      shortDescription: "Order groceries & pharmacy items with fast delivery & easy payment options",
      iconUrl: "https://cdn-icons-png.flaticon.com/512/3514/3514491.png",
      category: AppCategories.lifestyle,
      rating: 4.3,
      downloads: "1K+",
      playStoreUrl: "https://play.google.com/store/apps/details?id=com.friday.sa.user",
      isFeatured: false,
    ),

    // 12. Friday.sa - Delivery
    AppModel(
      id: "12",
      name: "Friday.sa - Delivery",
      shortDescription: "Delivery partner app for managing orders, routes & real-time delivery tracking",
      iconUrl: "https://cdn-icons-png.flaticon.com/512/2769/2769339.png",
      category: AppCategories.utilities,
      rating: 4.2,
      downloads: "500+",
      playStoreUrl: "https://play.google.com/store/apps/details?id=com.friday.sa.delivery",
      isFeatured: false,
    ),
  ];

  // Get Featured Apps
  static List<AppModel> getFeaturedApps() {
    return allApps.where((app) => app.isFeatured).toList();
  }

  // Get Apps by Category
  static List<AppModel> getAppsByCategory(String category) {
    if (category == AppCategories.all) {
      return allApps;
    }
    return allApps.where((app) => app.category == category).toList();
  }

  // Get App Count
  static int getAppCount() {
    return allApps.length;
  }
}