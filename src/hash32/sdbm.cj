package hashlib4cj.hash32

import hashlib4cj.*

public class SDBM <: Hash & IHash32 & IBlockHash {
    private var currentHash: UInt32 = 0

    public init() {
        super(4, 1)
    }

    public override func initialize(): Unit {
        currentHash = 0
    }

    @OverflowWrapping
    public override func transformBytes(bytes: Array<UInt8>, index: Int, length: Int): Unit {
        // debug.assert(index >= 0 && length >= 0)
        // debug.assert(index + length <= bytes.size)
        if (index < 0 || length < 0 || index + length > bytes.size) {
            throw Exception("Invalid index or length")
        }
        for (i in index..(index + length)) {
            //TODO
            let temp = (currentHash << 6) + (currentHash << 16) + UInt32(bytes[i]) - (currentHash)
            currentHash ^= UInt32(temp & 0xffffffff)
        }
    }

    public override func transformFinal(): HashResult {
        return HashResult(currentHash)
    }
}
