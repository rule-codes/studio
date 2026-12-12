#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Studio
    import Testing

    extension Allocations {
        typealias Grey = Studio<1, Double>

        static let bars = Grey.Light.Bars(columns: 3, rows: 2, thickness: 0.05)
        static let light = Grey.Light(radiance: Vector([10]), toward: .z, width: 0.5, height: 0.25, softness: 0.1, bars: bars)
        static let backdrop = Grey.Backdrop(floor: Vector([0.1]), horizon: Vector([0.5]), ceiling: Vector([1]))
        static let lights: [Grey.Light] = [light]
        static let studio = Grey(backdrop: backdrop, lights: lights)
        static let toward = Vector<3, Double>([0.1, 0.2, 1])

        @Test
        func `Studio.init(backdrop:lights:)`() {
            Self.record("Studio.init(backdrop:lights:)", expected: 0) {
                Benchmark.consume(Grey(backdrop: Self.backdrop, lights: Self.lights))
            }
        }

        @Test
        func `Studio.dark`() {
            Self.record("Studio.dark", expected: 0) { Benchmark.consume(Grey.dark) }
        }

        @Test
        func `Studio.radiance(toward:spread:)`() {
            Self.record("Studio.radiance(toward:spread:)", expected: 0) {
                Benchmark.consume(Self.studio.radiance(toward: Self.toward, spread: 0.1))
            }
        }

        @Test
        func `Studio.Backdrop.init(floor:horizon:ceiling:band:)`() {
            Self.record("Studio.Backdrop.init(floor:horizon:ceiling:band:)", expected: 0) {
                Benchmark.consume(Grey.Backdrop(floor: Vector([0.1]), horizon: Vector([0.5]), ceiling: Vector([1]), band: 0.25))
            }
        }

        @Test
        func `Studio.Backdrop.init(uniform:)`() {
            Self.record("Studio.Backdrop.init(uniform:)", expected: 0) { Benchmark.consume(Grey.Backdrop(uniform: Vector([0.5]))) }
        }

        @Test
        func `Studio.Backdrop.radiance(toward:spread:)`() {
            Self.record("Studio.Backdrop.radiance(toward:spread:)", expected: 0) {
                Benchmark.consume(Self.backdrop.radiance(toward: Self.toward, spread: 0.1))
            }
        }

        @Test
        func `Studio.Light.init(radiance:toward:up:width:height:softness:bars:)`() {
            Self.record("Studio.Light.init(radiance:toward:up:width:height:softness:bars:)", expected: 0) {
                Benchmark.consume(Grey.Light(radiance: Vector([10]), toward: .z, up: .y, width: 0.5, height: 0.25, softness: 0.1, bars: Self.bars))
            }
        }

        @Test
        func `Studio.Light.init(radiance:direction:across:up:width:height:softness:bars:)`() {
            Self.record("Studio.Light.init(radiance:direction:across:up:width:height:softness:bars:)", expected: 0) {
                Benchmark.consume(
                    Grey.Light(radiance: Vector([10]), direction: .z, across: .x, up: .y, width: 0.5, height: 0.25, softness: 0.1, bars: Self.bars)
                )
            }
        }

        @Test
        func `Studio.Light.place(toward:)`() {
            Self.record("Studio.Light.place(toward:)", expected: 0) { Benchmark.consume(Self.light.place(toward: Self.toward)) }
        }

        @Test
        func `Studio.Light.coverage(toward:spread:)`() {
            Self.record("Studio.Light.coverage(toward:spread:)", expected: 0) {
                Benchmark.consume(Self.light.coverage(toward: Self.toward, spread: 0.1))
            }
        }

        @Test
        func `Studio.Light.coverage(at:spread:)`() {
            Self.record("Studio.Light.coverage(at:spread:)", expected: 0) {
                Benchmark.consume(Self.light.coverage(at: (x: 0.1, y: 0.2), spread: 0.1))
            }
        }

        @Test
        func `Studio.Light.Bars.init(columns:rows:thickness:)`() {
            Self.record("Studio.Light.Bars.init(columns:rows:thickness:)", expected: 0) {
                Benchmark.consume(Grey.Light.Bars(columns: 3, rows: 2, thickness: 0.05))
            }
        }

        @Test
        func `Studio.Light.Bars.opening(at:width:height:softness:)`() {
            Self.record("Studio.Light.Bars.opening(at:width:height:softness:)", expected: 0) {
                Benchmark.consume(Self.bars.opening(at: (x: 0.1, y: 0.2), width: 0.5, height: 0.25, softness: 0.1))
            }
        }

        @Test
        func `Studio.Light.Bars.opening(_:half:panes:thickness:softness:)`() {
            Self.record("Studio.Light.Bars.opening(_:half:panes:thickness:softness:)", expected: 0) {
                Benchmark.consume(Grey.Light.Bars.opening(0.1, half: 0.5, panes: 3, thickness: 0.05, softness: 0.1))
            }
        }
    }
#endif
