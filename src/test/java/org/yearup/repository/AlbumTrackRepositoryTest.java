package org.yearup.repository;

import jakarta.persistence.EntityManager;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.data.jpa.test.autoconfigure.DataJpaTest;
import org.yearup.models.AlbumTrack;

import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

@DataJpaTest
class AlbumTrackRepositoryTest
{
    @Autowired
    private AlbumTrackRepository albumTrackRepository;

    @Autowired
    private EntityManager entityManager;

    @Test
    void findByProductIdOrderByTrackNumber_shouldReturnOnlyThatAlbumsSongsInOrder()
    {
        // arrange
        int productId = 1;
        int otherProductId = 2;
        // Saved out of order on purpose
        albumTrackRepository.save(new AlbumTrack(productId, 2, "Something", 182, null));
        albumTrackRepository.save(new AlbumTrack(otherProductId, 1, "Fire", 210, null));
        albumTrackRepository.save(new AlbumTrack(productId, 1, "Come Together", 259,
                "https://example.com/preview.m4a"));
        albumTrackRepository.flush();
        entityManager.clear();

        // act
        List<AlbumTrack> actual = albumTrackRepository.findByProductIdOrderByTrackNumber(productId);

        // assert
        assertEquals(2, actual.size());

        AlbumTrack first = actual.get(0);
        assertEquals(1, first.getTrackNumber());
        assertEquals("Come Together", first.getTitle());
        assertEquals(259, first.getDurationSeconds());
        assertEquals("https://example.com/preview.m4a", first.getPreviewUrl());

        AlbumTrack second = actual.get(1);
        assertEquals(2, second.getTrackNumber());
        assertEquals("Something", second.getTitle());
        assertNull(second.getPreviewUrl());
    }

    @Test
    void findByProductIdOrderByTrackNumber_whenProductHasNoSongs_shouldReturnAnEmptyList()
    {
        // arrange
        int accessoryId = 3;
        albumTrackRepository.saveAndFlush(new AlbumTrack(1, 1, "Come Together", 259, null));

        // act
        List<AlbumTrack> actual = albumTrackRepository.findByProductIdOrderByTrackNumber(accessoryId);

        // assert
        assertTrue(actual.isEmpty());
    }
}
