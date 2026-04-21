package com.bikeshop.dao;

import com.bikeshop.dao.mapper.CustomerMapper;
import com.bikeshop.model.Customer;
import org.jdbi.v3.sqlobject.config.RegisterRowMapper;
import org.jdbi.v3.sqlobject.customizer.Bind;
import org.jdbi.v3.sqlobject.statement.SqlQuery;
import org.jdbi.v3.sqlobject.statement.SqlUpdate;

import java.util.List;

public interface CustomerDao {

    @SqlQuery("SELECT * FROM customers")
    @RegisterRowMapper(CustomerMapper.class)
    List<Customer> getAll();

    @SqlQuery("SELECT * FROM customers WHERE id = :id")
    @RegisterRowMapper(CustomerMapper.class)
    Customer getById(@Bind("id") int id);

    @SqlQuery("SELECT * FROM customers WHERE name LIKE '%' || :searchTerm || '%' OR email LIKE '%' || :searchTerm || '%'")
    @RegisterRowMapper(CustomerMapper.class)
    List<Customer> search(@Bind("searchTerm") String searchTerm);

    @SqlUpdate("INSERT INTO customers (national_id, name, email, loyalty_points, balance, is_member, registration_date) " +
            "VALUES (:nationalId, :name, :email, :loyaltyPoints, :balance, :member, CAST(:registrationDate AS DATE))")
    void add(@Bind("nationalId") String nationalId, @Bind("name") String name, @Bind("email") String email,
             @Bind("loyaltyPoints") int loyaltyPoints, @Bind("balance") float balance,
             @Bind("member") boolean member, @Bind("registrationDate") String registrationDate);

    @SqlUpdate("UPDATE customers SET national_id = :nationalId, name = :name, email = :email, " +
            "loyalty_points = :loyaltyPoints, balance = :balance, is_member = :member, registration_date = CAST(:registrationDate AS DATE) WHERE id = :id")
    void modify(@Bind("nationalId") String nationalId, @Bind("name") String name, @Bind("email") String email,
                @Bind("loyaltyPoints") int loyaltyPoints, @Bind("balance") float balance,
                @Bind("member") boolean member, @Bind("registrationDate") String registrationDate, @Bind("id") int id);

    @SqlUpdate("DELETE FROM customers WHERE id = :id")
    void delete(@Bind("id") int id);
}
