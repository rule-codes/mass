import Mass
import Quantity_Test_Support
import Testing

enum `Mass Tests` {}

extension `Mass Tests` {
    enum Inertia: Quantity.Kind {
        static var dimension: Quantity.Dimension { Quantity.Dimension(mass: 1) }
    }
}

extension `Mass Tests` {
    @Suite struct `Mass is a kind of quantity in kilograms` {
        @Test func `Its dimension is mass: 1`() {
            #expect(Mass.dimension == Quantity.Dimension(mass: 1))
            #expect(Quantity.Laws.dimension(Mass.self))
        }

        @Test func `An amount given in kilograms keeps its scalar`() {
            #expect(Mass.kilograms(2.5).underlying == 2.5)
        }

        @Test func `An amount of mass is laid out exactly as its scalar`() {
            #expect(MemoryLayout<Mass.Value<Double>>.size == MemoryLayout<Double>.size)
            #expect(MemoryLayout<Mass.Value<Double>>.stride == MemoryLayout<Double>.stride)
            #expect(MemoryLayout<Mass.Value<Double>>.alignment == MemoryLayout<Double>.alignment)
        }

        @Test func `Amounts of mass add, scale and compare as every kind of quantity`() {
            #expect(Quantity.Laws.addition(Mass.self, 2.5, 4.0))
            #expect(Quantity.Laws.scaling(Mass.self, 2.5, by: 3.0))
            #expect(Mass.kilograms(2.5) < Mass.kilograms(4.0))
        }

        @Test func `An amount of mass never mixes with another kind of the same dimension`() {
            #expect(ObjectIdentifier(Mass.Value<Double>.self) != ObjectIdentifier(Tagged<Inertia, Double>.self))
        }
    }
}
