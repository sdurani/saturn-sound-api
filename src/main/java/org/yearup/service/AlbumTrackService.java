package org.yearup.service;

import org.springframework.stereotype.Service;
import org.yearup.models.AlbumTrack;
import org.yearup.repository.AlbumTrackRepository;

import java.util.List;

@Service
public class AlbumTrackService
{
    private final AlbumTrackRepository albumTrackRepository;

    public AlbumTrackService(AlbumTrackRepository albumTrackRepository)
    {
        this.albumTrackRepository = albumTrackRepository;
    }

    // The list is empty for products without songs, like accessories
    public List<AlbumTrack> getByProductId(int productId)
    {
        return albumTrackRepository.findByProductIdOrderByTrackNumber(productId);
    }
}