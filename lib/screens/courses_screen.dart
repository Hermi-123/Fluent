import 'package:flutter/material.dart';
import '../models/course_model.dart';
import '../utils/constants.dart';
import 'course_detail_screen.dart';

class CoursesScreen extends StatefulWidget {
  final List<Course> courses;

  const CoursesScreen({super.key, required this.courses});

  @override
  State<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends State<CoursesScreen> {
  List<Course> _filteredCourses = [];
  String _searchQuery = '';
  String _sortBy = 'none'; // 'none', 'price', 'duration', 'rating'

  @override
  void initState() {
    super.initState();
    _filteredCourses = widget.courses;
  }

  void _filterCourses(String query) {
    setState(() {
      _searchQuery = query;
      _applyFilters();
    });
  }

  void _sortCourses(String sortBy) {
    setState(() {
      _sortBy = sortBy;
      _applyFilters();
    });
  }

  void _applyFilters() {
    List<Course> filtered = widget.courses;
    
    if (_searchQuery.isNotEmpty) {
      filtered = filtered
          .where((course) =>
              course.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
              course.category.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();
    }

    switch (_sortBy) {
      case 'price':
        filtered.sort((a, b) => a.price.compareTo(b.price));
        break;
      case 'duration':
        filtered.sort((a, b) => a.duration.compareTo(b.duration));
        break;
      case 'rating':
        filtered.sort((a, b) => b.rating.compareTo(a.rating)); // descending
        break;
      default:
        // no sort
        break;
    }

    _filteredCourses = filtered;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'All Courses',
          style: AppTextStyles.appBarTitle,
        ),
        backgroundColor: AppColors.primary,
        elevation: 0,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: TextField(
              onChanged: _filterCourses,
              decoration: InputDecoration(
                hintText: 'Search courses...',
                prefixIcon: const Icon(Icons.search),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildSortButton('Price', 'price'),
                _buildSortButton('Duration', 'duration'),
                _buildSortButton('Rating', 'rating'),
              ],
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: AppSpacing.md,
                mainAxisSpacing: AppSpacing.md,
                childAspectRatio: 1.2,
              ),
              itemCount: _filteredCourses.length,
              itemBuilder: (context, index) {
                final course = _filteredCourses[index];
                return _buildCourseCard(context, course);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSortButton(String label, String sortBy) {
    final isSelected = _sortBy == sortBy;
    return ElevatedButton(
      onPressed: () => _sortCourses(isSelected ? 'none' : sortBy),
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected ? AppColors.primary : AppColors.surface,
        foregroundColor: isSelected ? Colors.white : AppColors.primary,
        side: BorderSide(color: AppColors.primary),
      ),
      child: Text(label),
    );
  }

  Widget _buildCourseCard(BuildContext context, Course course) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CourseDetailScreen(course: course),
          ),
        );
      },
      child: Card(
        margin: EdgeInsets.zero,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Hero(
                tag: 'course-image-${course.id}',
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    course.imageUrl,
                    width: double.infinity,
                    height: 120,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                course.title,
                style: AppTextStyles.bodyLarge.copyWith(
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                course.description.length > 60
                    ? '${course.description.substring(0, 60)}...'
                    : course.description,
                style: AppTextStyles.bodyMedium,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  Text(
                    '\$${course.price.toStringAsFixed(2)}',
                    style: AppTextStyles.price,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Text(
                    '${course.duration}h',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.textMuted,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Icon(Icons.star, size: 16, color: Colors.amber),
                  Text(
                    course.rating.toString(),
                    style: AppTextStyles.rating,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Text(
                    '${course.enrollments}',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.textMuted,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}