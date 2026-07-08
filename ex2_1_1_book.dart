class Book {
  String title;
  String author;
  double price;
  Book(this.title, this.author, this.price);

  void showDetail() {
    print('ชื่อหนังสือ: $title');
    print('ผู้เขียน: $author');
    print('ราคา: $price บาท');
    print('----------------------');
  }
}

void main() {
  Book book1 = Book('Harry Potter and the Philosopher is Stone', 'J.K. Rowling', 399.0);
  Book book2 = Book('Harry Potter and the Prisoner of Azkaban', 'J.K. Rowling', 459.0);

  book1.showDetail();
  book2.showDetail();
}