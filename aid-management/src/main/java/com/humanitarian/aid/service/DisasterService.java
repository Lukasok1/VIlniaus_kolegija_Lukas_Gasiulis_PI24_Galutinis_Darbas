package com.humanitarian.aid.service;

import com.humanitarian.aid.model.DisasterEvent;
import com.humanitarian.aid.model.AidRequest;
import com.humanitarian.aid.repository.DisasterEventRepository;
import com.humanitarian.aid.repository.AidRequestRepository;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.web.reactive.function.client.WebClient;
import java.util.List;

@Service
public class DisasterService {

    private final DisasterEventRepository disasterRepository;
    private final AidRequestRepository aidRequestRepository;
    private final WebClient webClient;

    @Value("${rapidapi.key:mock-key}")
    private String apiKey;

    public DisasterService(DisasterEventRepository disasterRepository,
                           AidRequestRepository aidRequestRepository,
                           WebClient.Builder webClientBuilder) {
        this.disasterRepository = disasterRepository;
        this.aidRequestRepository = aidRequestRepository;
        this.webClient = webClientBuilder.baseUrl("https://weatherapi-com.p.rapidapi.com").build();
    }

    public DisasterEvent saveDisaster(DisasterEvent disasterEvent) {
        // Integracija su Public RapidAPI: gaunami realūs orai pagal miesto/nelaimės vietos pavadinimą
        try {
            String weatherInfo = this.webClient.get()
                    .uri(uriBuilder -> uriBuilder.path("/current.json").queryParam("q", disasterEvent.getTitle()).build())
                    .header("x-rapidapi-key", apiKey)
                    .header("x-rapidapi-host", "weatherapi-com.p.rapidapi.com")
                    .retrieve()
                    .bodyToMono(String.class)
                    .block();

            disasterEvent.setDescription(disasterEvent.getDescription() + " [Orai logistikai iš RapidAPI: " + weatherInfo + "]");
        } catch (Exception e) {
            disasterEvent.setDescription(disasterEvent.getDescription() + " [RapidAPI nepasiekiamas]");
        }
        return disasterRepository.save(disasterEvent);
    }

    public List<DisasterEvent> getAllDisasters() {
        return disasterRepository.findAll();
    }

    public DisasterEvent getDisasterById(Long id) {
        return disasterRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Nelaimės įvykis su ID " + id + " nerastas"));
    }

    public List<AidRequest> getAidRequestsByDisasterId(Long id) {
        return aidRequestRepository.findByDisasterEventId(id);
    }
}