package hashlib4cj.toolkit

public func rotateLeft(value: UInt32, offset: Int): UInt32 {
    (value << offset) | (value >> (32 - offset))
}

public func rotateRight(value: UInt32, offset: Int): UInt32 {
    (value >> offset) | (value << (32 - offset))
}
