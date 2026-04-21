package com.bikeshop.model;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class Customer {
    private int id;
    private String nationalId;
    private String name;
    private String email;
    private int loyaltyPoints;
    private float balance;
    private boolean member;
    private LocalDate registrationDate;
}
