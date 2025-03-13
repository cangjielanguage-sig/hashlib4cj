package hashlib4cj.extensions

// import std.overflow.WrappingOp

// public interface WrappingOpShort<T> {
//     func add(y: Int8): T
//     func add(y: Int16): T
//     func add(y: Int32): T
//     func add(y: Int64): T
//     func add(y: UInt8): T
//     func add(y: UInt16): T
//     func add(y: UInt32): T
//     func add(y: UInt64): T

//     func sub(y: Int8): T
//     func sub(y: Int16): T
//     func sub(y: Int32): T
//     func sub(y: Int64): T
//     func sub(y: UInt8): T
//     func sub(y: UInt16): T
//     func sub(y: UInt32): T
//     func sub(y: UInt64): T

//     func dec(): T
//     func div(y: Int8): T
//     func div(y: Int16): T
//     func div(y: Int32): T
//     func div(y: Int64): T
//     func div(y: UInt8): T
//     func div(y: UInt16): T
//     func div(y: UInt32): T
//     func div(y: UInt64): T
//     func inc(): T

//     func mod(y: Int8): T
//     func mod(y: Int16): T
//     func mod(y: Int32): T
//     func mod(y: Int64): T
//     func mod(y: UInt8): T
//     func mod(y: UInt16): T
//     func mod(y: UInt32): T
//     func mod(y: UInt64): T

//     func mul(y: Int8): T
//     func mul(y: Int16): T
//     func mul(y: Int32): T
//     func mul(y: Int64): T
//     func mul(y: UInt8): T
//     func mul(y: UInt16): T
//     func mul(y: UInt32): T
//     func mul(y: UInt64): T
//     func neg(): T

//     func shl(y: Int8): T
//     func shl(y: Int16): T
//     func shl(y: Int32): T
//     func shl(y: Int64): T
//     func shl(y: UInt8): T
//     func shl(y: UInt16): T
//     func shl(y: UInt32): T
//     func shl(y: UInt64): T

//     func shr(y: Int8): T
//     func shr(y: Int16): T
//     func shr(y: Int32): T
//     func shr(y: Int64): T
//     func shr(y: UInt8): T
//     func shr(y: UInt16): T
//     func shr(y: UInt32): T
//     func shr(y: UInt64): T
// }

// extend UInt8 <: WrappingOpShort<UInt8> {
//     // private func toU8<T>(n: T) where T <: Int64  {
//     //     UInt8(n & 0xFF) // 8位掩码
//     // }
//     public func add(y: Int8): UInt8 {
//         return this.wrappingAdd(UInt8(y))
//     }
//     public func add(y: Int16): UInt8 {
//         return this.wrappingAdd(UInt8(y))
//     }
//     public func add(y: Int32): UInt8 {
//         return this.wrappingAdd(UInt8(y))
//     }
//     public func add(y: Int64): UInt8 {
//         return this.wrappingAdd(UInt8(y))
//     }

//     public func add(y: UInt8): UInt8 {
//         return this.wrappingAdd(y)
//     }
//     public func add(y: UInt16): UInt8 {
//         return this.wrappingAdd(UInt8(y))
//     }
//     public func add(y: UInt32): UInt8 {
//         return this.wrappingAdd(UInt8(y))
//     }
//     public func add(y: UInt64): UInt8 {
//         return this.wrappingAdd(UInt8(y))
//     }

//     public func sub(y: Int8): UInt8 {
//         return this.wrappingSub(UInt8(y))
//     }
//     public func sub(y: Int16): UInt8 {
//         return this.wrappingSub(UInt8(y))
//     }
//     public func sub(y: Int32): UInt8 {
//         return this.wrappingSub(UInt8(y))
//     }
//     public func sub(y: Int64): UInt8 {
//         return this.wrappingSub(UInt8(y))
//     }

//     public func sub(y: UInt8): UInt8 {
//         return this.wrappingSub(y)
//     }
//     public func sub(y: UInt16): UInt8 {
//         return this.wrappingSub(UInt8(y))
//     }
//     public func sub(y: UInt32): UInt8 {
//         return this.wrappingSub(UInt8(y))
//     }
//     public func sub(y: UInt64): UInt8 {
//         return this.wrappingSub(UInt8(y))
//     }

