package examples.login;

import com.intuit.karate.junit5.Karate;
import com.intuit.karate.core.MockServer;
import org.junit.jupiter.api.AfterAll;
import org.junit.jupiter.api.BeforeAll;

public class LoginTest {

    static MockServer server;

    @BeforeAll
    static void startMockServer() {
        server = MockServer
            .feature("classpath:examples/login/mock_login.feature")
            .http(8080)
            .build();
    }

    @AfterAll
    static void stopMockServer() {
        server.stop();
    }

    @Karate.Test
    Karate testLogin() {
        return Karate.run("login").relativeTo(getClass());
    }
}