Week 1 Market Stall Helper
1. What the Program Does and How to Run It

The Market Stall Helper is a Dart program that helps a fish seller named Ekai calculate the price of tilapia.

The program:

Displays the market stall details.
Calculates the price of fish depending on kilograms purchased.
Gives customers a 10% discount when they buy 10 kg or more.
Displays a price list from 1 kg to 12 kg.
Calculates daily sales and gives market advice.
Calculates how many weeks Ekai needs to save for a solar panel.

To run the program, open the terminal inside the project folder and type:

bash
dart run market_stall_helper.dart

2. How Variables and Types Are Used

The program uses different Dart data types.

String: Used to store text, such as the owner's name and town.
int: Used to store whole numbers, such as kilograms, prices and savings.
const: Used for values that do not change, such as pricePerKg, solarPanelCost and weeklySavings.

Example:

dart
const int pricePerKg = 250;
int kgSold = 14;
String town = 'Kalokol';

3. How Conditionals Are Used

The program uses if, else if and else statements to make decisions.

applyDiscount()

The applyDiscount(int total, int kg) function checks the number of kilograms purchased.

If the customer buys 10 kg or more, the program gives a 10% discount. Otherwise, the customer pays the normal price.

marketAdvice()

The marketAdvice(int total) function checks the total sales.

KES 3,000 or more returns "Great day!"
KES 1,500 or more returns "Fair day."
Below KES 1,500 returns "Slow day. Try the evening crowd."
4. How Loops Are Used

The program uses two types of loops.

For Loop

The for loop displays prices from 1 kg to 12 kg. It calculates the total price and applies the discount where necessary.

While Loop

The while loop calculates how many weeks Ekai needs to save enough money to buy a solar panel costing KES 12,000.

He saves KES 1,500 every week.

The program stops when his savings reach the target.

5. How Functions Are Used

The program uses the following functions:

printStallCard(owner, stall, town, phone) – Displays the stall details. It uses named parameters, with phone having a default value of "Not available". It does not return a value.
calculateTotal(int kg, int pricePerKg) – Multiplies kilograms by the price per kilogram and returns the total price as an integer.
applyDiscount(int total, int kg) – Applies a 10% discount when the customer buys at least 10 kg. Returns the final price as an integer.
marketAdvice(int total) – Checks sales and returns appropriate market advice as a String.
main() – Runs the whole program and brings all the functions together. It does not return a value.
6. How I Changed the Program for a Stall in My Community

I plan to customize the program using a real stall in my community.

My changes will include:

Changing the stall owner's name.
Changing the product being sold.
Using the actual selling price in my market.
Updating the town and stall details.

My local market example: [Write your real stall name, product, town and price here.]

7. Challenges I Met and How I Resolved Them

One challenge was understanding how to calculate the 10% discount correctly.

I solved this by using multiplication and integer division (~/) to calculate the discounted price in whole shillings.

Another challenge was understanding how the while loop works. I solved this by increasing the savings after every week until the solar panel target was reached.

I also learned how to use functions to avoid repeating calculations in my program.

Conclusion

This assignment helped me understand Dart variables, data types, operators, conditional statements, loops and functions.

I can now use these programming concepts to solve simple problems in a real market business.