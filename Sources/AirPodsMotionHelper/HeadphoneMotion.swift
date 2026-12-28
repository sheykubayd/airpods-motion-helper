import CoreMotion
import Foundation

/// One motion reading from the user's headphones.
public struct HeadMotionSample: Sendable {
    /// Seconds since the device booted, as reported by Core Motion.
    public let timestamp: TimeInterval
    /// Head rotation in radians.
    public let pitch: Double
    public let roll: Double
    public let yaw: Double
    /// Acceleration in g, with gravity removed.
    public let accelerationX: Double
    public let accelerationY: Double
    public let accelerationZ: Double

    init(_ motion: CMDeviceMotion) {
        timestamp = motion.timestamp
        pitch = motion.attitude.pitch
        roll = motion.attitude.roll
        yaw = motion.attitude.yaw
        accelerationX = motion.userAcceleration.x
        accelerationY = motion.userAcceleration.y
        accelerationZ = motion.userAcceleration.z
    }
}

public enum HeadphoneMotionError: Error {
    case unavailable
    case notAuthorized
}

/// Wraps `CMHeadphoneMotionManager` in an async stream.
/// Use one stream at a time per instance.
public final class HeadphoneMotion {
    private let manager = CMHeadphoneMotionManager()

    public init() {}

    /// Whether this device supports headphone motion.
    public var isAvailable: Bool { manager.isDeviceMotionAvailable }

    /// Starts motion updates. They stop when the loop reading the stream ends.
    public func samples() -> AsyncThrowingStream<HeadMotionSample, Error> {
        let manager = self.manager
        return AsyncThrowingStream { continuation in
            guard manager.isDeviceMotionAvailable else {
                continuation.finish(throwing: HeadphoneMotionError.unavailable)
                return
            }
            let status = CMHeadphoneMotionManager.authorizationStatus()
            guard status != .denied, status != .restricted else {
                continuation.finish(throwing: HeadphoneMotionError.notAuthorized)
                return
            }
            continuation.onTermination = { _ in
                manager.stopDeviceMotionUpdates()
            }
            manager.startDeviceMotionUpdates(to: OperationQueue()) { motion, error in
                if let error {
                    continuation.finish(throwing: error)
                } else if let motion {
                    continuation.yield(HeadMotionSample(motion))
                }
            }
        }
    }
}
