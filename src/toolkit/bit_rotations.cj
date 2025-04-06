package hashlib4cj.toolkit

@OverflowWrapping
public func rotateLeft(value: UInt64, offset: Int): UInt64 {
    match (offset % 64) {
        case 0 => value
        case shift => (value << shift) | (value >> (64 - shift))
    }
}

@OverflowWrapping
public func rotateRight(value: UInt64, offset: Int): UInt64 {
    match (offset % 64) {
        case 0 => value
        case shift => (value >> shift) | (value << (64 - shift))
    }
}

@OverflowWrapping
public func rotateLeft(value: UInt32, offset: Int): UInt32 {
    match (offset % 32) {
        case 0 => return value
        case shift => (value << (shift % 32)) | (value >> (32 - (shift % 32)))
    }
}

@OverflowWrapping
public func rotateRight(value: UInt32, offset: Int): UInt32 {
    match (offset % 32) {
        case 0 => return value
        case shift => (value >> shift) | (value << (32 - shift))
    }
}
