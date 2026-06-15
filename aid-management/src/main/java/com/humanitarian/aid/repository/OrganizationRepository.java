package com.humanitarian.aid.repository;
import com.humanitarian.aid.model.Organization;
import org.springframework.data.jpa.repository.JpaRepository;
public interface OrganizationRepository extends JpaRepository<Organization, Long> {}