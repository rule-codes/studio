extension Studio.Light {
    public struct Bars: Sendable, Hashable {
        public var columns: Cardinal
        public var rows: Cardinal
        public var thickness: Scalar

        @inlinable

        public init(columns: Cardinal, rows: Cardinal, thickness: Scalar) {
            self.columns = Swift.max(columns, 1)
            self.rows = Swift.max(rows, 1)
            self.thickness = Swift.max(thickness, 0)
        }
    }
}

extension Studio.Light.Bars {
    @inlinable
    public func opening(at place: (x: Scalar, y: Scalar), width: Scalar, height: Scalar, softness: Scalar) -> Scalar {
        Self.opening(place.x, half: width, panes: Scalar(Int(clamping: columns)), thickness: thickness, softness: softness)
            * Self.opening(place.y, half: height, panes: Scalar(Int(clamping: rows)), thickness: thickness, softness: softness)
    }

    /// How open a window of some panes along one axis is at a coordinate from its middle.
    @inlinable
    public static func opening(_ coordinate: Scalar, half: Scalar, panes: Scalar, thickness: Scalar, softness: Scalar) -> Scalar {
        guard panes > 1, half > 0, thickness > 0 else { return 1 }
        let pitch = 2 * half / panes
        let along = (coordinate + half) / pitch
        let nearest = Swift.min(Swift.max(along.rounded(), 1), panes - 1)
        let away = Swift.abs(along - nearest) * pitch
        return Studio.ramp(inside: away - thickness / 2, width: softness)
    }
}
