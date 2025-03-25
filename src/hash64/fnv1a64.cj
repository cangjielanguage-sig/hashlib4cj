package hashlib4cj.hash64

import hashlib4cj.*
import hashlib4cj.toolkit.*

public class FNV1a64 <: Hash & IHash64 & IBlockHash {
    private var hash: UInt64 = 0

    public init() {
        super(8, 1)
    }

    public override func initialize() {
        hash = 14695981039346656037
    }

    @OverflowWrapping
    public override func transformBytes(data: Array<Byte>, index: Int, length: Int) {
        for (i in index..index + length) {
            hash = (hash ^ UInt64(data[i])) * 1099511628211
        }
    }

    public override func transformFinal(): HashResult {
        return HashResult(hash)
    }
}
