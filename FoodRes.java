
public abstract class FoodRes {

    private boolean delivered;

    public abstract void deliver();

    public abstract void cancelDelivery();

    public boolean isDelivered() {
        return delivered;
    }

    protected void setDelivered(boolean delivered) {
        this.delivered = delivered;
    }
}

