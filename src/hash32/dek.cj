package hashlib4cj.hash32

import hashlib4cj.*
import hashlib4cj.extensions

public class DEK <: MultipleTransformNonBlock & IHash32 {
    public init() {
        super(4, 1)
    }

    public override func computeAggregatedBytes(bytes: Array<Byte>): HashResult {
        var hash = UInt32(bytes.size)
        for (byte in bytes) {
            hash = (hash.shl(5)) ^ (hash.shr(27)) ^ UInt32(byte)
        }
        return HashResult(hash)
    }
}
