package com.models;

import jakarta.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name="signals")
public class Signal{
    @EmbeddedId
    private SignalId signalId;

    @ManyToOne(fetch = FetchType.LAZY,optional = false)
    @MapsId("userId")
    @JoinColumn(name = "user_id",nullable = false)
    private User etudiant;

    @ManyToOne(fetch = FetchType.LAZY,optional = false)
    @MapsId("logementId")
    @JoinColumn(name = "logement_id",nullable = false)
    private Logement logement;

    @Column(nullable = false,length = 2000)
    private String description;

    @Column(nullable = false,updatable = false)
    private LocalDateTime date;

    @PrePersist
    public void onCreate(){
        if(date == null){
            date = LocalDateTime.now();
        }
    }

    public Signal() {
    }

    public Signal(User etudiant, Logement logement, String description){
        this.etudiant = etudiant;
        this.logement = logement;
        this.description = description;
    }
    public SignalId getSignalId() {
        return signalId;
    }
    public void setSignalId(SignalId signalId) {this.signalId= signalId;}

    public User getEtudiant() {
        return etudiant;
    }
    public void setEtudiant(User etudiant) {
        this.etudiant = etudiant;
    }

    public Logement getLogement() {
        return logement;
    }
    public void setLogement(Logement logement) {
        this.logement = logement;
    }

    public String getDescription() {
        return description;
    }
    public void setDescription(String description) {
        this.description = description;
    }

    public LocalDateTime getDate() {
        return date;
    }
    public void setDate(LocalDateTime date) {
        this.date = date;
    }

    public String getFormattedDate() {
        if (date == null) return "";
        return date.format(java.time.format.DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm"));
    }


}
