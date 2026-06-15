package com.humanitarian.aid.config;

import io.swagger.v3.oas.models.OpenAPI;
import io.swagger.v3.oas.models.info.Info;
import io.swagger.v3.oas.models.info.Contact;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class OpenApiConfig {

    @Bean
    public OpenAPI aidManagementOpenAPI() {
        return new OpenAPI()
                .info(new Info()
                        .title("Humanitarinės Pagalbos Valdymo API")
                        .description("RESTful Web paslauga, atitinkanti Richardson brandos modelį, skirta nelaimių logistikai sekti.")
                        .version("1.0.0")
                        .contact(new Contact()
                                .name("Lukas Gasiulis")
                                .email("lukas@pavyzdys.lt")));
    }
}