//     public func mul(y: Int8): UInt8 {
//         return this.wrappingMul(UInt8(y))
//     }
//     public func mul(y: Int16): UInt8 {
//         return this.wrappingMul(UInt8(y))
//     }
//     public func mul(y: Int32): UInt8 {
//         return this.wrappingMul(UInt8(y))
//     }
//     public func mul(y: Int64): UInt8 {
//         return this.wrappingMul(UInt8(y))
//     }

//     public func mul(y: UInt8): UInt8 {
//         return this.wrappingMul(y)
//     }
//     public func mul(y: UInt16): UInt8 {
//         return this.wrappingMul(UInt8(y))
//     }
//     public func mul(y: UInt32): UInt8 {
//         return this.wrappingMul(UInt8(y))
//     }
//     public func mul(y: UInt64): UInt8 {
//         return this.wrappingMul(UInt8(y))
//     }

//     public func div(y: Int8): UInt8 {
//         return this.wrappingDiv(UInt8(y))
//     }
//     public func div(y: Int16): UInt8 {
//         return this.wrappingDiv(UInt8(y))
//     }
//     public func div(y: Int32): UInt8 {
//         return this.wrappingDiv(UInt8(y))
//     }
//     public func div(y: Int64): UInt8 {
//         return this.wrappingDiv(UInt8(y))
//     }

//     public func div(y: UInt8): UInt8 {
//         return this.wrappingDiv(y)
//     }
//     public func div(y: UInt16): UInt8 {
//         return this.wrappingDiv(UInt8(y))
//     }
//     public func div(y: UInt32): UInt8 {
//         return this.wrappingDiv(UInt8(y))
//     }
//     public func div(y: UInt64): UInt8 {
//         return this.wrappingDiv(UInt8(y))
//     }

//     public func mod(y: Int8): UInt8 {
//         return this.wrappingMod(UInt8(y))
//     }
//     public func mod(y: Int16): UInt8 {
//         return this.wrappingMod(UInt8(y))
//     }
//     public func mod(y: Int32): UInt8 {
//         return this.wrappingMod(UInt8(y))
//     }
//     public func mod(y: Int64): UInt8 {
//         return this.wrappingMod(UInt8(y))
//     }

//     public func mod(y: UInt8): UInt8 {
//         return this.wrappingMod(y)
//     }
//     public func mod(y: UInt16): UInt8 {
//         return this.wrappingMod(UInt8(y))
//     }
//     public func mod(y: UInt32): UInt8 {
//         return this.wrappingMod(UInt8(y))
//     }
//     public func mod(y: UInt64): UInt8 {
//         return this.wrappingMod(UInt8(y))
//     }

//     public func shl(y: Int8): UInt8 {
//         return this.wrappingShl(UInt8(y))
//     }
//     public func shl(y: Int16): UInt8 {
//         return this.wrappingShl(UInt8(y))
//     }
//     public func shl(y: Int32): UInt8 {
//         return this.wrappingShl(UInt8(y))
//     }
//     public func shl(y: Int64): UInt8 {
//         return this.wrappingShl(UInt8(y))
//     }

//     public func shl(y: UInt8): UInt8 {
//         return this.wrappingShl(y)
//     }
//     public func shl(y: UInt16): UInt8 {
//         return this.wrappingShl(UInt8(y))
//     }
//     public func shl(y: UInt32): UInt8 {
//         return this.wrappingShl(UInt8(y))
//     }
//     public func shl(y: UInt64): UInt8 {
//         return this.wrappingShl(UInt8(y))
//     }

//     public func shr(y: Int8): UInt8 {
//         return this.wrappingShr(UInt8(y))
//     }
//     public func shr(y: Int16): UInt8 {
//         return this.wrappingShr(UInt8(y))
//     }
//     public func shr(y: Int32): UInt8 {
//         return this.wrappingShr(UInt8(y))
//     }
//     public func shr(y: Int64): UInt8 {
//         return this.wrappingShr(UInt8(y))
//     }

