package com.bikeshop.dao;

import com.bikeshop.dao.mapper.BikeMapper;
import com.bikeshop.model.Bike;
import org.jdbi.v3.sqlobject.config.RegisterRowMapper;
import org.jdbi.v3.sqlobject.customizer.Bind;
import org.jdbi.v3.sqlobject.statement.SqlQuery;
import org.jdbi.v3.sqlobject.statement.SqlUpdate;

import java.util.List;

public interface BikeDao {

    @SqlQuery("SELECT * FROM bikes")
    @RegisterRowMapper(BikeMapper.class)
    List<Bike> getAll();

    @SqlQuery("SELECT * FROM bikes WHERE id = :id")
    @RegisterRowMapper(BikeMapper.class)
    Bike getById(@Bind("id") int id);

    @SqlQuery("SELECT * FROM bikes WHERE brand LIKE '%' || :searchTerm || '%' OR model LIKE '%' || :searchTerm || '%'")
    @RegisterRowMapper(BikeMapper.class)
    List<Bike> search(@Bind("searchTerm") String searchTerm);

    @SqlUpdate("INSERT INTO bikes (model, brand, tire_inches, price, is_ebike, launch_date, image, description) " +
            "VALUES (:model, :brand, :tireInches, :price, :ebike, CAST(:launchDate AS DATE), :image, :description)")
    void add(@Bind("model") String model, @Bind("brand") String brand, @Bind("tireInches") int tireInches,
             @Bind("price") float price, @Bind("ebike") boolean ebike, @Bind("launchDate") String launchDate,
             @Bind("image") String image, @Bind("description") String description);

    @SqlUpdate("UPDATE bikes SET model = :model, brand = :brand, tire_inches = :tireInches, price = :price, " +
            "is_ebike = :ebike, launch_date = CAST(:launchDate AS DATE), image = :image, description = :description WHERE id = :id")
    void modify(@Bind("model") String model, @Bind("brand") String brand, @Bind("tireInches") int tireInches,
                @Bind("price") float price, @Bind("ebike") boolean ebike, @Bind("launchDate") String launchDate,
                @Bind("image") String image, @Bind("description") String description, @Bind("id") int id);

    @SqlUpdate("DELETE FROM bikes WHERE id = :id")
    void delete(@Bind("id") int id);
}
