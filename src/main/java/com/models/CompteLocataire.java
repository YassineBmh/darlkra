package com.models;

import jakarta.persistence.*;

import java.math.BigDecimal;

@Entity
@Table(name="comptesLocataires")
public class CompteLocataire {
    @Id
    @Column(name = "user_id")
    private int user_id;

    @OneToOne
    @MapsId
    @JoinColumn(name="user_id")
    private User user;

    @Column(nullable = false)
    private BigDecimal solde = BigDecimal.ZERO;


    public CompteLocataire() {

    }


    public CompteLocataire(User user, BigDecimal solde) {
        this.user = user;
        this.solde = solde;
    }

    public int getUser_id() {
        return user_id;
    }

    public void setUser_id(int user_id) {
        this.user_id = user_id;
    }

    public int getUserId() {
        return user_id;
    }

    public void setUserId(int userId) {
        this.user_id = userId;
    }

    public User getUser() {
        return user;
    }

    public void setUser(User user) {
        this.user = user;
    }

    public BigDecimal getSolde() {
        return solde;
    }

    public void setSolde(BigDecimal solde) {
        this.solde = solde;
    }

    public void crediter(BigDecimal montant) {
        if (montant != null && montant.compareTo(BigDecimal.ZERO) > 0) {
            this.solde = this.solde.add(montant);
        }
    }

    public void debiter(BigDecimal montant) {
        if (montant == null || montant.compareTo(BigDecimal.ZERO) <= 0) {
            throw new IllegalArgumentException("Le montant à débiter doit être positif.");
        }
        if (this.solde.compareTo(montant) < 0) {
            throw new IllegalStateException("Solde insuffisant pour effectuer cette opération.");
        }
        this.solde = this.solde.subtract(montant);
    }
}
