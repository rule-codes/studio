extension Studio {
    public struct Backdrop: Sendable, Hashable {
        public var floor: Vector<N, Scalar>
        public var horizon: Vector<N, Scalar>
        public var ceiling: Vector<N, Scalar>
        public var band: Scalar

        @inlinable

        public init(floor: Vector<N, Scalar>, horizon: Vector<N, Scalar>, ceiling: Vector<N, Scalar>, band: Scalar = Scalar(1) / 2) {
            self.floor = floor
            self.horizon = horizon
            self.ceiling = ceiling
            self.band = band
        }

        @inlinable

        public init(uniform radiance: Vector<N, Scalar>) {
            self.init(floor: radiance, horizon: radiance, ceiling: radiance)
        }
    }
}

extension Studio.Backdrop {
    @inlinable
    public func radiance(toward direction: Vector<3, Scalar>, spread: Scalar = 0) -> Vector<N, Scalar> {
        let length = direction.length
        guard length > 0, length.isFinite else { return horizon }
        let height = direction[1] / length
        let width = Swift.max(band, 0) + Swift.max(spread, 0)
        let share = width > 0 ? Studio.smoothstep(Swift.abs(height) / width) : 1
        return horizon.interpolated(to: height < 0 ? floor : ceiling, at: share)
    }
}
