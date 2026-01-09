package model;

import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class PetDAO {
    
    // Get total number of pets
    public int getTotalPetsCount() {
        String sql = "SELECT COUNT(*) FROM pets";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    // Get available pets count
    public int getAvailablePetsCount() {
        String sql = "SELECT COUNT(*) FROM pets WHERE status = 'Available'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    // Get adopted pets count
    public int getAdoptedPetsCount() {
        String sql = "SELECT COUNT(*) FROM pets WHERE status = 'Adopted'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    // Get pending adoptions count
    public int getPendingAdoptionsCount() {
        String sql = "SELECT COUNT(*) FROM adoptions WHERE status IN ('Pending', 'Under_Review')";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
    // Get all pets
    public List<Pet> getAllPets() {
        List<Pet> pets = new ArrayList<>();
        String sql = "SELECT p.*, s.name as shelter_name FROM pets p " +
                     "LEFT JOIN shelters s ON p.shelter_id = s.shelter_id " +
                     "ORDER BY p.created_at DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            while (rs.next()) {
                Pet pet = new Pet();
                pet.setPetId(rs.getInt("pet_id"));
                pet.setName(rs.getString("name"));
                pet.setSpecies(rs.getString("species"));
                pet.setBreed(rs.getString("breed"));
                pet.setAge(rs.getInt("age"));
                pet.setGender(rs.getString("gender"));
                pet.setColor(rs.getString("color"));
                pet.setSize(rs.getString("size"));
                pet.setShelterId(rs.getInt("shelter_id"));
                pet.setDescription(rs.getString("description"));
                pet.setMedicalHistory(rs.getString("medical_history"));
                pet.setStatus(rs.getString("status"));
                pet.setCreatedAt(rs.getTimestamp("created_at"));
                pet.setShelterName(rs.getString("shelter_name"));
                pets.add(pet);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return pets;
    }
    
    // Get pet by ID
    public Pet getPetById(int petId) {
        String sql = "SELECT p.*, s.name as shelter_name FROM pets p " +
                     "LEFT JOIN shelters s ON p.shelter_id = s.shelter_id " +
                     "WHERE p.pet_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, petId);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                Pet pet = new Pet();
                pet.setPetId(rs.getInt("pet_id"));
                pet.setName(rs.getString("name"));
                pet.setSpecies(rs.getString("species"));
                pet.setBreed(rs.getString("breed"));
                pet.setAge(rs.getInt("age"));
                pet.setGender(rs.getString("gender"));
                pet.setColor(rs.getString("color"));
                pet.setSize(rs.getString("size"));
                pet.setShelterId(rs.getInt("shelter_id"));
                pet.setDescription(rs.getString("description"));
                pet.setMedicalHistory(rs.getString("medical_history"));
                pet.setStatus(rs.getString("status"));
                pet.setCreatedAt(rs.getTimestamp("created_at"));
                pet.setShelterName(rs.getString("shelter_name"));
                return pet;
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    // Create new pet
    public boolean createPet(Pet pet) {
        String sql = "INSERT INTO pets (name, species, breed, age, gender, color, size, " +
                     "shelter_id, description, medical_history, status) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, pet.getName());
            pstmt.setString(2, pet.getSpecies());
            pstmt.setString(3, pet.getBreed());
            pstmt.setObject(4, pet.getAge());
            pstmt.setString(5, pet.getGender());
            pstmt.setString(6, pet.getColor());
            pstmt.setString(7, pet.getSize());
            pstmt.setObject(8, pet.getShelterId());
            pstmt.setString(9, pet.getDescription());
            pstmt.setString(10, pet.getMedicalHistory());
            pstmt.setString(11, pet.getStatus());
            
            int rows = pstmt.executeUpdate();
            return rows > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Update pet
    public boolean updatePet(Pet pet) {
        String sql = "UPDATE pets SET name = ?, species = ?, breed = ?, age = ?, " +
                     "gender = ?, color = ?, size = ?, shelter_id = ?, " +
                     "description = ?, medical_history = ?, status = ? " +
                     "WHERE pet_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, pet.getName());
            pstmt.setString(2, pet.getSpecies());
            pstmt.setString(3, pet.getBreed());
            pstmt.setObject(4, pet.getAge());
            pstmt.setString(5, pet.getGender());
            pstmt.setString(6, pet.getColor());
            pstmt.setString(7, pet.getSize());
            pstmt.setObject(8, pet.getShelterId());
            pstmt.setString(9, pet.getDescription());
            pstmt.setString(10, pet.getMedicalHistory());
            pstmt.setString(11, pet.getStatus());
            pstmt.setInt(12, pet.getPetId());
            
            int rows = pstmt.executeUpdate();
            return rows > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Delete pet
    public boolean deletePet(int petId) {
        String sql = "DELETE FROM pets WHERE pet_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, petId);
            int rows = pstmt.executeUpdate();
            return rows > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Get all shelters (for dropdown in forms)
    public List<Map<String, Object>> getAllShelters() {
        List<Map<String, Object>> shelters = new ArrayList<>();
        String sql = "SELECT shelter_id, name FROM shelters ORDER BY name";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            
            while (rs.next()) {
                Map<String, Object> shelter = new HashMap<>();
                shelter.put("id", rs.getInt("shelter_id"));
                shelter.put("name", rs.getString("name"));
                shelters.add(shelter);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return shelters;
    }
}