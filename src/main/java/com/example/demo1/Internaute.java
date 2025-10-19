package com.example.demo1;

import java.util.HashSet;

public class Internaute {
    private HashSet<String> names = new HashSet<>(); // Instance variable
    private String name;

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
        names.add(name);
    }

    public HashSet<String> getNames() { // Instance method
        return names;
    }

    public void setNames(HashSet<String> names) {
        this.names = names;
    }
}