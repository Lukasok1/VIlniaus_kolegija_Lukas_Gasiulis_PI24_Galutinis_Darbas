package com.humanitarian.aid.repository;
import com.humanitarian.aid.model.Volunteer;
import org.springframework.data.jpa.repository.JpaRepository;
public interface VolunteerRepository extends JpaRepository<Volunteer, Long> {}