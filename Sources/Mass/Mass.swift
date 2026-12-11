@frozen public enum Mass {}

extension Mass: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(mass: 1) }
}

extension Mass {
    public typealias Value<Scalar> = Tagged<Mass, Scalar>

    @inlinable
    public static func kilograms<Scalar>(_ scalar: Scalar) -> Value<Scalar> {
        amount(scalar)
    }
}
