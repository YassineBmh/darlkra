package com.models;
import jakarta.persistence.Column;
import jakarta.persistence.Embeddable;

import java.io.Serializable;
import java.util.Objects;

@Embeddable
public class ParticipationId implements Serializable {
    @Column(name = "session_id")
    private int sessionId;
    @Column(name = "user_id")
    private int userId;

    public ParticipationId() {
    }

    public ParticipationId(int session_id, int user_id) {
        this.sessionId = session_id;
        this.userId = user_id;
    }

    public int getSessionId() {
        return sessionId;
    }

    public void setSessionId(int session_id) {
        this.sessionId = session_id;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int user_id) {
        this.userId = user_id;
    }

    @Override
    public boolean equals(Object obj){
        if(this == obj) return true;

        if(!(obj instanceof ParticipationId)) return false;
        ParticipationId that = (ParticipationId) obj;

        return sessionId == that.sessionId && userId== that.userId;

    }

    @Override
    public int hashCode(){
        return Objects.hash(sessionId, userId);
    }
}
