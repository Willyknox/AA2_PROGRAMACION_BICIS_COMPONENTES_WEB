package com.bikeshop.model;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class Bike {
    private int id;
    private String model;
    private String brand;
    private int tireInches;
    private float price;
    private boolean ebike;
    private LocalDate launchDate;
    private String image;
    private String description;
}
