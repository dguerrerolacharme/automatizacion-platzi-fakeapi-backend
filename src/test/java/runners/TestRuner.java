package runners;

import com.intuit.karate.junit5.Karate;

public class TestRuner {
    @Karate.Test
    public Karate testAll() {
        return Karate.run("classpath:features")
                .outputCucumberJson(true)
                .reportDir("build/reports/karate-reports");
    }
}
