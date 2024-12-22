package hashlib4cj

import std.reflect.*

internal abstract class Hash <: IHash {
    public static let BUFFER_SIZE: Int64 = 64 * 1024

    public Hash(private let _blockSize: Int64, private let _hashSize: Int64) {}

    public prop name: String {
        get() {
            TypeInfo.of(this).name
        }
    }

    public prop hashSize: Int64 {
        get() {
            _hashSize
        }
    }

    public func computeBytes(data: Array<Byte>): HashResult {
        initialize()
        transformBytes(data)
        let result = transformFinal()
        initialize()
        result
    }
}
