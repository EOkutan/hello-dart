
// 1. Değişkenler ve Veri Tipleri
void variablesAndTypes() {
	int number = 10;
	double pi = 3.14;
	String name = "Dart";
	bool isActive = true;
	dynamic anything = "Her şey olabilir";
	print("int: $number, double: $pi, String: $name, bool: $isActive, dynamic: $anything");
}

// 2. Operatörler
void operators() {
	int a = 5, b = 2;
	print("Toplama: "+(a+b).toString());
	print("Çıkarma: "+(a-b).toString());
	print("Çarpma: "+(a*b).toString());
	print("Bölme: "+(a/b).toString());
	print("Mod: "+(a%b).toString());
	print("Karşılaştırma: ${a > b}");
	print("Mantıksal: ${(a > 0) && (b > 0)}");
}

// 3. Kontrol Yapıları
void controlStructures() {
	int x = 7;
	if (x > 5) {
		print("x 5'ten büyük");
	} else {
		print("x 5 veya daha küçük");
	}

	for (int i = 0; i < 3; i++) {
		print("for döngüsü: $i");
	}

	int y = 0;
	while (y < 2) {
		print("while döngüsü: $y");
		y++;
	}

	int z = 0;
	do {
		print("do-while döngüsü: $z");
		z++;
	} while (z < 1);
}

// 4. Fonksiyonlar
int sum(int a, int b) => a + b;
void printMessage([String msg = "Merhaba!"]) => print(msg);

// 5. Koleksiyonlar (List, Set, Map)
void collections() {
	List<dynamic> numbers = [1, "2", 3];
	Set<String> fruits = {"elma", "armut", "muz"};
	Map<String, int> scores = {"Ali": 90, "Veli": 85};
	print("List: $numbers");
	print("Set: $fruits");
	print("Map: $scores");
  Car car = Car("Toyota", 2020);
  car.showInfo();
}

// 6. Sınıflar ve Nesneler
class Car {
	String brand;
	int year;
	Car(this.brand, this.year);
	void showInfo() => print("$brand - $year");
}

// 7. Kalıtım (Inheritance)
class Animal {
	void speak() => print("Bir hayvan ses çıkardı.");
}
class Dog extends Animal {
	@override
	void speak() => print("Hav hav!");
}

// 8. Arayüzler (Interfaces) ve Soyut Sınıflar
abstract class Shape {
	double area();
}
class Square implements Shape {
	double side;
	Square(this.side);
	@override
	double area() => side * side;
}

// 9. Hata Yönetimi (Exception Handling)
void exceptionHandling() {
	try {
		int result = 10 ~/ 0;
		print(result);
	} catch (e) {
		print("Hata yakalandı: $e");
	} finally {
		print("Burası her zaman çalışır.");
	}
}

// 10. Async/Await ve Future
Future<void> asyncExample() async {
	print("Bekleniyor...");
	await Future.delayed(Duration(seconds: 1));
	print("1 saniye geçti!");
}

// 11. Lambda (Anonim Fonksiyonlar)
void lambdaExample() {
	var list = [1, 2, 3];
	list.forEach((item) => print("Eleman: $item"));
}

// 12. Null Safety
void nullSafety() {
	String? maybeNull;
	print(maybeNull);
}

// 13. Enum
enum Color { red, green, blue }
void enumExample() {
	Color c = Color.green;
	print("Seçilen renk: $c");
}

// 14. Generics
T genericIdentity<T>(T value) => value;

// 15. Main fonksiyonu ve örnek çağrılar
void main() async {
	print("--- Değişkenler ve Tipler ---");
	variablesAndTypes();

	print("\n--- Operatörler ---");
	operators();

	print("\n--- Kontrol Yapıları ---");
	controlStructures();

	print("\n--- Fonksiyonlar ---");
	print("Toplam: "+sum(3, 4).toString());
	printMessage();
	printMessage("Fonksiyon parametreli çağrıldı.");

	print("\n--- Koleksiyonlar ---");
	collections();

	print("\n--- Sınıflar ve Nesneler ---");
	Car car = Car("Toyota", 2020);
	car.showInfo();

	print("\n--- Kalıtım ---");
	Dog dog = Dog();
	dog.speak();

	print("\n--- Arayüzler ve Soyut Sınıflar ---");
	Square square = Square(5);
	print("Karenin alanı: "+square.area().toString());

	print("\n--- Hata Yönetimi ---");
	exceptionHandling();

	print("\n--- Async/Await ---");
	await asyncExample();

	print("\n--- Lambda (Anonim Fonksiyonlar) ---");
	lambdaExample();

	print("\n--- Null Safety ---");
	nullSafety();

	print("\n--- Enum ---");
	enumExample();

	print("\n--- Generics ---");
	print(genericIdentity<String>("Generic fonksiyon örneği"));

  dynamic a = "55";
  a = 5;
  a = true;
}
