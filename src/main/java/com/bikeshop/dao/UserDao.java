package com.bikeshop.dao;

import org.jdbi.v3.sqlobject.customizer.Bind;
import org.jdbi.v3.sqlobject.statement.SqlQuery;

public interface UserDao {

    @SqlQuery("SELECT role FROM users WHERE username = :username AND password = :password")
    String loginUser(@Bind("username") String username, @Bind("password") String password);
}
