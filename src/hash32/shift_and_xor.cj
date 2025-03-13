package hashlib4cj.hash32

import hashlib4cj.*

public class ShiftAndXor <: Hash & IHash32 & IBlockHash {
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
            //let temp = UInt64(currentHash << 5) + UInt64(currentHash >> 2) + UInt64(bytes[i])
            currentHash ^= (currentHash << 5) + (currentHash >> 2) + UInt32(bytes[i])
            // let hashTemp = UInt64(currentHash) * UInt64(a) + UInt64(bytes[currentIndex])
            // let aTemp = UInt64(a) * UInt64(B)

            // currentHash = UInt32(hashTemp & 0xFFFFFFFF)
            // a = UInt32(aTemp & 0xFFFFFFFF)
            // currentIndex += 1
        }
    }

    public override func transformFinal(): HashResult {
        return HashResult(currentHash)
    }
}
