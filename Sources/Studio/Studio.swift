public struct Studio<let N: Int, Scalar: BinaryFloatingPoint & Sendable>: Sendable, Hashable {
    public var backdrop: Backdrop
    public var lights: [Light]

    @inlinable

    public init(backdrop: Backdrop, lights: [Light] = []) {
        self.backdrop = backdrop
        self.lights = lights
    }
}

extension Studio {
    public static var dark: Self { Self(backdrop: .init(uniform: .zero)) }

    @inlinable

    public func radiance(toward direction: Vector<3, Scalar>, spread: Scalar = 0) -> Vector<N, Scalar> {
        var seen = backdrop.radiance(toward: direction, spread: spread)
        for light in lights {
            let share = light.coverage(toward: direction, spread: spread)
            if share > 0 { seen = seen.interpolated(to: light.radiance, at: share) }
        }
        return seen
    }

    @inlinable

    static func smoothstep(_ x: Scalar) -> Scalar {
        let t = Swift.min(Swift.max(x, 0), 1)
        return t * t * (3 - 2 * t)
    }

    @inlinable

    static func ramp(inside distance: Scalar, width: Scalar) -> Scalar {
        guard width > 0 else { return distance >= 0 ? 1 : 0 }
        return smoothstep(distance / width + Scalar(1) / 2)
    }
}
