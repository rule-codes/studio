extension Studio {
    public struct Light: Sendable, Hashable {
        public var radiance: Vector<N, Scalar>
        public var direction: Vector<3, Scalar>.Unit
        public var across: Vector<3, Scalar>.Unit
        public var up: Vector<3, Scalar>.Unit
        public var width: Scalar
        public var height: Scalar
        public var softness: Scalar
        public var bars: Bars?

        @inlinable

        public init(
            radiance: Vector<N, Scalar>,
            toward direction: Vector<3, Scalar>.Unit,
            up: Vector<3, Scalar>.Unit = .y,
            width: Scalar,
            height: Scalar,
            softness: Scalar = 0,
            bars: Bars? = nil
        ) {
            let across = up.normal(with: direction)
            self.radiance = radiance
            self.direction = direction
            self.across = across
            self.up = direction.normal(with: across)
            self.width = Swift.max(width, 0)
            self.height = Swift.max(height, 0)
            self.softness = Swift.max(softness, 0)
            self.bars = bars
        }

        @inlinable
        public init(
            radiance: Vector<N, Scalar>,
            direction: Vector<3, Scalar>.Unit,
            across: Vector<3, Scalar>.Unit,
            up: Vector<3, Scalar>.Unit,
            width: Scalar,
            height: Scalar,
            softness: Scalar,
            bars: Bars? = nil
        ) {
            self.radiance = radiance
            self.direction = direction
            self.across = across
            self.up = up
            self.width = width
            self.height = height
            self.softness = softness
            self.bars = bars
        }
    }
}

extension Studio.Light {
    @inlinable
    public func place(toward direction: Vector<3, Scalar>) -> (x: Scalar, y: Scalar)? {
        let cosine = direction.dot(self.direction.vector)
        guard cosine > 0 else { return nil }
        return (direction.dot(across.vector) / cosine, direction.dot(up.vector) / cosine)
    }

    @inlinable

    public func coverage(toward direction: Vector<3, Scalar>, spread: Scalar = 0) -> Scalar {
        guard let place = place(toward: direction) else { return 0 }
        let open = coverage(at: place, spread: spread)
        guard open > 0, let bars else { return open }
        return open * bars.opening(at: place, width: width, height: height, softness: softness + Swift.max(spread, 0))
    }

    /// How much of the light's area lies at a place on its plane, its bars aside.
    @inlinable
    public func coverage(at place: (x: Scalar, y: Scalar), spread: Scalar = 0) -> Scalar {
        let soft = softness + Swift.max(spread, 0)
        let x = Studio.ramp(inside: width - Swift.abs(place.x), width: soft)
        guard x > 0 else { return 0 }
        let y = Studio.ramp(inside: height - Swift.abs(place.y), width: soft)
        return y > 0 ? x * y : 0
    }
}
