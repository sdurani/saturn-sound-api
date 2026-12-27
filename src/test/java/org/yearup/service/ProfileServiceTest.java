package org.yearup.service;

import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.yearup.models.Profile;
import org.yearup.repository.ProfileRepository;

import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.when;
import static org.mockito.Mockito.any;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.verify;

@ExtendWith(MockitoExtension.class)
class ProfileServiceTest
{
    @Mock
    private ProfileRepository profileRepository;

    @InjectMocks
    private ProfileService profileService;

    @Test
    void getByUserId_whenProfileExists_shouldReturnTheUsersProfile()
    {
        // arrange
        int userId = 3;
        Profile expected = new Profile();
        expected.setUserId(userId);
        expected.setFirstName("George");
        when(profileRepository.findById(userId)).thenReturn(Optional.of(expected));

        // act
        Profile actual = profileService.getByUserId(userId);

        // assert
        assertEquals(expected, actual);
    }

    @Test
    void getByUserId_whenProfileIsMissing_shouldReturnNull()
    {
        // arrange
        int userId = 99;
        when(profileRepository.findById(userId)).thenReturn(Optional.empty());

        // act
        Profile actual = profileService.getByUserId(userId);

        // assert
        assertNull(actual);
    }

    @Test
    void update_whenProfileExists_shouldSaveEditableFieldsAndKeepTheUserId()
    {
        // arrange
        int userId = 3;
        Profile existing = new Profile();
        existing.setUserId(userId);

        Profile changes = new Profile(99, "Test", "User", "555-123-4567",
                "testuser@example.com", "123 Test Street", "Test City", "TX", "12345");

        when(profileRepository.findById(userId)).thenReturn(Optional.of(existing));
        when(profileRepository.save(existing)).thenReturn(existing);

        // act
        Profile actual = profileService.update(userId, changes);

        // assert
        verify(profileRepository).save(existing);
        assertEquals(userId, actual.getUserId());
        assertEquals(changes.getFirstName(), actual.getFirstName());
        assertEquals(changes.getLastName(), actual.getLastName());
        assertEquals(changes.getPhone(), actual.getPhone());
        assertEquals(changes.getEmail(), actual.getEmail());
        assertEquals(changes.getAddress(), actual.getAddress());
        assertEquals(changes.getCity(), actual.getCity());
        assertEquals(changes.getState(), actual.getState());
        assertEquals(changes.getZip(), actual.getZip());
    }

    @Test
    void update_whenProfileIsMissing_shouldSkipSave()
    {
        // arrange
        int userId = 99;
        Profile changes = new Profile();
        when(profileRepository.findById(userId)).thenReturn(Optional.empty());

        // act
        Profile actual = profileService.update(userId, changes);

        // assert
        assertNull(actual);
        verify(profileRepository, never()).save(any(Profile.class));
    }
}