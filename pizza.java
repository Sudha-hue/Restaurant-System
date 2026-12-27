
public class pizza extends FoodRes {

    @Override
    public void deliver() {
        setDelivered(true);
        System.out.println("Pizza is delivered");
    }

    @Override
    public void cancelDelivery() {
        setDelivered(false);
        System.out.println("Pizza delivery cancelled");
    }
}
