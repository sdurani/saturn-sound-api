package org.yearup.repository;

import jakarta.persistence.LockModeType;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Lock;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import org.yearup.models.CartItem;

import java.util.List;

@Repository
public interface ShoppingCartRepository extends JpaRepository<CartItem, Integer>
{
    List<CartItem> findByUserId(int userId);

    CartItem findByUserIdAndProductId(int userId, int productId);

    void deleteByUserId(int userId);

    // Cart lookup locks the rows until checkout finishes
    // So two requests can’t create separate orders from the same cart
    @Lock(LockModeType.PESSIMISTIC_WRITE)
    @Query("SELECT item FROM CartItem item WHERE item.userId = :userId")
    List<CartItem> findByUserIdForCheckout(@Param("userId") int userId);
}
