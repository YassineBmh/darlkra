package com.models;

import com.enums.Role;
import com.enums.Genre;
import com.enums.StatusUser;
import jakarta.persistence.*;

@Entity
@Table(name = "users")
public class User{
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;
    @Column(nullable = false)
    private String nom;
    private int age;
    @Column(unique = true, nullable = false)
    private String email;
    @Column(nullable = false)
    private String telephone;
    @Column(nullable = false)
    private String motDePasse;

    @Convert(converter = com.configs.RoleConverter.class)
    @Column(nullable = false)
    private Role role;

    @Convert(converter = com.configs.StatusUserConverter.class)
    @Column(nullable = false)
    private StatusUser statusUser;

    @Convert(converter = com.configs.GenreConverter.class)
    @Column(nullable = false)
    private Genre genre;

    public User(String nom,int age, String email, String telephone, String motDePasse, Role role, StatusUser statusUser, Genre genre) {
        this.nom = nom;
        this.age = age;
        this.email = email;
        this.telephone = telephone;
        this.motDePasse = motDePasse;
        this.role = role;
        this.statusUser = statusUser;
        this.genre = genre;
    }

    public User() {
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getAge() {
        return age;
    }

    public void setAge(int age) {
        this.age = age;
    }

    public String getNom() {
        return nom;
    }

    public void setNom(String nom) {
        this.nom = nom;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getTelephone() {
        return telephone;
    }

    public void setTelephone(String telephone) {
        this.telephone = telephone;
    }

    public String getMotDePasse() {
        return motDePasse;
    }

    public void setMotDePasse(String motDePasse) {
        this.motDePasse = motDePasse;
    }

    // Alias pour compatibilité
    public String getmotDePasse() {
        return getMotDePasse();
    }

    public void setmotDePasse(String motDePasse) {
        setMotDePasse(motDePasse);
    }

    public Role getRole() {
        return role;
    }

    public void setRole(Role role) {
        this.role = role;
    }

    public StatusUser getStatusUser() {
        return statusUser;
    }

    public void setStatusUser(StatusUser statusUser) {
        this.statusUser = statusUser;
    }

    public Genre getGenre() {
        return genre;
    }

    public void setGenre(Genre genre) {
        this.genre = genre;
    }
}