//     public func shr(y: UInt8): UInt8 {
//         return this.wrappingShr(y)
//     }
//     public func shr(y: UInt16): UInt8 {
//         return this.wrappingShr(UInt8(y))
//     }
//     public func shr(y: UInt32): UInt8 {
//         return this.wrappingShr(UInt8(y))
//     }
//     public func shr(y: UInt64): UInt8 {
//         return this.wrappingShr(UInt8(y))
//     }

//     public func neg(): UInt8 {
//         return this.wrappingNeg()
//     }

//     public func inc(): UInt8 {
//         return this.wrappingInc()
//     }

//     public func dec(): UInt8 {
//         return this.wrappingDec()
//     }
// }

// extend UInt16 <: WrappingOpShort<UInt16> {
//     public func add(y: Int8): UInt16 {
//         return this.wrappingAdd(UInt16(y))
//     }
//     public func add(y: Int16): UInt16 {
//         return this.wrappingAdd(UInt16(y))
//     }
//     public func add(y: Int32): UInt16 {
//         return this.wrappingAdd(UInt16(y))
//     }
//     public func add(y: Int64): UInt16 {
//         return this.wrappingAdd(UInt16(y))
//     }

//     public func add(y: UInt8): UInt16 {
//         return this.wrappingAdd(UInt16(y))
//     }
//     public func add(y: UInt16): UInt16 {
//         return this.wrappingAdd(y)
//     }
//     public func add(y: UInt32): UInt16 {
//         return this.wrappingAdd(UInt16(y))
//     }
//     public func add(y: UInt64): UInt16 {
//         return this.wrappingAdd(UInt16(y))
//     }

//     public func sub(y: Int8): UInt16 {
//         return this.wrappingSub(UInt16(y))
//     }
//     public func sub(y: Int16): UInt16 {
//         return this.wrappingSub(UInt16(y))
//     }
//     public func sub(y: Int32): UInt16 {
//         return this.wrappingSub(UInt16(y))
//     }
//     public func sub(y: Int64): UInt16 {
//         return this.wrappingSub(UInt16(y))
//     }

//     public func sub(y: UInt8): UInt16 {
//         return this.wrappingSub(UInt16(y))
//     }
//     public func sub(y: UInt16): UInt16 {
//         return this.wrappingSub(y)
//     }
//     public func sub(y: UInt32): UInt16 {
//         return this.wrappingSub(UInt16(y))
//     }
//     public func sub(y: UInt64): UInt16 {
//         return this.wrappingSub(UInt16(y))
//     }

//     public func mul(y: Int8): UInt16 {
//         return this.wrappingMul(UInt16(y))
//     }
//     public func mul(y: Int16): UInt16 {
//         return this.wrappingMul(UInt16(y))
//     }
//     public func mul(y: Int32): UInt16 {
//         return this.wrappingMul(UInt16(y))
//     }
//     public func mul(y: Int64): UInt16 {
//         return this.wrappingMul(UInt16(y))
//     }

//     public func mul(y: UInt8): UInt16 {
//         return this.wrappingMul(UInt16(y))
//     }
//     public func mul(y: UInt16): UInt16 {
//         return this.wrappingMul(y)
//     }
//     public func mul(y: UInt32): UInt16 {
//         return this.wrappingMul(UInt16(y))
//     }
//     public func mul(y: UInt64): UInt16 {
//         return this.wrappingMul(UInt16(y))
//     }

//     public func div(y: Int8): UInt16 {
//         return this.wrappingDiv(UInt16(y))
//     }
//     public func div(y: Int16): UInt16 {
//         return this.wrappingDiv(UInt16(y))
//     }
//     public func div(y: Int32): UInt16 {
//         return this.wrappingDiv(UInt16(y))
//     }
//     public func div(y: Int64): UInt16 {
//         return this.wrappingDiv(UInt16(y))
//     }

