
public class people {

    public static void main(String[] args) {

        biryani b = new biryani();

        b.deliver();
        System.out.println("Biryani delivered: " + b.isDelivered());

        b.cancelDelivery();
        System.out.println("Biryani delivered: " + b.isDelivered());

        pizza p = new pizza();

        p.deliver();
        System.out.println("Pizza delivered: " + p.isDelivered());

        p.cancelDelivery();
        System.out.println("Pizza delivered: " + p.isDelivered());
    }
}

