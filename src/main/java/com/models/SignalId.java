package com.models;

import jakarta.persistence.Column;
import jakarta.persistence.Embeddable;

import java.io.Serializable;
import java.util.Objects;

@Embeddable
public class SignalId implements Serializable {
    @Column(name = "user_id")
    private int userId;
    @Column(name = "logement_id")
    private int logementId;

    public SignalId() {};
    public SignalId(int userId, int logementId) {
        this.userId = userId;
        this.logementId = logementId;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public int getLogementId() {
        return logementId;
    }

    public void setLogementId(int logementId) {
        this.logementId = logementId;
    }

    @Override
    public  boolean equals(Object obj){
        if(this == obj ) return true;
        if(!(obj instanceof SignalId))return false;

        SignalId that = (SignalId) obj;
        return userId == that.userId
                && logementId == that.logementId;
    }

    @Override
    public int hashCode(){
        return Objects.hash(userId,logementId);
    }
}