//     public func div(y: UInt8): UInt16 {
//         return this.wrappingDiv(UInt16(y))
//     }
//     public func div(y: UInt16): UInt16 {
//         return this.wrappingDiv(y)
//     }
//     public func div(y: UInt32): UInt16 {
//         return this.wrappingDiv(UInt16(y))
//     }
//     public func div(y: UInt64): UInt16 {
//         return this.wrappingDiv(UInt16(y))
//     }

//     public func mod(y: Int8): UInt16 {
//         return this.wrappingMod(UInt16(y))
//     }
//     public func mod(y: Int16): UInt16 {
//         return this.wrappingMod(UInt16(y))
//     }
//     public func mod(y: Int32): UInt16 {
//         return this.wrappingMod(UInt16(y))
//     }
//     public func mod(y: Int64): UInt16 {
//         return this.wrappingMod(UInt16(y))
//     }

//     public func mod(y: UInt8): UInt16 {
//         return this.wrappingMod(UInt16(y))
//     }
//     public func mod(y: UInt16): UInt16 {
//         return this.wrappingMod(y)
//     }
//     public func mod(y: UInt32): UInt16 {
//         return this.wrappingMod(UInt16(y))
//     }
//     public func mod(y: UInt64): UInt16 {
//         return this.wrappingMod(UInt16(y))
//     }

//     public func shl(y: Int8): UInt16 {
//         return this.wrappingShl(UInt16(y))
//     }
//     public func shl(y: Int16): UInt16 {
//         return this.wrappingShl(UInt16(y))
//     }
//     public func shl(y: Int32): UInt16 {
//         return this.wrappingShl(UInt16(y))
//     }
//     public func shl(y: Int64): UInt16 {
//         return this.wrappingShl(UInt16(y))
//     }

//     public func shl(y: UInt8): UInt16 {
//         return this.wrappingShl(UInt16(y))
//     }
//     public func shl(y: UInt16): UInt16 {
//         return this.wrappingShl(y)
//     }
//     public func shl(y: UInt32): UInt16 {
//         return this.wrappingShl(UInt16(y))
//     }
//     public func shl(y: UInt64): UInt16 {
//         return this.wrappingShl(UInt16(y))
//     }

//     public func shr(y: Int8): UInt16 {
//         return this.wrappingShr(UInt16(y))
//     }
//     public func shr(y: Int16): UInt16 {
//         return this.wrappingShr(UInt16(y))
//     }
//     public func shr(y: Int32): UInt16 {
//         return this.wrappingShr(UInt16(y))
//     }
//     public func shr(y: Int64): UInt16 {
//         return this.wrappingShr(UInt16(y))
//     }

//     public func shr(y: UInt8): UInt16 {
//         return this.wrappingShr(UInt16(y))
//     }
//     public func shr(y: UInt16): UInt16 {
//         return this.wrappingShr(y)
//     }
//     public func shr(y: UInt32): UInt16 {
//         return this.wrappingShr(UInt16(y))
//     }
//     public func shr(y: UInt64): UInt16 {
//         return this.wrappingShr(UInt16(y))
//     }

//     public func neg(): UInt16 {
//         return this.wrappingNeg()
//     }

//     public func inc(): UInt16 {
//         return this.wrappingInc()
//     }

//     public func dec(): UInt16 {
//         return this.wrappingDec()
//     }
// }

// extend UInt32 <: WrappingOpShort<UInt32> {
//     public func add(y: Int8): UInt32 {
//         return this.wrappingAdd(UInt32(y))
//     }
//     public func add(y: Int16): UInt32 {
//         return this.wrappingAdd(UInt32(y))
//     }
//     public func add(y: Int32): UInt32 {
//         return this.wrappingAdd(UInt32(y))
//     }
//     public func add(y: Int64): UInt32 {
//         return this.wrappingAdd(UInt32(y))
//     }

//     public func add(y: UInt8): UInt32 {
//         return this.wrappingAdd(UInt32(y))
//     }
//     public func add(y: UInt16): UInt32 {
//         return this.wrappingAdd(UInt32(y))
//     }
//     public func add(y: UInt32): UInt32 {
//         return this.wrappingAdd(y)
//     }
//     public func add(y: UInt64): UInt32 {
//         return this.wrappingAdd(UInt32(y))
//     }

