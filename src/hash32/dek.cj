package hashlib4cj.hash32

import hashlib4cj.*

public class DEK <: MultipleTransformNonBlock & IHash32 {
    private var currentHash: UInt32 = 0

    public init() {
        super(4, 1)
    }

    public override func computeAggregatedBytes(bytes:Array<Byte>): HashResult {
        var hash = UInt32(bytes.size)
        for(byte in bytes) {
            hash = (hash << 5) ^ (hash>>27) ^ UInt32(byte)
        }
        return HashResult(currentHash)
    }
}
