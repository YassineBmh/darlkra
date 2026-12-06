package com.models;

import com.enums.Genre;
import jakarta.persistence.*;

import java.util.List;
import java.util.ArrayList;
import java.math.BigDecimal;

@Entity
@Table(name="sessionCollocations")
public class SessionCollocation  {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    private int capacite;
    @Convert(converter = com.configs.GenreConverter.class)
    private Genre genre;

    @Column(name = "prix_par_etd", precision = 12, scale = 2)
    private BigDecimal prixParEtudiant;

    private String description;
    private java.util.Date createdAt = new java.util.Date();


    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name="log_id",nullable = false)
    private Logement logement;

    @ManyToOne(fetch = FetchType.LAZY,optional = false)
    @JoinColumn(name="prop_id", nullable = false)
    private User proprietaire;

    @OneToMany(mappedBy = "sessionCollocation", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<Participation> participations = new ArrayList<>();

    public SessionCollocation() {
    }


    public SessionCollocation(int capacite, Genre genre, BigDecimal prixParEtudiant, Logement logement, User proprietaire) {
        this.capacite = capacite;
        this.genre = genre;
        this.prixParEtudiant = prixParEtudiant;
        this.logement = logement;
        this.proprietaire = proprietaire;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getCapacite() {
        return capacite;
    }

    public void setCapacite(int capacite) {
        this.capacite = capacite;
    }

    public Genre getGenre() {
        return genre;
    }
    public void setGenre(Genre genre) {
        this.genre = genre;
    }

    public BigDecimal getPrixParEtudiant() {
        return prixParEtudiant;
    }

    public void setPrixParEtudiant(BigDecimal prixParEtudiant) {
        this.prixParEtudiant = prixParEtudiant;
    }

    public void setPrix_par_etd(BigDecimal prixParEtudiant) {
        this.prixParEtudiant = prixParEtudiant;
    }

    public Logement getLogement() {
        return logement;
    }
    public void setLogement(Logement logement) {
        this.logement = logement;
    }

    public User getProprietaire() {
        return proprietaire;
    }
    public void setProprietaire(User proprietaire) {
        this.proprietaire = proprietaire;
    }

    public List<Participation> getParticipations(){
        return participations;
    }

    public void setParticipations(List<Participation> participations){
        this.participations.clear();
        if(participations!=null){
            for(Participation participation:participations){
                addParticipation(participation);
            }
        }
    }

    public void addParticipation(Participation participation){
        participations.add(participation);
        participation.setSessionCollocation(this);
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public java.util.Date getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(java.util.Date createdAt) {
        this.createdAt = createdAt;
    }

    public int getNbParticipants() {
        return participations != null ? participations.size() : 0;
    }

    public int getPlacesRestantes() {
        return Math.max(0, capacite - getNbParticipants());
    }

    public boolean isFull() {
        return getPlacesRestantes() <= 0;
    }

    public boolean isParticipant(int userId) {
        if (participations == null) return false;
        for (Participation p : participations) {
            if (p.getEtudiant() != null && p.getEtudiant().getId() == userId) {
                return true;
            }
        }
        return false;
    }
}
