package hashlib4cj.toolkit

@OverflowWrapping
public func toIndex(index: UInt32): Int64 {
    Int64(UInt8(index))
}

@OverflowWrapping
public func toIndex(index: UInt64): Int64 {
    Int64(UInt8(index))
}

@OverflowWrapping
public func maskToByte(index: UInt32): UInt32 {
    UInt32(UInt8(index))
}

@OverflowWrapping
public func maskToByte(index: UInt64): UInt64 {
    UInt64(UInt8(index))
}
