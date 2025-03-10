package hashlib4cj.hash32

import hashlib4cj.*
import std.math.numeric.BigInt

public class DJB <: Hash & IHash32 & IBlockHash {
    var djbHash: UInt32 = 5381

    public DJB() {
        super(4, 1)
    }

    public override func initialize(): Unit {
        djbHash = 5381
    }

    @OverflowWrapping
    public override func transformBytes(bytes: Array<UInt8>, index: Int, length: Int): Unit {
        if (index < 0 || length < 0 || index + length > bytes.size || index + length < 0) {
            throw Exception("Invalid index or length")
        }

        for (i in 0..length) {
            //let temp = (djbHash << 5) + (djbHash) + UInt32(bytes[index + i])
            djbHash = (djbHash << 5) + (djbHash) + UInt32(bytes[index + i])
        }
    }

    public override func transformFinal(): HashResult {
        return HashResult(djbHash)
    }
}