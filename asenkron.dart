
// 1. Basit Future ve then kullanımı
void futureExample() {
	Future.delayed(Duration(seconds: 1), () => "Gecikmeli veri").then((value) {
		print("Future tamamlandı: $value");
	});
}

// 2. async/await ile Future
Future<void> asyncAwaitExample() async {
	print("Bekleniyor...");
	String data = await Future.delayed(Duration(seconds: 2), () => "Async/Await ile veri");
	print("Gelen veri: $data");
}

// 3. Future.wait ile birden fazla Future'ı beklemek
Future<void> futureWaitExample() async {
	List<Future<String>> futures = [
		Future.delayed(Duration(seconds: 1), () => "Birinci"),
		Future.delayed(Duration(seconds: 2), () => "İkinci"),
		Future.delayed(Duration(seconds: 1), () => "Üçüncü"),
	];
	List<String> results = await Future.wait(futures);
	print("Tüm Future'lar tamamlandı: $results");
}

// 4. Stream ile veri akışı
Stream<int> numberStream() async* {
	for (int i = 1; i <= 3; i++) {
		await Future.delayed(Duration(seconds: 1));
		yield i;
	}
}

Future<void> streamExample() async {
	await for (int value in numberStream()) {
		print("Stream'den gelen: $value");
	}
}

// 5. Future ile hata yakalama
void futureErrorExample() {
		Future.delayed(Duration(seconds: 1), () => throw Exception("Bir hata oluştu!")).catchError((e) {
			print("Future hatası yakalandı: $e");
			return null;
		});
}

// Ana fonksiyon: örnek çağrılar
void main() async {
	print("--- Future ve then ---");
	futureExample();

	print("\n--- async/await ---");
	await asyncAwaitExample();

	print("\n--- Future.wait ---");
	await futureWaitExample();

	print("\n--- Stream ---");
	await streamExample().then( (onValue) {
    print("Stream tamamlandı.");
  });

	print("\n--- Future ile hata yakalama ---");
	futureErrorExample();

	print("\n--- Future ile hata yakalama ---");
	await Future.delayed(Duration(seconds: 3), () => "Birinci");
	print("\n--- Future ile hata yakalama ---");

}
