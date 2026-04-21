package com.bikeshop.dao.mapper;

import com.bikeshop.model.Component;
import org.jdbi.v3.core.mapper.RowMapper;
import org.jdbi.v3.core.statement.StatementContext;

import java.sql.ResultSet;
import java.sql.SQLException;

public class ComponentMapper implements RowMapper<Component> {
    @Override
    public Component map(ResultSet rs, StatementContext ctx) throws SQLException {
        return new Component(
                rs.getInt("id"),
                rs.getString("reference"),
                rs.getString("name"),
                rs.getString("category"),
                rs.getBoolean("compatible_shimano"),
                rs.getFloat("weight_grams"),
                rs.getDate("entry_date") != null ? rs.getDate("entry_date").toLocalDate() : null,
                rs.getFloat("price")
        );
    }
}
