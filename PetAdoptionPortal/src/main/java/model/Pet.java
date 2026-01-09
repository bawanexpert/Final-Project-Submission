package model;

import java.sql.Timestamp;

public class Pet {
    private int petId;
    private String name;
    private String species;
    private String breed;
    private Integer age;
    private String gender;
    private String color;
    private String size;
    private Integer shelterId;
    private String description;
    private String medicalHistory;
    private String status;
    private Timestamp createdAt;
    
    // Additional fields for display (from joins)
    private String shelterName;
    
    // Constructors
    public Pet() {}
    
    public Pet(int petId, String name, String species, String breed) {
        this.petId = petId;
        this.name = name;
        this.species = species;
        this.breed = breed;
    }
    
    // Getters and Setters
    public int getPetId() {
        return petId;
    }
    
    public void setPetId(int petId) {
        this.petId = petId;
    }
    
    public String getName() {
        return name;
    }
    
    public void setName(String name) {
        this.name = name;
    }
    
    public String getSpecies() {
        return species;
    }
    
    public void setSpecies(String species) {
        this.species = species;
    }
    
    public String getBreed() {
        return breed;
    }
    
    public void setBreed(String breed) {
        this.breed = breed;
    }
    
    public Integer getAge() {
        return age;
    }
    
    public void setAge(Integer age) {
        this.age = age;
    }
    
    public String getGender() {
        return gender;
    }
    
    public void setGender(String gender) {
        this.gender = gender;
    }
    
    public String getColor() {
        return color;
    }
    
    public void setColor(String color) {
        this.color = color;
    }
    
    public String getSize() {
        return size;
    }
    
    public void setSize(String size) {
        this.size = size;
    }
    
    public Integer getShelterId() {
        return shelterId;
    }
    
    public void setShelterId(Integer shelterId) {
        this.shelterId = shelterId;
    }
    
    public String getDescription() {
        return description;
    }
    
    public void setDescription(String description) {
        this.description = description;
    }
    
    public String getMedicalHistory() {
        return medicalHistory;
    }
    
    public void setMedicalHistory(String medicalHistory) {
        this.medicalHistory = medicalHistory;
    }
    
    public String getStatus() {
        return status;
    }
    
    public void setStatus(String status) {
        this.status = status;
    }
    
    public Timestamp getCreatedAt() {
        return createdAt;
    }
    
    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }
    
    public String getShelterName() {
        return shelterName;
    }
    
    public void setShelterName(String shelterName) {
        this.shelterName = shelterName;
    }
    
}