//     public func sub(y: Int8): UInt32 {
//         return this.wrappingSub(UInt32(y))
//     }
//     public func sub(y: Int16): UInt32 {
//         return this.wrappingSub(UInt32(y))
//     }
//     public func sub(y: Int32): UInt32 {
//         return this.wrappingSub(UInt32(y))
//     }
//     public func sub(y: Int64): UInt32 {
//         return this.wrappingSub(UInt32(y))
//     }

//     public func sub(y: UInt8): UInt32 {
//         return this.wrappingSub(UInt32(y))
//     }
//     public func sub(y: UInt16): UInt32 {
//         return this.wrappingSub(UInt32(y))
//     }
//     public func sub(y: UInt32): UInt32 {
//         return this.wrappingSub(y)
//     }
//     public func sub(y: UInt64): UInt32 {
//         return this.wrappingSub(UInt32(y))
//     }

//     public func mul(y: Int8): UInt32 {
//         return this.wrappingMul(UInt32(y))
//     }
//     public func mul(y: Int16): UInt32 {
//         return this.wrappingMul(UInt32(y))
//     }
//     public func mul(y: Int32): UInt32 {
//         return this.wrappingMul(UInt32(y))
//     }
//     public func mul(y: Int64): UInt32 {
//         return this.wrappingMul(UInt32(y))
//     }

//     public func mul(y: UInt8): UInt32 {
//         return this.wrappingMul(UInt32(y))
//     }
//     public func mul(y: UInt16): UInt32 {
//         return this.wrappingMul(UInt32(y))
//     }
//     public func mul(y: UInt32): UInt32 {
//         return this.wrappingMul(y)
//     }
//     public func mul(y: UInt64): UInt32 {
//         return this.wrappingMul(UInt32(y))
//     }

//     public func div(y: Int8): UInt32 {
//         return this.wrappingDiv(UInt32(y))
//     }
//     public func div(y: Int16): UInt32 {
//         return this.wrappingDiv(UInt32(y))
//     }
//     public func div(y: Int32): UInt32 {
//         return this.wrappingDiv(UInt32(y))
//     }
//     public func div(y: Int64): UInt32 {
//         return this.wrappingDiv(UInt32(y))
//     }

//     public func div(y: UInt8): UInt32 {
//         return this.wrappingDiv(UInt32(y))
//     }
//     public func div(y: UInt16): UInt32 {
//         return this.wrappingDiv(UInt32(y))
//     }
//     public func div(y: UInt32): UInt32 {
//         return this.wrappingDiv(y)
//     }
//     public func div(y: UInt64): UInt32 {
//         return this.wrappingDiv(UInt32(y))
//     }

//     public func mod(y: Int8): UInt32 {
//         return this.wrappingMod(UInt32(y))
//     }
//     public func mod(y: Int16): UInt32 {
//         return this.wrappingMod(UInt32(y))
//     }
//     public func mod(y: Int32): UInt32 {
//         return this.wrappingMod(UInt32(y))
//     }
//     public func mod(y: Int64): UInt32 {
//         return this.wrappingMod(UInt32(y))
//     }

//     public func mod(y: UInt8): UInt32 {
//         return this.wrappingMod(UInt32(y))
//     }
//     public func mod(y: UInt16): UInt32 {
//         return this.wrappingMod(UInt32(y))
//     }
//     public func mod(y: UInt32): UInt32 {
//         return this.wrappingMod(y)
//     }
//     public func mod(y: UInt64): UInt32 {
//         return this.wrappingMod(UInt32(y))
//     }

//     public func shl(y: Int8): UInt32 {
//         return this.wrappingShl(UInt32(y))
//     }
//     public func shl(y: Int16): UInt32 {
//         return this.wrappingShl(UInt32(y))
//     }
//     public func shl(y: Int32): UInt32 {
//         return this.wrappingShl(UInt32(y))
//     }
//     public func shl(y: Int64): UInt32 {
//         return this.wrappingShl(UInt32(y))
//     }

