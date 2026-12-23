public import ISO_9613
internal import Numeric

extension ISO.`9613`.`1` {
    public struct Atmosphere {
        public var temperature: Double
        public var humidity: Double
        public var pressure: Double

        public init(temperature: Double, humidity: Double, pressure: Double = 101.325) {
            self.temperature = temperature
            self.humidity = humidity
            self.pressure = pressure
        }
    }
}

extension ISO.`9613`.`1`.Atmosphere: Equatable {}
extension ISO.`9613`.`1`.Atmosphere: Hashable {}
extension ISO.`9613`.`1`.Atmosphere: Sendable {}

extension ISO.`9613`.`1`.Atmosphere {
    public static var reference: (temperature: Double, pressure: Double) { (293.15, 101.325) }

    public var vapour: Double {
        let saturation = Double.math.pow(10, -6.8346 * Double.math.pow(273.16 / temperature, 1.261) + 4.6151)
        return humidity * saturation * Self.reference.pressure / pressure
    }

    public var oxygen: Double {
        let vapour = vapour
        return pressure / Self.reference.pressure * (24 + 4.04e4 * vapour * (0.02 + vapour) / (0.391 + vapour))
    }

    public var nitrogen: Double {
        let warmth = temperature / Self.reference.temperature
        let shift = Double.math.exp(-4.170 * (Double.math.pow(warmth, -1.0 / 3) - 1))
        return pressure / Self.reference.pressure / warmth.squareRoot() * (9 + 280 * vapour * shift)
    }

    public func attenuation(at frequency: Double) -> Double {
        let warmth = temperature / Self.reference.temperature
        let oxygen = oxygen
        let nitrogen = nitrogen
        let square = frequency * frequency
        let classical = 1.84e-11 * Self.reference.pressure / pressure * warmth.squareRoot()
        let relaxing =
            0.01275 * Double.math.exp(-2239.1 / temperature) / (oxygen + square / oxygen)
            + 0.1068 * Double.math.exp(-3352.0 / temperature) / (nitrogen + square / nitrogen)
        return 8.686 * square * (classical + Double.math.pow(warmth, -2.5) * relaxing)
    }
}
