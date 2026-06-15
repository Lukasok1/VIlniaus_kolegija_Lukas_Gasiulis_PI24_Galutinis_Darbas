package com.humanitarian.aid.service;
import com.humanitarian.aid.model.*;
import com.humanitarian.aid.repository.*;
import org.springframework.stereotype.Service;

@Service
public class OrganizationService {
    private final OrganizationRepository or;
    public OrganizationService(OrganizationRepository or) { this.or = or; }
    public Organization saveOrganization(Organization o) { return or.save(o); }
}