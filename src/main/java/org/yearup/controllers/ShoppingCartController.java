package org.yearup.controllers;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;
import org.yearup.models.ShoppingCart;
import org.yearup.models.User;
import org.yearup.service.ShoppingCartService;
import org.yearup.service.UserService;

import java.security.Principal;
import java.util.Map;

@RestController
@RequestMapping("cart")
@CrossOrigin
public class ShoppingCartController
{
    private ShoppingCartService shoppingCartService;
    private UserService userService;

    public ShoppingCartController(ShoppingCartService shoppingCartService, UserService userService)
    {
        this.shoppingCartService = shoppingCartService;
        this.userService = userService;
    }

    @GetMapping
    @PreAuthorize("isAuthenticated()")
    public ShoppingCart getCart(Principal principal)
    {
        int userId = getCurrentUserId(principal);
        ShoppingCart cart = shoppingCartService.getByUserId(userId);

        return cart;
    }

    @PostMapping("products/{productId}")
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<ShoppingCart> addProduct(@PathVariable int productId, Principal principal)
    {
        int userId = getCurrentUserId(principal);
        ShoppingCart cart = shoppingCartService.addProduct(userId, productId);

        if (cart == null) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND);
        }

        return ResponseEntity.status(HttpStatus.CREATED).body(cart);
    }


    // add a PUT method to update an existing product in the cart - the url should be
    // https://localhost:8080/cart/products/15  (15 is the productId to be updated)
    // the BODY should be a ShoppingCartItem - quantity is the only value that will be updated; return the cart (200 OK)
    @PutMapping("products/{productId}")
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<ShoppingCart> updateProductQuantity(
            @PathVariable int productId, @RequestBody Map<String, Object> request,
            Principal principal)
    {
        int userId = getCurrentUserId(principal);
        Object requestedQuantity = request.get("quantity");

        if (!(requestedQuantity instanceof Integer quantity) || quantity <= 0) {
            throw new ResponseStatusException(
                    HttpStatus.BAD_REQUEST, "Quantity must be a positive integer");
        }

        ShoppingCart cart = shoppingCartService.updateQuantity(userId, productId, quantity);

        if (cart == null) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND);
        }

        return ResponseEntity.ok(cart);
    }

    @DeleteMapping("products/{productId}")
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<ShoppingCart> removeProduct(@PathVariable int productId, Principal principal)
    {
        int userId = getCurrentUserId(principal);
        ShoppingCart cart = shoppingCartService.removeProduct(userId, productId);

        if (cart == null) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND);
        }

        return ResponseEntity.ok(cart);
    }

    @DeleteMapping
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<ShoppingCart> clearCart(Principal principal)
    {
        int userId = getCurrentUserId(principal);
        ShoppingCart cart = shoppingCartService.clearCart(userId);

        return ResponseEntity.ok(cart);
    }

    // HELPER METHODS
    private int getCurrentUserId(Principal principal)
    {
        String userName = principal.getName();
        User user = userService.getByUserName(userName);

        if (user == null) {
            throw new ResponseStatusException(HttpStatus.UNAUTHORIZED);
        }

        return user.getId();
    }

}
