package com.humanitarian.aid.repository;

import com.humanitarian.aid.model.AidRequest;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface AidRequestRepository extends JpaRepository<AidRequest, Long> {
    List<AidRequest> findByDisasterEventId(Long disasterEventId);
}