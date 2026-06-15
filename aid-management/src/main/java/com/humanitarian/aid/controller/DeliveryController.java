package com.humanitarian.aid.controller;

import com.humanitarian.aid.model.Delivery;
import com.humanitarian.aid.model.DeliveryStatus;
import com.humanitarian.aid.service.DeliveryService;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.hateoas.EntityModel;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import static org.springframework.hateoas.server.mvc.WebMvcLinkBuilder.*;

@RestController
@RequestMapping("/api/deliveries")
@Tag(name = "Deliveries", description = "Pristatymų logistikos ir būsenų perėjimų valdymas")
public class DeliveryController {

    private final DeliveryService deliveryService;

    public DeliveryController(DeliveryService deliveryService) {
        this.deliveryService = deliveryService;
    }

    @PostMapping
    public ResponseEntity<Delivery> createDelivery(@RequestBody Delivery delivery) {
        return new ResponseEntity<>(deliveryService.saveDelivery(delivery), HttpStatus.CREATED);
    }

    @PutMapping("/{id}/status")
    public ResponseEntity<EntityModel<Delivery>> updateStatus(@PathVariable Long id, @RequestParam DeliveryStatus status) {
        Delivery updated = deliveryService.changeStatus(id, status);

        // HATEOAS Level 3 dinaminis nuorodų atvaizdavimas priklausomai nuo operacijos
        EntityModel<Delivery> model = EntityModel.of(updated,
                linkTo(methodOn(DeliveryController.class).updateStatus(id, status)).withSelfRel());

        return ResponseEntity.ok(model);
    }
}