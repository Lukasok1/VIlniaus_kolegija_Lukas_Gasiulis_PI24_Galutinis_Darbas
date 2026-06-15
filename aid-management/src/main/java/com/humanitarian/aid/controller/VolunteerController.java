package com.humanitarian.aid.controller;

import com.humanitarian.aid.model.Volunteer;
import com.humanitarian.aid.service.VolunteerService;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/volunteers")
public class VolunteerController {
    private final VolunteerService service;
    public VolunteerController(VolunteerService s) { this.service = s; }

    @PostMapping
    public ResponseEntity<Volunteer> create(@RequestBody Volunteer v) {
        return new ResponseEntity<>(service.saveVolunteer(v), HttpStatus.CREATED);
    }
}