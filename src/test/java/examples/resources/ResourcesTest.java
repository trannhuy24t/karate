package examples.resources;

import com.intuit.karate.junit5.Karate;
import com.intuit.karate.core.MockServer;
import org.junit.jupiter.api.AfterAll;
import org.junit.jupiter.api.BeforeAll;

public class ResourcesTest {

    static MockServer server;

    @BeforeAll
    static void startMockServer() {
        server = MockServer
            .feature("classpath:examples/resources/mock_resources.feature")
            .http(8080)
            .build();
    }

    @AfterAll
    static void stopMockServer() {
        server.stop();
    }

    @Karate.Test
    Karate testResources() {
        return Karate.run("resources").relativeTo(getClass());
    }
}