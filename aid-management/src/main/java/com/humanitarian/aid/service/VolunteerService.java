package com.humanitarian.aid.service;
import com.humanitarian.aid.model.*;
import com.humanitarian.aid.repository.*;
import org.springframework.stereotype.Service;

@Service
public class VolunteerService {
    private final VolunteerRepository vr;
    public VolunteerService(VolunteerRepository vr) { this.vr = vr; }
    public Volunteer saveVolunteer(Volunteer v) { return vr.save(v); }
}