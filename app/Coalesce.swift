// Coalesce.swift (v41, 15.12.2026): turns that go to a slow target are COALESCED. Marko, 15.12.2026: "E16 control is still
// stuttering, it's not smooth ... It's slow when I start to do things. It's jumpy and unsmooth."
// Until v40 every click of a knob started its own round trip on a global queue (Live over AbletonOSC answers on its 100 ms
// tick; Resolve runs a Python script per click). At 20-40 clicks a second the requests queued behind each other: the value
// went on moving long after the hand stopped, and arrived in jumps. Now one request is in flight per target; the clicks that
// come while it runs are summed and go out as ONE request when it answers. Nothing waits on the main thread.
import Foundation

final class Coalescer {
    static let shared = Coalescer()
    private let lock = NSLock()
    private var pending: [String: Double] = [:]
    private var busy: Set<String> = []
    /// for the status and tests: clicks heard, requests made
    private(set) var clicks = 0, requests = 0

    /// add `delta` (already scaled: dB, beats, cents ...) to `key`; `work` runs on a background thread with the sum of every
    /// delta since its last run, one run at a time per key
    func add(_ key: String, _ delta: Double, _ work: @escaping (Double) -> Void) {
        lock.lock()
        clicks += 1
        pending[key, default: 0] += delta
        let start = !busy.contains(key)
        if start { busy.insert(key) }
        lock.unlock()
        guard start else { return }
        DispatchQueue.global(qos: .userInteractive).async { self.drain(key, work) }
    }

    private func drain(_ key: String, _ work: (Double) -> Void) {
        while true {
            lock.lock()
            let d = pending[key] ?? 0
            pending[key] = nil
            if d == 0 { busy.remove(key); lock.unlock(); return }
            requests += 1
            lock.unlock()
            work(d)
        }
    }
}
