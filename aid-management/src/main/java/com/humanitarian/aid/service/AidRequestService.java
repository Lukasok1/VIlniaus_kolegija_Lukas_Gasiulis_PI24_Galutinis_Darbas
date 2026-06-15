package com.humanitarian.aid.service;

import com.humanitarian.aid.model.AidRequest;
import com.humanitarian.aid.repository.AidRequestRepository;
import org.springframework.stereotype.Service;

@Service
public class AidRequestService {

    private final AidRequestRepository aidRequestRepository;

    public AidRequestService(AidRequestRepository aidRequestRepository) {
        this.aidRequestRepository = aidRequestRepository;
    }

    public AidRequest saveAidRequest(AidRequest aidRequest) {
        return aidRequestRepository.save(aidRequest);
    }

    public AidRequest getAidRequestById(Long id) {
        return aidRequestRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Prašymas su ID " + id + " nerastas"));
    }
}