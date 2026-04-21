package com.bikeshop.dao;

import com.bikeshop.dao.mapper.ComponentMapper;
import com.bikeshop.model.Component;
import org.jdbi.v3.sqlobject.config.RegisterRowMapper;
import org.jdbi.v3.sqlobject.customizer.Bind;
import org.jdbi.v3.sqlobject.statement.SqlQuery;
import org.jdbi.v3.sqlobject.statement.SqlUpdate;

import java.util.List;

public interface ComponentDao {

    @SqlQuery("SELECT * FROM components")
    @RegisterRowMapper(ComponentMapper.class)
    List<Component> getAll();

    @SqlQuery("SELECT * FROM components WHERE id = :id")
    @RegisterRowMapper(ComponentMapper.class)
    Component getById(@Bind("id") int id);

    @SqlQuery("SELECT * FROM components WHERE name LIKE '%' || :searchTerm || '%' OR category LIKE '%' || :searchTerm || '%'")
    @RegisterRowMapper(ComponentMapper.class)
    List<Component> search(@Bind("searchTerm") String searchTerm);

    @SqlUpdate("INSERT INTO components (reference, name, category, compatible_shimano, weight_grams, entry_date, price) " +
            "VALUES (:reference, :name, :category, :compatibleShimano, :weightGrams, CAST(:entryDate AS DATE), :price)")
    void add(@Bind("reference") String reference, @Bind("name") String name, @Bind("category") String category,
             @Bind("compatibleShimano") boolean compatibleShimano, @Bind("weightGrams") float weightGrams,
             @Bind("entryDate") String entryDate, @Bind("price") float price);

    @SqlUpdate("UPDATE components SET reference = :reference, name = :name, category = :category, " +
            "compatible_shimano = :compatibleShimano, weight_grams = :weightGrams, entry_date = CAST(:entryDate AS DATE), price = :price WHERE id = :id")
    void modify(@Bind("reference") String reference, @Bind("name") String name, @Bind("category") String category,
                @Bind("compatibleShimano") boolean compatibleShimano, @Bind("weightGrams") float weightGrams,
                @Bind("entryDate") String entryDate, @Bind("price") float price, @Bind("id") int id);

    @SqlUpdate("DELETE FROM components WHERE id = :id")
    void delete(@Bind("id") int id);
}
