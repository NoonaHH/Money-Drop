class CategorySummary {
  final String title;
  final String imagePath;
  final double amount;

  const CategorySummary({
    required this.title,
    required this.imagePath,
    required this.amount,
  });
}

List<CategorySummary> categoryData = [
  const CategorySummary(
    title: 'Food',
    imagePath: 'assets/images/food.png',
    amount: 1000,
  ),
  const CategorySummary(
    title: 'Transit',
    imagePath: 'assets/images/transit.png',
    amount: 300,
  ),
  const CategorySummary(
    title: 'Shopping',
    imagePath: 'assets/images/shopping.png',
    amount: 545,
  ),
  const CategorySummary(
    title: 'Other',
    imagePath: 'assets/images/other.png',
    amount: 500,
  ),
];
