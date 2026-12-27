public class Main {

    static double calculateBill(double price, int quantity) {
        return price * quantity;
    }

    static void displayMenu() {
        System.out.println("===== RESTAURANT MENU =====");
        System.out.println("101. Biryani  - Rs.180");
        System.out.println("102. Pizza    - Rs.250");
        System.out.println("103. Burger   - Rs.120");
        System.out.println("104. Fried Rice - Rs.150");
        System.out.println("105. Sandwich - Rs.100");
    }

    public static void main(String[] args) {

        String customerName = "Sudha";

        int[] foodIds = {101, 102, 103, 104, 105};
        String[] foodNames = {
            "Biryani", "Pizza", "Burger",
            "Fried Rice", "Sandwich"
        };

        double[] prices = {180, 250, 120, 150, 100};

        int[] quantities = {2, 1, 1, 0, 0};

        double totalBill = 0;

        System.out.println("================================");
        System.out.println("   RESTAURANT MANAGEMENT SYSTEM");
        System.out.println("================================");

        System.out.println("Customer Name: " + customerName);

        displayMenu();

        System.out.println("\n===== ORDER DETAILS =====");

        for (int i = 0; i < foodNames.length; i++) {

            if (quantities[i] > 0) {

                double itemTotal =
                    calculateBill(prices[i], quantities[i]);

                totalBill += itemTotal;

                System.out.println(
                    foodNames[i] +
                    " | Quantity: " + quantities[i] +
                    " | Price: Rs." + prices[i] +
                    " | Total: Rs." + itemTotal
                );
            }
        }

        System.out.println("\n===== FINAL BILL =====");
        System.out.println("Customer: " + customerName);
        System.out.println("Total Amount: Rs." + totalBill);

        String deliveryStatus = "Delivered";

        System.out.println("Delivery Status: " + deliveryStatus);

        System.out.println("================================");
        System.out.println("Thank you for ordering!");
        System.out.println("================================");
    }
}
