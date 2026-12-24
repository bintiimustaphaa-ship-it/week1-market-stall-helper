void main() {
  const int pricePerKg = 250;
  const String defaultPhone = 'Not available';

  // 1. Stall card
  printStallCard(
    owner: 'Ekai',
    stall: 'Tilapia Stall',
    town: 'Kalokol',
    phone: defaultPhone,
  );

  // 2 & 3. Sample customer checks (7 kg and 10 kg)
  int sevenKgTotal = calculateTotal(7, pricePerKg);
  int sevenKgFinal = applyDiscount(sevenKgTotal, 7);
  print('7 kg: KES $sevenKgFinal');

  int tenKgTotal = calculateTotal(10, pricePerKg);
  int tenKgFinal = applyDiscount(tenKgTotal, 10);
  print('10 kg (before discount: KES $tenKgTotal): KES $tenKgFinal');

  // 4. Price list from 1 kg to 12 kg
  print('\n--- Price List (1 kg to 12 kg) ---');
  for (int kg = 1; kg <= 12; kg++) {
    int total = calculateTotal(kg, pricePerKg);
    int finalPrice = applyDiscount(total, kg);
    print('$kg kg: KES $finalPrice');
  }

  // 5. Today's sales (14 kg)
  int todayKg = 14;
  int todayTotal = calculateTotal(todayKg, pricePerKg);
  int todayFinal = applyDiscount(todayTotal, todayKg);
  String advice = marketAdvice(todayFinal);
  print('\nToday\'s sales ($todayKg kg): KES $todayFinal');
  print('Market advice: $advice');

  // 6. Saving for a solar panel
  const int solarPanelCost = 12000;
  const int weeklySavings = 1500;
  int saved = 0;
  int weeks = 0;

  while (saved < solarPanelCost) {
    saved += weeklySavings;
    weeks++;
  }

  print('\nSolar panel savings: $weeks weeks to reach KES $solarPanelCost');
}

void printStallCard({
  required String owner,
  required String stall,
  required String town,
  String phone = 'Not available',
}) {
  print('==============================');
  print('Stall: $stall');
  print('Owner: $owner');
  print('Town:  $town');
  print('Phone: $phone');
  print('==============================');
}

int calculateTotal(int kg, int pricePerKg) {
  return kg * pricePerKg;
}

int applyDiscount(int total, int kg) {
  if (kg >= 10) {
    return (total * 90) ~/ 100;
  }
  return total;
}

String marketAdvice(int total) {
  if (total >= 3000) {
    return 'Great day!';
  } else if (total >= 1500) {
    return 'Fair day.';
  } else {
    return 'Slow day. Try the evening crowd.';
  }
}
