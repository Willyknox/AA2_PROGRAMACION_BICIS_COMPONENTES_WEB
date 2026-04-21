package com.bikeshop.dao.mapper;

import com.bikeshop.model.Order;
import org.jdbi.v3.core.mapper.RowMapper;
import org.jdbi.v3.core.statement.StatementContext;

import java.sql.ResultSet;
import java.sql.SQLException;

public class OrderMapper implements RowMapper<Order> {
    @Override
    public Order map(ResultSet rs, StatementContext ctx) throws SQLException {
        return new Order(
                rs.getInt("id"),
                rs.getInt("customer_id"),
                rs.getInt("bike_id"),
                rs.getDate("order_date") != null ? rs.getDate("order_date").toLocalDate() : null,
                rs.getFloat("total_amount"),
                rs.getString("status"),
                rs.getBoolean("is_paid"),
                null,
                null
        );
    }
}
