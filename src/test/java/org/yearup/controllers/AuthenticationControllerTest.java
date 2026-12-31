package org.yearup.controllers;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.http.HttpStatus;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.web.server.ResponseStatusException;
import org.yearup.models.authentication.RegisterUserDto;
import org.yearup.security.jwt.TokenProvider;
import org.yearup.service.ProfileService;
import org.yearup.service.UserService;

@ExtendWith(MockitoExtension.class)
class AuthenticationControllerTest
{
    @Mock
    private TokenProvider tokenProvider;

    @Mock
    private AuthenticationManager authenticationManager;

    @Mock
    private UserService userService;

    @Mock
    private ProfileService profileService;

    @InjectMocks
    private AuthenticationController controller;

    @Test
    void register_whenPasswordsDoNotMatch_shouldStopBeforeSaving()
    {
        // arrange
        RegisterUserDto newUser = new RegisterUserDto();
        newUser.setUsername("listener");
        newUser.setPassword("password");
        newUser.setConfirmPassword("passwrod");
        newUser.setRole("USER");

        // act
        ResponseStatusException exception = assertThrows(
                ResponseStatusException.class, () -> controller.register(newUser));

        // assert
        assertEquals(HttpStatus.BAD_REQUEST, exception.getStatusCode());
        verifyNoInteractions(userService, profileService);
    }
}
