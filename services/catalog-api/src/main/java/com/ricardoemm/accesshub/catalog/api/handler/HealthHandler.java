package com.ricardoemm.accesshub.catalog.api.handler;

import com.amazonaws.services.lambda.runtime.Context;
import com.amazonaws.services.lambda.runtime.RequestHandler;
import com.amazonaws.services.lambda.runtime.events.APIGatewayV2HTTPEvent;
import com.amazonaws.services.lambda.runtime.events.APIGatewayV2HTTPResponse;
import com.ricardoemm.accesshub.catalog.api.dto.HealthResponse;
import com.ricardoemm.accesshub.shared.http.Http;
import com.ricardoemm.accesshub.shared.util.DateFormatter;

import java.time.Instant;
import java.util.List;

public class HealthHandler implements RequestHandler<APIGatewayV2HTTPEvent, APIGatewayV2HTTPResponse> {
    @Override
    public APIGatewayV2HTTPResponse handleRequest(APIGatewayV2HTTPEvent event, Context context) {
        try {
            return Http.json(200, new HealthResponse(
                    "ok",
                    "accesshub",
                    DateFormatter.DATE.format(Instant.now())
            ));
        } catch (Exception e) {
            return Http.error(
                    500,
                    "INTERNAL_ERROR",
                    "internal error",
                    event.getRequestContext().getRequestId(),
                    List.of()
            );
        }
    }
}
