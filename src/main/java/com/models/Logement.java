package com.models;

import com.enums.Genre;
import com.enums.StatusLog;
import com.enums.TypeLog;
import jakarta.persistence.*;

import java.util.Date;
import java.util.List;
import java.util.ArrayList;

@Entity
@Table(name="logements")
public class Logement{
    @Id
    @GeneratedValue(strategy= GenerationType.IDENTITY)
    private int id;

    private String titre;

    @Convert(converter = com.configs.TypeLogConverter.class)
    @Column(nullable = false)
    private TypeLog typeLog;

    private Double prix;
    private String region;

    @Convert(converter = com.configs.GenreConverter.class)
    private Genre genre;

    private String description;
    private Date expiration;
    private Date publication;

    @Convert(converter = com.configs.StatusLogConverter.class)
    private StatusLog statusLog;

    @ManyToOne( fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "user_id",nullable = false)
    private User user;

    @OneToMany(mappedBy = "logement", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<Image> images = new ArrayList<>();


    public Logement(TypeLog typeLog, Double prix, String region, Genre genre, String description, Date expiration, Date publication, StatusLog statusLog, User user) {
        this.typeLog = typeLog;
        this.prix = prix;
        this.region = region;
        this.genre = genre;
        this.description = description;
        this.expiration = expiration;
        this.publication = publication;
        this.statusLog = statusLog;
        this.user = user;
    }
    public Logement() {}

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public Double getPrix() {
        return prix;
    }

    public void setPrix(Double prix) {
        this.prix = prix;
    }

    public TypeLog getTypeLog() {
        return typeLog;
    }

    public void setTypeLog(TypeLog typeLog) {
        this.typeLog = typeLog;
    }

    public String getRegion() {
        return region;
    }

    public void setRegion(String region) {
        this.region = region;
    }

    public Genre getGenre() {
        return genre;
    }

    public void setGenre(Genre genre) {
        this.genre = genre;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }


    public Date getExpiration() {
        return expiration;
    }

    public void setExpiration(Date expiration) {
        this.expiration = expiration;
    }

    public Date getPublication() {
        return publication;
    }

    public void setPublication(Date publication) {
        this.publication = publication;
    }

    public StatusLog getStatusLog() {
        return statusLog;
    }

    public void setStatusLog(StatusLog statusLog) {
        this.statusLog = statusLog;
    }

    public User getUser() {
        return user;
    }

    public void setUser(User user) {
        this.user = user;
    }

    public List<Image> getImages(){
        return images;
    }

    public void setImages(List<Image> images){
        this.images.clear();
        if(images!=null){
            for(Image image:images){
                addImage(image);
            }

        }
    }

    public void addImage(Image image){
        images.add(image);
        image.setLogement(this);
    }

    public void removeImage(Image image){
        images.remove(image);
        image.setLogement(null);
    }

    public String getTitre() {
        if (titre != null && !titre.isBlank()) {
            return titre;
        }
        return (typeLog != null ? typeLog.name() : "Logement") + " à " + (region != null ? region : "");
    }

    public void setTitre(String titre) {
        this.titre = titre;
    }

    public Double getFraisPublication() {
        if (prix == null) return 0.0;
        return prix * 0.10;
    }

    public boolean isExpired() {
        return expiration != null && expiration.before(new Date());
    }

    public String getFirstImage() {
        if (images != null && !images.isEmpty()) {
            return images.get(0).getImage();
        }
        return "default-room.jpg";
    }


}
