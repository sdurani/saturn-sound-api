package org.yearup.models;

import com.fasterxml.jackson.annotation.JsonIgnore;
import jakarta.persistence.*;

// Models one song on a vinyl record or CD
@Entity
@Table(name = "album_tracks")
public class AlbumTrack
{
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "album_track_id")
    private int albumTrackId;

    @JsonIgnore
    @Column(name = "product_id", nullable = false)
    private int productId;

    @Column(name = "track_number", nullable = false)
    private int trackNumber;

    @Column(name = "title", nullable = false, length = 200)
    private String title;

    @Column(name = "duration_seconds", nullable = false)
    private int durationSeconds;

    // A link to a 30-second clip, or null when there isn't one
    @Column(name = "preview_url", length = 500)
    private String previewUrl;

    // Empty constructor
    public AlbumTrack()
    {
    }

    // Constructor
    public AlbumTrack(int productId, int trackNumber, String title,
                      int durationSeconds, String previewUrl)
    {
        this.productId = productId;
        this.trackNumber = trackNumber;
        this.title = title;
        this.durationSeconds = durationSeconds;
        this.previewUrl = previewUrl;
    }

    // Getters
    public int getAlbumTrackId()
    {
        return albumTrackId;
    }

    public int getProductId()
    {
        return productId;
    }

    public int getTrackNumber()
    {
        return trackNumber;
    }

    public String getTitle()
    {
        return title;
    }

    public int getDurationSeconds()
    {
        return durationSeconds;
    }

    public String getPreviewUrl()
    {
        return previewUrl;
    }
}