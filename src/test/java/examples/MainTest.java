package test.java.examples;

import com.intuit.karate.junit5.Karate;

class MainTest {

    @Karate.Test
    Karate testAll() {
        return Karate.run("classpath:examples");
    }
}