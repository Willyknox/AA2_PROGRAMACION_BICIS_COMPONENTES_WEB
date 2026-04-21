package com.bikeshop.dao;

import org.jdbi.v3.core.Handle;
import org.jdbi.v3.core.Jdbi;
import org.jdbi.v3.sqlobject.SqlObjectPlugin;

public class Database {

    public static Jdbi jdbi;
    public static Handle db;

    public static void connect() throws ClassNotFoundException {
        Class.forName("org.postgresql.Driver");
        jdbi = Jdbi.create("jdbc:postgresql://192.168.0.212:5432/bikeshop", "bikeshop", "610763");
        jdbi.installPlugin(new SqlObjectPlugin());
        db = jdbi.open();
    }

    public static void close() {
        if (db != null) {
            db.close();
        }
    }
}
