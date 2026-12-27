

public class biryani extends FoodRes {

    @Override
    public void deliver() {
        setDelivered(true);
        System.out.println("Biryani is delivered");
    }

    @Override
    public void cancelDelivery() {
        setDelivered(false);
        System.out.println("Biryani delivery cancelled");
    }
}
