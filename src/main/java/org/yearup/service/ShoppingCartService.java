package org.yearup.service;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.yearup.models.CartItem;
import org.yearup.models.Product;
import org.yearup.models.ShoppingCart;
import org.yearup.models.ShoppingCartItem;
import org.yearup.repository.ShoppingCartRepository;

import java.util.List;

@Service
public class ShoppingCartService
{
    // a shopping cart is built from cart rows plus a product lookup for each row
    private final ShoppingCartRepository shoppingCartRepository;
    private final ProductService productService;

    public ShoppingCartService(ShoppingCartRepository shoppingCartRepository, ProductService productService)
    {
        this.shoppingCartRepository = shoppingCartRepository;
        this.productService = productService;
    }

    // PREVIOUS METHOD BEFORE CHECKOUT FEATURE
//    public ShoppingCart getByUserId(int userId)
//    {
//        // load the user's cart rows
//        ShoppingCart cart = new ShoppingCart();
//        List<CartItem> cartRows = shoppingCartRepository.findByUserId(userId);
//
//        // look up each product and build the ShoppingCart
//        for (CartItem row : cartRows)
//        {
//            Product product = productService.getById(row.getProductId());
//
//            ShoppingCartItem item = new ShoppingCartItem();
//            item.setProduct(product);
//            item.setQuantity(row.getQuantity());
//            cart.add(item);
//        }
//
//        return cart;
//    }

    public ShoppingCart getByUserId(int userId)
    {
        List<CartItem> cartRows = shoppingCartRepository.findByUserId(userId);
        return buildCart(cartRows);
    }

    public ShoppingCart getForCheckout(int userId)
    {
        List<CartItem> cartRows = shoppingCartRepository.findByUserIdForCheckout(userId);
        return buildCart(cartRows);
    }

    private ShoppingCart buildCart(List<CartItem> cartRows)
    {
        ShoppingCart cart = new ShoppingCart();

        for (CartItem row : cartRows)
        {
            Product product = productService.getById(row.getProductId());

            ShoppingCartItem item = new ShoppingCartItem();
            item.setProduct(product);
            item.setQuantity(row.getQuantity());
            cart.add(item);
        }

        return cart;
    }

    @Transactional
    public ShoppingCart addProduct(int userId, int productId)
    {
        if (productService.getById(productId) == null) {
            return null;
        }

        CartItem row = shoppingCartRepository.findByUserIdAndProductId(userId, productId);

        if (row == null) {
            row = new CartItem();
            row.setUserId(userId);
            row.setProductId(productId);
            row.setQuantity(1);
        }
        else {
            row.setQuantity(row.getQuantity() + 1);
        }

        shoppingCartRepository.save(row);
        return getByUserId(userId);
    }

    @Transactional
    public ShoppingCart clearCart(int userId)
    {
        shoppingCartRepository.deleteByUserId(userId);
        return new ShoppingCart();
    }

    @Transactional
    public ShoppingCart removeProduct(int userId, int productId)
    {
        CartItem row = shoppingCartRepository.findByUserIdAndProductId(userId, productId);

        if (row == null) {
            return null;
        }

        shoppingCartRepository.delete(row);
        return getByUserId(userId);
    }

    @Transactional
    public ShoppingCart updateQuantity(int userId, int productId, int quantity)
    {
        CartItem row = shoppingCartRepository.findByUserIdAndProductId(userId, productId);

        if (row == null) {
            return null;
        }

        row.setQuantity(quantity);
        shoppingCartRepository.save(row);

        return getByUserId(userId);
    }
}
