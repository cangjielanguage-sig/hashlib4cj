package hashlib4cj

import hashlib4cj.toolkit
import hashlib4cj.toolkit.convertToBytes
import std.binary.*
import encoding.hex.*
import encoding.base64.*

public class HashResult <: ToString & Equatable<HashResult> {
    private let hash: Array<Byte>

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

    public func getBytes(): Array<Byte> {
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

    public func toString(): String {
        return toHexString(hash).toAsciiUpper()
    }

    public func equals(other: HashResult): Bool {
        return hash == other.hash
    }

    public operator func ==(rhs: HashResult): Bool {
        return hash == rhs.hash
    }

    public func clone(): HashResult {
        return HashResult(hash)
    }

    public func getHashCode(): Int64 {
        toBase64String(hash).hashCode()
    }
}
