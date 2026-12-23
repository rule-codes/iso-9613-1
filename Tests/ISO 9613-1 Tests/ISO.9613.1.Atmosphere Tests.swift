import Foundation
import ISO_9613_1
import Testing

enum `ISO.9613.1.Atmosphere Tests` {}

extension `ISO.9613.1.Atmosphere Tests` {
    @Suite
    struct Attenuation {
        static func midband(_ nominal: Double) -> Double {
            1000 * pow(10, (10 * log10(nominal / 1000)).rounded() / 10)
        }

        static func agrees(_ computed: Double, _ printed: Double) -> Bool {
            let digits = printed >= 100 ? 0.0 : printed >= 10 ? 1 : printed >= 1 ? 2 : 3
            return abs(computed - printed) <= 0.51 * pow(10, -digits)
        }

        @Test(arguments: [
            (-20.0, 10.0, 50.0, 0.589), (-20, 10, 63, 0.756), (-20, 10, 1000, 1.65), (-20, 10, 4000, 3.86),
            (-20, 10, 8000, 10.9), (-20, 50, 1000, 9.14), (-20, 70, 1000, 11.5), (-10, 50, 1000, 12.9),
            (-10, 50, 2000, 29.7), (-10, 50, 4000, 45.5), (-10, 70, 8000, 86.2), (0, 10, 1000, 14.0),
            (0, 50, 8000, 147), (0, 70, 1000, 4.64), (0, 70, 4000, 55.5), (10, 10, 1000, 21.6),
            (10, 50, 125, 0.486), (10, 50, 1000, 4.26), (10, 50, 8000, 155), (10, 70, 10000, 175),
        ])
        func `Table 1 of the standard, at exact midband frequencies`(celsius: Double, humidity: Double, nominal: Double, printed: Double) {
            let air = ISO.`9613`.`1`.Atmosphere(temperature: celsius + 273.15, humidity: humidity)
            #expect(Self.agrees(1000 * air.attenuation(at: Self.midband(nominal)), printed))
        }

        @Test(arguments: [
            (10.0, 70.0, [0.1, 0.4, 1.0, 1.9, 3.7, 9.7, 32.8, 117]), (20, 70, [0.1, 0.3, 1.1, 2.8, 5.0, 9.0, 22.9, 76.6]),
            (30, 70, [0.1, 0.3, 1.0, 3.1, 7.4, 12.7, 23.1, 59.3]), (15, 20, [0.3, 0.6, 1.2, 2.7, 8.2, 28.2, 88.8, 202]),
            (15, 50, [0.1, 0.5, 1.2, 2.2, 4.2, 10.8, 36.2, 129]), (15, 80, [0.1, 0.3, 1.1, 2.4, 4.1, 8.3, 23.7, 82.8]),
        ])
        func `Table 2 of part 2, the octave bands`(celsius: Double, humidity: Double, printed: [Double]) {
            let air = ISO.`9613`.`1`.Atmosphere(temperature: celsius + 273.15, humidity: humidity)
            for (nominal, value) in zip([63.0, 125, 250, 500, 1000, 2000, 4000, 8000], printed) {
                let computed = 1000 * air.attenuation(at: Self.midband(nominal))
                #expect(abs(computed - value) <= (value >= 100 ? 0.51 : 0.0501 + 1e-9 + 0.005))
            }
        }

        @Test func `At 20 degrees and 40 percent the vapour is 0.923 percent of the air`() {
            #expect(abs(ISO.`9613`.`1`.Atmosphere(temperature: 293.15, humidity: 40).vapour - 0.923) < 0.001)
        }

        @Test func `Thinner air absorbs differently and no sound is absorbed at no frequency`() {
            let sea = ISO.`9613`.`1`.Atmosphere(temperature: 293.15, humidity: 50)
            let high = ISO.`9613`.`1`.Atmosphere(temperature: 293.15, humidity: 50, pressure: 70)
            #expect(sea.attenuation(at: 0) == 0)
            #expect(sea.attenuation(at: 1000) != high.attenuation(at: 1000))
            #expect(sea.attenuation(at: 8000) > sea.attenuation(at: 1000))
        }
    }
}
