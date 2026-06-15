package com.humanitarian.aid.controller;

import com.humanitarian.aid.model.DisasterEvent;
import com.humanitarian.aid.model.AidRequest;
import com.humanitarian.aid.service.DisasterService;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.hateoas.CollectionModel;
import org.springframework.hateoas.EntityModel;
import org.springframework.http.CacheControl;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import java.util.List;
import java.util.concurrent.TimeUnit;
import java.util.stream.Collectors;
import static org.springframework.hateoas.server.mvc.WebMvcLinkBuilder.*;

@RestController
@RequestMapping("/api/disasters")
@Tag(name = "Disaster Events", description = "Nelaimių valdymo endpoint'ai")
public class DisasterEventController {

    private final DisasterService disasterService;

    public DisasterEventController(DisasterService disasterService) {
        this.disasterService = disasterService;
    }

    @PostMapping
    public ResponseEntity<EntityModel<DisasterEvent>> createDisaster(@RequestBody DisasterEvent disasterEvent) {
        DisasterEvent saved = disasterService.saveDisaster(disasterEvent);
        EntityModel<DisasterEvent> model = EntityModel.of(saved,
                linkTo(methodOn(DisasterEventController.class).getDisasterById(saved.getId())).withSelfRel());
        return new ResponseEntity<>(model, HttpStatus.CREATED);
    }

    @GetMapping
    public ResponseEntity<CollectionModel<EntityModel<DisasterEvent>>> getAllDisasters() {
        List<EntityModel<DisasterEvent>> disasters = disasterService.getAllDisasters().stream()
                .map(d -> EntityModel.of(d,
                        linkTo(methodOn(DisasterEventController.class).getDisasterById(d.getId())).withSelfRel(),
                        linkTo(methodOn(DisasterEventController.class).getAidRequestsByDisaster(d.getId())).withRel("aid-requests")))
                .collect(Collectors.toList());

        // Cacheable response reikalavimo išpildymas (atsakymas kešuojamas 60 sekundžių)
        CacheControl cacheControl = CacheControl.maxAge(60, TimeUnit.SECONDS).cachePublic();

        return ResponseEntity.ok()
                .cacheControl(cacheControl)
                .body(CollectionModel.of(disasters, linkTo(methodOn(DisasterEventController.class).getAllDisasters()).withSelfRel()));
    }

    @GetMapping("/{id}")
    public ResponseEntity<EntityModel<DisasterEvent>> getDisasterById(@PathVariable Long id) {
        DisasterEvent d = disasterService.getDisasterById(id);
        EntityModel<DisasterEvent> model = EntityModel.of(d,
                linkTo(methodOn(DisasterEventController.class).getDisasterById(id)).withSelfRel(),
                linkTo(methodOn(DisasterEventController.class).getAidRequestsByDisaster(id)).withRel("aid-requests"));
        return ResponseEntity.ok(model);
    }

    @GetMapping("/{id}/aid-requests")
    public ResponseEntity<CollectionModel<EntityModel<AidRequest>>> getAidRequestsByDisaster(@PathVariable Long id) {
        List<EntityModel<AidRequest>> requests = disasterService.getAidRequestsByDisasterId(id).stream()
                .map(r -> EntityModel.of(r,
                        linkTo(methodOn(AidRequestController.class).getAidRequestById(r.getId())).withSelfRel()))
                .collect(Collectors.toList());
        return ResponseEntity.ok(CollectionModel.of(requests, linkTo(methodOn(DisasterEventController.class).getAidRequestsByDisaster(id)).withSelfRel()));
    }
}