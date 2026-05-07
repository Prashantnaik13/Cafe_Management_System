using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Cafe_Website
{
    public static class CartHelper
    {
        public static List<CartItem> GetCart()
        {
            if (HttpContext.Current.Session["Cart"] == null)
                HttpContext.Current.Session["Cart"] = new List<CartItem>();

            return (List<CartItem>)HttpContext.Current.Session["Cart"];
        }

        public static void AddToCart(CartItem item)
        {
            var cart = GetCart();
            var existing = cart.FirstOrDefault(x => x.ProductId == item.ProductId);

            if (existing != null)
                existing.Quantity += item.Quantity;
            else
                cart.Add(item);
        }

        public static int GetCartCount() =>
            GetCart().Sum(x => x.Quantity);

        public static decimal GetCartTotal() =>
            GetCart().Sum(x => x.Total);

        public static void ClearCart()
        {
            HttpContext.Current.Session["Cart"] = new List<CartItem>();
        }
    }
}
