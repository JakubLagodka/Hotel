package weather.model;

public enum TemperatureCategory {
    FREEZING("Freezing"),
    COLD("Cold"),
    MILD("Mild"),
    WARM("Warm"),
    HOT("Hot");

    private final String label;

    TemperatureCategory(String label) {
        this.label = label;
    }


    public String label() {
        return label;
    }
}
