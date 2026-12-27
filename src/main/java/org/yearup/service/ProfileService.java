package org.yearup.service;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.yearup.models.Profile;
import org.yearup.repository.ProfileRepository;

@Service
public class ProfileService
{
    private final ProfileRepository profileRepository;

    public ProfileService(ProfileRepository profileRepository)
    {
        this.profileRepository = profileRepository;
    }

    public Profile create(Profile profile)
    {
        return profileRepository.save(profile);
    }

    public Profile getByUserId(int userId)
    {
        return profileRepository.findById(userId).orElse(null);
    }

    @Transactional
    public Profile update(int userId, Profile changes)
    {
        Profile existing = getByUserId(userId);

        if (existing == null) {
            return null;
        }

        existing.setFirstName(changes.getFirstName());
        existing.setLastName(changes.getLastName());
        existing.setPhone(changes.getPhone());
        existing.setEmail(changes.getEmail());
        existing.setAddress(changes.getAddress());
        existing.setCity(changes.getCity());
        existing.setState(changes.getState());
        existing.setZip(changes.getZip());

        return profileRepository.save(existing);
    }
}
