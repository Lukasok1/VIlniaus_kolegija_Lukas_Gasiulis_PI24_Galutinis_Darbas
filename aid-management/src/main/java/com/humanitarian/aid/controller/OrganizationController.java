package com.humanitarian.aid.controller;

import com.humanitarian.aid.model.Organization;
import com.humanitarian.aid.service.OrganizationService;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/organizations")
public class OrganizationController {
    private final OrganizationService service;
    public OrganizationController(OrganizationService s) { this.service = s; }

    @PostMapping
    public ResponseEntity<Organization> create(@RequestBody Organization o) {
        return new ResponseEntity<>(service.saveOrganization(o), HttpStatus.CREATED);
    }
}