package com.bikeshop.model;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class Component {
    private int id;
    private String reference;
    private String name;
    private String category;
    private boolean compatibleShimano;
    private float weightGrams;
    private LocalDate entryDate;
    private float price;
}
