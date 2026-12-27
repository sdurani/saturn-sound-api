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
}