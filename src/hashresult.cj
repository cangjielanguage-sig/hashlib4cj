package hashlib4cj

import hashlib4cj.toolkit
import hashlib4cj.toolkit.convertToBytes
import std.binary.*

public class HashResult {
    private var hash: Array<UInt8>

    public init(data: UInt32) {
        hash = convertToBytes(data)
    }

    public init(data: Int32) {
        hash = convertToBytes(data)
    }

    public init(data: UInt64) {
        hash = convertToBytes(data)
    }

    public init(data: Int64) {
        hash = convertToBytes(data)
    }

    public init(data: Array<Byte>) {
        hash = data
    }

    public func getHash(): Array<Byte> {
        return hash
    }

    public func getUInt32(): UInt32 {
        return UInt32.readLittleEndian(hash)
    }

    public func getInt32(): Int32 {
        return Int32.readLittleEndian(hash)
    }

    public func getUInt64(): UInt64 {
        return UInt64.readLittleEndian(hash)
    }

    public func getInt64(): Int64 {
        return Int64.readLittleEndian(hash)
    }
}
