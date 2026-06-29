package examples.users;

import com.intuit.karate.junit5.Karate;
import com.intuit.karate.core.MockServer;
import org.junit.jupiter.api.AfterAll;
import org.junit.jupiter.api.BeforeAll;

public class UsersTest {

    static MockServer server;

    @BeforeAll
    static void startMockServer() {
        server = MockServer
            .feature("classpath:examples/users/mock_users.feature")
            .http(8080)
            .build();
    }

    @AfterAll
    static void stopMockServer() {
        server.stop();
    }

    @Karate.Test
    Karate testUsers() {
        return Karate.run("users").relativeTo(getClass());
    }
}