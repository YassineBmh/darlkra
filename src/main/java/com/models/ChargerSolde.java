package com.models;

import com.enums.StatusRecharge;
import jakarta.persistence.*;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Entity
@Table(name="chargerSoldes")
public class ChargerSolde {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    private String imageTransaction;

    @Column(nullable = false)
    private BigDecimal montant;

    private String nomComplet;

    private java.time.LocalDate dateVirement;

    @Convert(converter = com.configs.StatusRechargeConverter.class)
    @Column(nullable = false)
    private StatusRecharge statusRecharge = StatusRecharge.ENCOURS;

    @ManyToOne(fetch = FetchType.LAZY,optional = false)
    @JoinColumn(name = "locataire_id",nullable = false)
    private CompteLocataire compteLocataire;

    @Column(nullable = false,updatable = false)
    private LocalDateTime createdAt;

    @PrePersist
    public void onCreate(){
        createdAt = LocalDateTime.now();
        if(statusRecharge == null){
            statusRecharge = StatusRecharge.ENCOURS;
        }
    }


    public ChargerSolde() {
    }

    public ChargerSolde(String imageTransaction, BigDecimal montant, String nomComplet, StatusRecharge statusRecharge, CompteLocataire compteLocataire) {
        this.imageTransaction = imageTransaction;
        this.montant = montant;
        this.nomComplet = nomComplet;
        this.statusRecharge = statusRecharge;
        this.compteLocataire = compteLocataire;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public BigDecimal getMontant() {
        return montant;
    }

    public void setMontant(BigDecimal montant) {
        this.montant = montant;
    }

    public String getImageTransaction() {
        return imageTransaction;
    }

    public void setImageTransaction(String imageTransaction) {
        this.imageTransaction = imageTransaction;
    }

    public String getNom() {
        return nomComplet;
    }

    public void setNom(String nom) {
        this.nomComplet = nom;
    }

    public String getNomComplet() {
        return nomComplet;
    }

    public void setNomComplet(String nomComplet) {
        this.nomComplet = nomComplet;
    }

    public String getNomPorteur() {
        return nomComplet;
    }

    public void setNomPorteur(String nomPorteur) {
        this.nomComplet = nomPorteur;
    }

    public java.time.LocalDate getDateVirement() {
        return dateVirement;
    }

    public void setDateVirement(java.time.LocalDate dateVirement) {
        this.dateVirement = dateVirement;
    }

    public StatusRecharge getStatusRecharge() {
        return statusRecharge;
    }

    public void setStatusRecharge(StatusRecharge statusRecharge) {
        this.statusRecharge = statusRecharge;
    }

    public CompteLocataire getCompteLocataire(){
        return compteLocataire;
    }
    public void setCompteLocataire(CompteLocataire compteLocataire){
        this.compteLocataire = compteLocataire;
    }

    public LocalDateTime getCreatedAt(){
        return createdAt;
    }
    public void setCreatedAt(LocalDateTime createdAt){
        this.createdAt = createdAt;
    }

    public String getFormattedCreatedAt() {
        if (createdAt == null) return "";
        return createdAt.format(java.time.format.DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm"));
    }
}
