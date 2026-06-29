package examples.validation;

import com.intuit.karate.junit5.Karate;

public class ValidationTest {
     @Karate.Test
    Karate testLogin() {
        return Karate.run("validation").relativeTo(getClass());
    }
}
