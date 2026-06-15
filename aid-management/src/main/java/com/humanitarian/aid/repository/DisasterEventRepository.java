package com.humanitarian.aid.repository;

import com.humanitarian.aid.model.DisasterEvent;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface DisasterEventRepository extends JpaRepository<DisasterEvent, Long> {
}