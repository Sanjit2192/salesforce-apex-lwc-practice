public class StripeProcessor Implements PaymentProcessor
{
    public void processPayment(Decimal amount)
    {
        System.debug('Processing $' + amount + ' through Stripe API.');
    }
}