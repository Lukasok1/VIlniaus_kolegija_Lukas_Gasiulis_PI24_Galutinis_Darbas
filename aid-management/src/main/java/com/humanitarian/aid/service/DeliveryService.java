package com.humanitarian.aid.service;

import com.humanitarian.aid.model.Delivery;
import com.humanitarian.aid.model.DeliveryStatus;
import com.humanitarian.aid.repository.DeliveryRepository;
import org.springframework.stereotype.Service;
import java.time.LocalDateTime;

@Service
public class DeliveryService {

    private final DeliveryRepository deliveryRepository;

    public DeliveryService(DeliveryRepository deliveryRepository) {
        this.deliveryRepository = deliveryRepository;
    }

    public Delivery saveDelivery(Delivery delivery) {
        return deliveryRepository.save(delivery);
    }

    public Delivery changeStatus(Long id, DeliveryStatus newStatus) {
        Delivery delivery = deliveryRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Pristatymas su ID " + id + " nerastas"));

        delivery.setStatus(newStatus);
        delivery.setUpdatedTime(LocalDateTime.now());
        return deliveryRepository.save(delivery);
    }
}