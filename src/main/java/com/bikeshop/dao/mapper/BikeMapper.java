package com.bikeshop.dao.mapper;

import com.bikeshop.model.Bike;
import org.jdbi.v3.core.mapper.RowMapper;
import org.jdbi.v3.core.statement.StatementContext;

import java.sql.ResultSet;
import java.sql.SQLException;

public class BikeMapper implements RowMapper<Bike> {
    @Override
    public Bike map(ResultSet rs, StatementContext ctx) throws SQLException {
        return new Bike(
                rs.getInt("id"),
                rs.getString("model"),
                rs.getString("brand"),
                rs.getInt("tire_inches"),
                rs.getFloat("price"),
                rs.getBoolean("is_ebike"),
                rs.getDate("launch_date") != null ? rs.getDate("launch_date").toLocalDate() : null,
                rs.getString("image"),
                rs.getString("description")
        );
    }
}
