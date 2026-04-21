package com.bikeshop.dao;

import com.bikeshop.dao.mapper.OrderMapper;
import com.bikeshop.model.Order;
import org.jdbi.v3.sqlobject.config.RegisterRowMapper;
import org.jdbi.v3.sqlobject.customizer.Bind;
import org.jdbi.v3.sqlobject.statement.SqlQuery;
import org.jdbi.v3.sqlobject.statement.SqlUpdate;

import java.util.List;

public interface OrderDao {

    @SqlQuery("SELECT * FROM orders")
    @RegisterRowMapper(OrderMapper.class)
    List<Order> getAll();

    @SqlQuery("SELECT * FROM orders WHERE id = :id")
    @RegisterRowMapper(OrderMapper.class)
    Order getById(@Bind("id") int id);
    
    @SqlQuery("SELECT o.* FROM orders o JOIN customers c ON o.customer_id = c.id WHERE c.name LIKE '%' || :searchTerm || '%' OR o.status LIKE '%' || :searchTerm || '%'")
    @RegisterRowMapper(OrderMapper.class)
    List<Order> search(@Bind("searchTerm") String searchTerm);

    @SqlUpdate("INSERT INTO orders (customer_id, bike_id, order_date, total_amount, status, is_paid) " +
            "VALUES (:customerId, :bikeId, CAST(:orderDate AS DATE), :totalAmount, :status, :paid)")
    void add(@Bind("customerId") int customerId, @Bind("bikeId") int bikeId, @Bind("orderDate") String orderDate,
             @Bind("totalAmount") float totalAmount, @Bind("status") String status, @Bind("paid") boolean paid);
             
    @SqlUpdate("UPDATE orders SET customer_id = :customerId, bike_id = :bikeId, order_date = CAST(:orderDate AS DATE), " +
            "total_amount = :totalAmount, status = :status, is_paid = :paid WHERE id = :id")
    void modify(@Bind("customerId") int customerId, @Bind("bikeId") int bikeId, @Bind("orderDate") String orderDate,
             @Bind("totalAmount") float totalAmount, @Bind("status") String status, @Bind("paid") boolean paid, @Bind("id") int id);

    @SqlUpdate("DELETE FROM orders WHERE id = :id")
    void delete(@Bind("id") int id);
}
