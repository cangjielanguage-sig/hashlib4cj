package hashlib4cj.hash64

import hashlib4cj.*
import hashlib4cj.toolkit.*

public class FNV64 <: Hash & IHash64 & IBlockHash {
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
            hash = (hash * 1099511628211) ^ (UInt64(data[i]))
        }
    }

    public override func transformFinal(): HashResult {
        return HashResult(hash)
    }
}
