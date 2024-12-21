package hashlib4cj

import std.reflect.*
internal abstract class Hash <: IHash {
    private var _blockSize: Int64
    private var _hashSize: Int64
    public static let BUFFER_SIZE: Int64 = 64 * 1024

    public init(blockSize: Int64, hashSize: Int64) {
        this._blockSize = blockSize
        this._hashSize = hashSize
    }

    public prop name: String {
        get() {
            ""
        }
    }

    public prop hashSize: Int64 {
        get() {
            _hashSize
        }
    }

    public func computeBytes(data: Array<Byte>): HashResult {
        initialize()
        transformArray(data)
        let result = transformFinal()
        initialize()
        result
    }
}
