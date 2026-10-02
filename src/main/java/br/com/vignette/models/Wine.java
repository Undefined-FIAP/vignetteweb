package br.com.vignette.models;

import java.math.BigDecimal;

public class Wine {
    private final long id;
    private final String name;
    private final String description;
    private final String grape;
    private final int vintage;
    private final BigDecimal price;
    private final String imageUrl;
    private final String tags;

    public Wine(long id, String name, String description, String grape, int vintage,
                BigDecimal price, String imageUrl, String tags) {
        this.id = id;
        this.name = name;
        this.description = description;
        this.grape = grape;
        this.vintage = vintage;
        this.price = price;
        this.imageUrl = imageUrl;
        this.tags = tags;
    }

    public long getId() {
        return id;
    }

    public String getName() {
        return name;
    }

    public String getDescription() {
        return description;
    }

    public String getGrape() {
        return grape;
    }

    public int getVintage() {
        return vintage;
    }

    public BigDecimal getPrice() {
        return price;
    }

    public String getImageUrl() {
        return imageUrl;
    }

    public String getTags() {
        return tags;
    }
}
