package com.bikeshop.dao.mapper;

import com.bikeshop.model.Customer;
import org.jdbi.v3.core.mapper.RowMapper;
import org.jdbi.v3.core.statement.StatementContext;

import java.sql.ResultSet;
import java.sql.SQLException;

public class CustomerMapper implements RowMapper<Customer> {
    @Override
    public Customer map(ResultSet rs, StatementContext ctx) throws SQLException {
        return new Customer(
                rs.getInt("id"),
                rs.getString("national_id"),
                rs.getString("name"),
                rs.getString("email"),
                rs.getInt("loyalty_points"),
                rs.getFloat("balance"),
                rs.getBoolean("is_member"),
                rs.getDate("registration_date") != null ? rs.getDate("registration_date").toLocalDate() : null
        );
    }
}
