package org.yearup.controllers;

import org.springframework.http.HttpStatus;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;
import org.yearup.models.Profile;
import org.yearup.models.User;
import org.yearup.service.ProfileService;
import org.yearup.service.UserService;

import java.security.Principal;

@RestController
@RequestMapping("profile")
@CrossOrigin
public class ProfileController {
    private final ProfileService profileService;
    private final UserService userService;

    public ProfileController(ProfileService profileService, UserService userService) {
        this.profileService = profileService;
        this.userService = userService;
    }

    @GetMapping
    @PreAuthorize("isAuthenticated()")
    public Profile getProfile(Principal principal)
    {
        int userId = getCurrentUserId(principal);
        Profile profile = profileService.getByUserId(userId);

        return profile;
    }

    @PutMapping
    @PreAuthorize("isAuthenticated()")
    public Profile updateProfile(@RequestBody Profile changes, Principal principal)
    {
        int userId = getCurrentUserId(principal);
        Profile profile = profileService.update(userId, changes);

        if (profile == null) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND);
        }

        return profile;
    }

    // HELPER METHODS
    private int getCurrentUserId(Principal principal)
    {
        String userName = principal.getName();
        User user = userService.getByUserName(userName);

        if (user == null) {
            throw new ResponseStatusException(HttpStatus.UNAUTHORIZED);
        }

        return user.getId();
    }
}
