package com.humanitarian.aid.controller;

import com.humanitarian.aid.model.AidRequest;
import com.humanitarian.aid.service.AidRequestService;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.hateoas.EntityModel;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import static org.springframework.hateoas.server.mvc.WebMvcLinkBuilder.*;

@RestController
@RequestMapping("/api/aid-requests")
@Tag(name = "Aid Requests", description = "Pagalbos prašymų valdymas")
public class AidRequestController {

    private final AidRequestService aidRequestService;

    public AidRequestController(AidRequestService aidRequestService) {
        this.aidRequestService = aidRequestService;
    }

    @PostMapping
    public ResponseEntity<EntityModel<AidRequest>> createAidRequest(@RequestBody AidRequest aidRequest) {
        AidRequest saved = aidRequestService.saveAidRequest(aidRequest);
        EntityModel<AidRequest> model = EntityModel.of(saved,
                linkTo(methodOn(AidRequestController.class).getAidRequestById(saved.getId())).withSelfRel());
        return new ResponseEntity<>(model, HttpStatus.CREATED);
    }

    @GetMapping("/{id}")
    public ResponseEntity<EntityModel<AidRequest>> getAidRequestById(@PathVariable Long id) {
        AidRequest r = aidRequestService.getAidRequestById(id);
        EntityModel<AidRequest> model = EntityModel.of(r,
                linkTo(methodOn(AidRequestController.class).getAidRequestById(id)).withSelfRel());
        return ResponseEntity.ok(model);
    }
}