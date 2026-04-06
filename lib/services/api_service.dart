import '../models/course_model.dart';

class ApiService {
  Future<List<Course>> fetchCourses() async {
    await Future.delayed(const Duration(milliseconds: 800));

    List<Map<String, dynamic>> mockData = [
      {
        "id": 1,
        "title": "Mastering Flutter UI",
        "description": "Learn how to build premium, high-performance mobile applications with beautiful animations and responsive layouts. This comprehensive course covers everything from basic widgets to advanced state management techniques, ensuring you can create stunning, user-friendly apps that stand out in the app stores.",
        "image_url": "https://images.unsplash.com/photo-1512941937669-90a1b58e7e9c?w=800",
        "category": "Mobile Dev",
        "price": 49.99,
        "rating": 4.8,
        "duration": 15,
        "enrollments": 1200
      },
      {
        "id": 2,
        "title": "Laravel for Professionals",
        "description": "Deep dive into advanced Laravel topics: API design, architectural patterns, and database optimization. Perfect for developers looking to scale their applications and implement best practices in modern PHP development.",
        "image_url": "https://images.unsplash.com/photo-1537498425277-c283d32ef9db?w=800",
        "category": "Backend",
        "price": 35.50,
        "rating": 4.9,
        "duration": 22,
        "enrollments": 850
      },
      {
        "id": 3,
        "title": "Vue.js 3 Masterclass",
        "description": "The complete guide to the modern Vue ecosystem, from Composition API to state management with Pinia. Learn to build reactive, maintainable web applications with the latest Vue.js features and tools.",
        "image_url": "https://images.unsplash.com/photo-1498050108023-c5249f4df085?w=800",
        "category": "Web Dev",
        "price": 29.99,
        "rating": 4.7,
        "duration": 18,
        "enrollments": 2100
      },
      {
        "id": 4,
        "title": "React Native Essentials",
        "description": "Build cross-platform mobile apps with React Native. Cover fundamentals to advanced topics including navigation, state management, and deploying to app stores.",
        "image_url": "https://images.unsplash.com/photo-1555949963-aa79dcee981c?w=800",
        "category": "Mobile Dev",
        "price": 39.99,
        "rating": 4.6,
        "duration": 20,
        "enrollments": 1500
      },
      {
        "id": 5,
        "title": "Python Data Science",
        "description": "Master data analysis, visualization, and machine learning with Python. Using libraries like Pandas, NumPy, Matplotlib, and Scikit-learn to turn data into insights.",
        "image_url": "https://images.unsplash.com/photo-1526379095098-d400fd0bf935?w=800",
        "category": "Data Science",
        "price": 59.99,
        "rating": 4.9,
        "duration": 25,
        "enrollments": 3200
      },
      {
        "id": 6,
        "title": "Node.js Backend Development",
        "description": "Learn to build scalable backend services with Node.js, Express, and MongoDB. Covers REST APIs, authentication, and real-time features with Socket.io.",
        "image_url": "https://images.unsplash.com/photo-1627398242454-45a1465c2479?w=800",
        "category": "Backend",
        "price": 44.99,
        "rating": 4.7,
        "duration": 16,
        "enrollments": 1800
      },
      {
        "id": 7,
        "title": "Angular Advanced Concepts",
        "description": "Explore advanced Angular features including RxJS, NgRx for state management, performance optimization, and building enterprise-level applications.",
        "image_url": "https://images.unsplash.com/photo-1551288049-bebda4e38f71?w=800",
        "category": "Web Dev",
        "price": 42.99,
        "rating": 4.5,
        "duration": 21,
        "enrollments": 950
      },
      {
        "id": 8,
        "title": "iOS Development with Swift",
        "description": "Comprehensive guide to building iOS apps with Swift. From UI design with SwiftUI to advanced topics like Core Data and app store deployment.",
        "image_url": "https://images.unsplash.com/photo-1512941937669-90a1b58e7e9c?w=800",
        "category": "Mobile Dev",
        "price": 54.99,
        "rating": 4.8,
        "duration": 28,
        "enrollments": 1100
      }
    ];

    return mockData.map((json) => Course.fromJson(json)).toList();
  }
}