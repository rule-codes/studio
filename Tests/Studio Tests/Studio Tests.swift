import Studio
import Testing

typealias Grey = Studio<1, Double>

@Suite
struct `Studio Tests` {
    let box: Grey.Light

    init() {
        box = Grey.Light(radiance: Vector([10]), toward: .z, width: 0.5, height: 0.25, softness: 0.1)
    }

    @Test
    func `a light covers its middle fully and nothing behind it`() {
        #expect(box.coverage(toward: Vector([0, 0, 1])) == 1)
        #expect(box.coverage(toward: Vector([0, 0, -1])) == 0)
    }

    @Test
    func `a soft edge covers half at the panel's edge`() {
        #expect(abs(box.coverage(toward: Vector([0.5, 0, 1])) - 0.5) < 1e-12)
        #expect(box.coverage(toward: Vector([0.56, 0, 1])) == 0)
        #expect(box.coverage(toward: Vector([0.44, 0, 1])) == 1)
    }

    @Test
    func `the panel is flat, so its edge lies at a tangent`() {
        #expect(box.coverage(toward: Vector([0.9, 0, 2])) == 1)
        #expect(box.coverage(toward: Vector([1.2, 0, 2])) == 0)
    }

    @Test
    func `spread widens the edge`() {
        let sharp = box.coverage(toward: Vector([0.53, 0, 1]))
        let spread = box.coverage(toward: Vector([0.53, 0, 1]), spread: 0.4)
        #expect(spread > sharp)
    }

    @Test
    func `bars darken a window between its panes`() {
        let window = Grey.Light(radiance: Vector([1]), toward: .z, width: 1, height: 1, bars: .init(columns: 2, rows: 1, thickness: 0.1))
        #expect(window.coverage(toward: Vector([0, 0, 1])) == 0)
        #expect(window.coverage(toward: Vector([0.5, 0, 1])) == 1)
        #expect(window.coverage(toward: Vector([0, 0.5, 1])) == 0)
    }

    @Test
    func `a window of one pane has no bars, not even at its edge`() {
        #expect(Grey.Light.Bars.opening(-1, half: 1, panes: 1, thickness: 0.1, softness: 0) == 1)
        #expect(Grey.Light.Bars.opening(-1, half: 1, panes: 2, thickness: 0.1, softness: 0) == 1)
        #expect(Grey.Light.Bars.opening(0, half: 1, panes: 2, thickness: 0.1, softness: 0) == 0)
    }

    @Test
    func `a panel covers nothing above its upper edge`() {
        #expect(box.coverage(toward: Vector([0, 0.2, 1])) == 1)
        #expect(box.coverage(toward: Vector([0, 0.31, 1])) == 0)
    }

    @Test(arguments: [0, .infinity, .nan] as [Double])
    func `the backdrop shows its horizon where a direction has no height`(size: Double) {
        let backdrop = Grey.Backdrop(floor: Vector([1]), horizon: Vector([2]), ceiling: Vector([3]))
        #expect(backdrop.radiance(toward: Vector([0, size, 0]))[0] == 2)
    }

    @Test
    func `a backdrop without a band steps from floor to ceiling at the horizon`() {
        let backdrop = Grey.Backdrop(floor: Vector([1]), horizon: Vector([2]), ceiling: Vector([3]), band: 0)
        #expect(backdrop.radiance(toward: Vector([1, -0.001, 0]))[0] == 1)
        #expect(backdrop.radiance(toward: Vector([1, 0.001, 0]))[0] == 3)
    }

    @Test
    func `the backdrop runs from floor through horizon to ceiling`() {
        let backdrop = Grey.Backdrop(floor: Vector([1]), horizon: Vector([2]), ceiling: Vector([3]), band: 0.5)
        #expect(backdrop.radiance(toward: Vector([0, -1, 0]))[0] == 1)
        #expect(backdrop.radiance(toward: Vector([1, 0, 0]))[0] == 2)
        #expect(backdrop.radiance(toward: Vector([0, 1, 0]))[0] == 3)
    }

    @Test
    func `a light stands in front of the backdrop, later lights in front of earlier ones`() {
        let back = Grey.Light(radiance: Vector([5]), toward: .z, width: 1, height: 1)
        let front = Grey.Light(radiance: Vector([7]), toward: .z, width: 0.2, height: 0.2)
        let studio = Grey(backdrop: .init(uniform: Vector([1])), lights: [back, front])
        #expect(studio.radiance(toward: Vector([0, 0, 1]))[0] == 7)
        #expect(studio.radiance(toward: Vector([0.5, 0, 1]))[0] == 5)
        #expect(studio.radiance(toward: Vector([0, 0, -1]))[0] == 1)
        #expect(Grey.dark.radiance(toward: Vector([0, 0, 1]))[0] == 0)
    }

    @Test
    func `a light facing straight up keeps a frame`() {
        let overhead = Grey.Light(radiance: Vector([1]), toward: .y, width: 0.3, height: 0.3)
        #expect(overhead.coverage(toward: Vector([0, 1, 0])) == 1)
        #expect(overhead.across.dot(overhead.direction) == 0 && overhead.up.dot(overhead.direction) == 0)
    }

    @Test
    func `a light rebuilt from its stored axes is the same light`() {
        let rebuilt = Grey.Light(
            radiance: box.radiance,
            direction: box.direction,
            across: box.across,
            up: box.up,
            width: box.width,
            height: box.height,
            softness: box.softness
        )
        #expect(rebuilt == box)
    }
}
