package com.models;

import jakarta.persistence.*;

@Entity
@Table(name="participations")
public class Participation {
    @EmbeddedId
    private ParticipationId participationId;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @MapsId("sessionId")
    @JoinColumn(name = "session_id", nullable = false)
    private SessionCollocation sessionCollocation;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @MapsId("userId")
    @JoinColumn(name = "user_id", nullable = false)
    private User etudiant;

    public Participation() {
    }
    public Participation(SessionCollocation sessionCollocation,User etudiant){
        this.sessionCollocation = sessionCollocation;
        this.etudiant = etudiant;
    }

    public ParticipationId getParticipationId() {
        return participationId;
    }
    public void setParticipationId(ParticipationId participationId) {
        this.participationId = participationId;
    }

    public SessionCollocation getSessionCollocation(){return sessionCollocation;}
    public void setSessionCollocation(SessionCollocation sessionCollocation){ this.sessionCollocation=sessionCollocation;}

    public User getEtudiant(){return etudiant;}
    public void setEtudiant(User etudiant){this.etudiant=etudiant;}


}
