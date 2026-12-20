import Foundation

/// A photo's JPEG bytes for the server, once they have arrived. A chosen photo still in iCloud downloads first.
typealias PhotoArrival = () async throws -> Data