//     public func shl(y: UInt8): UInt32 {
//         return this.wrappingShl(UInt32(y))
//     }
//     public func shl(y: UInt16): UInt32 {
//         return this.wrappingShl(UInt32(y))
//     }
//     public func shl(y: UInt32): UInt32 {
//         return this.wrappingShl(y)
//     }
//     public func shl(y: UInt64): UInt32 {
//         return this.wrappingShl(UInt32(y))
//     }

//     public func shr(y: Int8): UInt32 {
//         return this.wrappingShr(UInt32(y))
//     }
//     public func shr(y: Int16): UInt32 {
//         return this.wrappingShr(UInt32(y))
//     }
//     public func shr(y: Int32): UInt32 {
//         return this.wrappingShr(UInt32(y))
//     }
//     public func shr(y: Int64): UInt32 {
//         return this.wrappingShr(UInt32(y))
//     }

//     public func shr(y: UInt8): UInt32 {
//         return this.wrappingShr(UInt32(y))
//     }
//     public func shr(y: UInt16): UInt32 {
//         return this.wrappingShr(UInt32(y))
//     }
//     public func shr(y: UInt32): UInt32 {
//         return this.wrappingShr(y)
//     }
//     public func shr(y: UInt64): UInt32 {
//         return this.wrappingShr(UInt32(y))
//     }

//     public func neg(): UInt32 {
//         return this.wrappingNeg()
//     }

//     public func inc(): UInt32 {
//         return this.wrappingInc()
//     }

//     public func dec(): UInt32 {
//         return this.wrappingDec()
//     }
// }

// extend UInt64 <: WrappingOpShort<UInt64> {
//     public func add(y: Int8): UInt64 {
//         return this.wrappingAdd(UInt64(y))
//     }
//     public func add(y: Int16): UInt64 {
//         return this.wrappingAdd(UInt64(y))
//     }
//     public func add(y: Int32): UInt64 {
//         return this.wrappingAdd(UInt64(y))
//     }
//     public func add(y: Int64): UInt64 {
//         return this.wrappingAdd(UInt64(y))
//     }

//     public func add(y: UInt8): UInt64 {
//         return this.wrappingAdd(UInt64(y))
//     }
//     public func add(y: UInt16): UInt64 {
//         return this.wrappingAdd(UInt64(y))
//     }
//     public func add(y: UInt32): UInt64 {
//         return this.wrappingAdd(UInt64(y))
//     }
//     public func add(y: UInt64): UInt64 {
//         return this.wrappingAdd(y)
//     }

//     public func sub(y: Int8): UInt64 {
//         return this.wrappingSub(UInt64(y))
//     }
//     public func sub(y: Int16): UInt64 {
//         return this.wrappingSub(UInt64(y))
//     }
//     public func sub(y: Int32): UInt64 {
//         return this.wrappingSub(UInt64(y))
//     }
//     public func sub(y: Int64): UInt64 {
//         return this.wrappingSub(UInt64(y))
//     }

//     public func sub(y: UInt8): UInt64 {
//         return this.wrappingSub(UInt64(y))
//     }
//     public func sub(y: UInt16): UInt64 {
//         return this.wrappingSub(UInt64(y))
//     }
//     public func sub(y: UInt32): UInt64 {
//         return this.wrappingSub(UInt64(y))
//     }
//     public func sub(y: UInt64): UInt64 {
//         return this.wrappingSub(y)
//     }

//     public func mul(y: Int8): UInt64 {
//         return this.wrappingMul(UInt64(y))
//     }
//     public func mul(y: Int16): UInt64 {
//         return this.wrappingMul(UInt64(y))
//     }
//     public func mul(y: Int32): UInt64 {
//         return this.wrappingMul(UInt64(y))
//     }
//     public func mul(y: Int64): UInt64 {
//         return this.wrappingMul(UInt64(y))
//     }

