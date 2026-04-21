package com.bikeshop.model;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class Order {
    private int id;
    private int customerId;
    private int bikeId;
    private LocalDate orderDate;
    private float totalAmount;
    private String status;
    private boolean paid;

    private Customer customer;
    private Bike bike;
}
