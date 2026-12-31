package org.yearup.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import org.yearup.models.AlbumTrack;

import java.util.List;

@Repository
public interface AlbumTrackRepository extends JpaRepository<AlbumTrack, Integer>
{
    // One album's songs, in the order they play
    List<AlbumTrack> findByProductIdOrderByTrackNumber(int productId);
}
