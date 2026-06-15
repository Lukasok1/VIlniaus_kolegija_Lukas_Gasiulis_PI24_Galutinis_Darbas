package com.humanitarian.aid.model;

import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import java.util.ArrayList;
import java.util.List;
import com.fasterxml.jackson.annotation.JsonIgnore;

@Entity
@Table(name = "countries")
public class Country {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @NotBlank(message = "Šalies pavadinimas privalomas")
    @Column(nullable = false, unique = true)
    private String name;

    @NotBlank(message = "ISO kodas privalomas")
    @Size(min = 2, max = 2, message = "ISO kodas turi būti iš 2 raidžių")
    @Column(nullable = false, length = 2)
    private String isoCode;

    @OneToMany(mappedBy = "country", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    @JsonIgnore
    private List<DisasterEvent> disasterEvents = new ArrayList<>();

    public Country() {}

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getIsoCode() { return isoCode; }
    public void setIsoCode(String isoCode) { this.isoCode = isoCode; }
    public List<DisasterEvent> getDisasterEvents() { return disasterEvents; }
    public void setDisasterEvents(List<DisasterEvent> disasterEvents) { this.disasterEvents = disasterEvents; }
}