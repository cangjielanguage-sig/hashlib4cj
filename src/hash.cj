package hashlib4cj

import std.reflect.*
import hashlib4cj.toolkit.*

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

    public func computeByte(data: Byte): HashResult {
        let temp: Array<Byte> = [data]
        return computeBytes(temp)
    }

    public func computeRune(data: Rune): HashResult {
        computeBytes(getBytes(data))
    }
    
    public func computeInt16(data: Int16): HashResult {
        computeBytes(getBytes(data))
    }

    public func computeUInt16(data : UInt16): HashResult {
        computeBytes(getBytes(data))
    }

    public func computeInt32(data: Int32): HashResult {
        computeBytes(getBytes(data))
    }

    public func computeUInt32(data: UInt32): HashResult {
        computeBytes(getBytes(data))
    }

    public func computeInt64(data: Int64): HashResult {
        computeBytes(getBytes(data))
    }

    public func computeUInt64(data: UInt64): HashResult {
        computeBytes(getBytes(data))
    }

    public func computeFloat32(data: Float32): HashResult {
        computeBytes(getBytes(data))
    }

    public func computeFloat64(data: Float64): HashResult {
        computeBytes(getBytes(data))
    }

    public func computeBool(data: Bool): HashResult {
        computeBytes(getBytes(data))
    }
    
    public func computeStringUTF8(data: String): HashResult {
        computeBytes(getBytes(data))
    }

    public func computeRunes(data: Array<Rune>): HashResult {
        computeBytes(convertRunesToBytes(data))
    }

    public func computeInt16s(data: Array<Int16>): HashResult {
        computeBytes(convertInt16sToBytes(data))
    }

    public func computeUInt16s(data: Array<UInt16>): HashResult {
        computeBytes(convertUInt16sToBytes(data))
    }

    public func computeInt32s(data: Array<Int32>): HashResult {
        computeBytes(convertInt32sToBytes(data))
    }

    public func computeUInt32s(data: Array<UInt32>): HashResult {
        computeBytes(convertUInt32sToBytes(data))
    }

    public func computeInt64s(data: Array<Int64>): HashResult {
        computeBytes(convertInt64sToBytes(data))
    }

    public func computeUInt64s(data: Array<UInt64>): HashResult {
        computeBytes(convertUInt64sToBytes(data))
    }

    // public func computeFloat16s(data: Array<Float16>): HashResult { 
    //     computeBytes(convertFloat16sToBytes(data))
    // }

    public func computeFloat32s(data: Array<Float32>): HashResult { 
        computeBytes(convertFloat32sToBytes(data))
    }

    public func computeFloat32s(data: Array<Float64>) : HashResult{ 
        computeBytes(convertFloat64sToBytes(data))
    }

    public func computeBytes(data: Array<Byte>): HashResult {
        initialize()
        transformBytes(data)
        let result = transformFinal()
        initialize()
        result
    }
    
}