//     public func mul(y: UInt8): UInt64 {
//         return this.wrappingMul(UInt64(y))
//     }
//     public func mul(y: UInt16): UInt64 {
//         return this.wrappingMul(UInt64(y))
//     }
//     public func mul(y: UInt32): UInt64 {
//         return this.wrappingMul(UInt64(y))
//     }
//     public func mul(y: UInt64): UInt64 {
//         return this.wrappingMul(y)
//     }

//     public func div(y: Int8): UInt64 {
//         return this.wrappingDiv(UInt64(y))
//     }
//     public func div(y: Int16): UInt64 {
//         return this.wrappingDiv(UInt64(y))
//     }
//     public func div(y: Int32): UInt64 {
//         return this.wrappingDiv(UInt64(y))
//     }
//     public func div(y: Int64): UInt64 {
//         return this.wrappingDiv(UInt64(y))
//     }

//     public func div(y: UInt8): UInt64 {
//         return this.wrappingDiv(UInt64(y))
//     }
//     public func div(y: UInt16): UInt64 {
//         return this.wrappingDiv(UInt64(y))
//     }
//     public func div(y: UInt32): UInt64 {
//         return this.wrappingDiv(UInt64(y))
//     }
//     public func div(y: UInt64): UInt64 {
//         return this.wrappingDiv(y)
//     }

//     public func mod(y: Int8): UInt64 {
//         return this.wrappingMod(UInt64(y))
//     }
//     public func mod(y: Int16): UInt64 {
//         return this.wrappingMod(UInt64(y))
//     }
//     public func mod(y: Int32): UInt64 {
//         return this.wrappingMod(UInt64(y))
//     }
//     public func mod(y: Int64): UInt64 {
//         return this.wrappingMod(UInt64(y))
//     }

//     public func mod(y: UInt8): UInt64 {
//         return this.wrappingMod(UInt64(y))
//     }
//     public func mod(y: UInt16): UInt64 {
//         return this.wrappingMod(UInt64(y))
//     }
//     public func mod(y: UInt32): UInt64 {
//         return this.wrappingMod(UInt64(y))
//     }
//     public func mod(y: UInt64): UInt64 {
//         return this.wrappingMod(y)
//     }

//     public func shl(y: Int8): UInt64 {
//         return this.wrappingShl(UInt64(y))
//     }
//     public func shl(y: Int16): UInt64 {
//         return this.wrappingShl(UInt64(y))
//     }
//     public func shl(y: Int32): UInt64 {
//         return this.wrappingShl(UInt64(y))
//     }
//     public func shl(y: Int64): UInt64 {
//         return this.wrappingShl(UInt64(y))
//     }

//     public func shl(y: UInt8): UInt64 {
//         return this.wrappingShl(UInt64(y))
//     }
//     public func shl(y: UInt16): UInt64 {
//         return this.wrappingShl(UInt64(y))
//     }
//     public func shl(y: UInt32): UInt64 {
//         return this.wrappingShl(UInt64(y))
//     }
//     public func shl(y: UInt64): UInt64 {
//         return this.wrappingShl(y)
//     }

//     public func shr(y: Int8): UInt64 {
//         return this.wrappingShr(UInt64(y))
//     }
//     public func shr(y: Int16): UInt64 {
//         return this.wrappingShr(UInt64(y))
//     }
//     public func shr(y: Int32): UInt64 {
//         return this.wrappingShr(UInt64(y))
//     }
//     public func shr(y: Int64): UInt64 {
//         return this.wrappingShr(UInt64(y))
//     }

//     public func shr(y: UInt8): UInt64 {
//         return this.wrappingShr(UInt64(y))
//     }
//     public func shr(y: UInt16): UInt64 {
//         return this.wrappingShr(UInt64(y))
//     }
//     public func shr(y: UInt32): UInt64 {
//         return this.wrappingShr(UInt64(y))
//     }
//     public func shr(y: UInt64): UInt64 {
//         return this.wrappingShr(y)
//     }

//     public func neg(): UInt64 {
//         return this.wrappingNeg()
//     }

//     public func inc(): UInt64 {
//         return this.wrappingInc()
//     }

//     public func dec(): UInt64 {
//         return this.wrappingDec()
//     }
// }
