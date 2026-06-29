package examples.auth;

import com.intuit.karate.junit5.Karate;
import com.intuit.karate.core.MockServer;
import org.junit.jupiter.api.AfterAll;
import org.junit.jupiter.api.BeforeAll;

public class AuthTest {

    static MockServer server;

    @BeforeAll
    static void startMockServer() {
        server = MockServer
            .feature("classpath:examples/auth/mock.feature")
            .http(8080)
            .build();
    }

    @AfterAll
    static void stopMockServer() {
        server.stop();
    }

    @Karate.Test
    Karate testLogin() {
        return Karate.run("auth").relativeTo(getClass());
    }
}