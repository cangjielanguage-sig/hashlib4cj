package hashlib4cj.hash32

import hashlib4cj.*
import std.math.numeric.BigInt

public class AP <: Hash {
    var hash: UInt32 = 0
    var index: Int = 0

    public AP() {
        super(4, 1)
    }

    public override func initialize(): Unit {
        hash = 0
        index = 0
    }
    public override func transformFinal(): HashResult {
        return HashResult(hash)
    }

    public override func transformBytes(bytes: Array<UInt8>, index: Int, length: Int): Unit {
        if (index < 0 || length < 0 || index + length > bytes.size || index + length < 0) {
            throw Exception("Invalid index or length")
        }
        hash = UInt32(index + length)
        //hash = 7909908
        // for (i in index..index + length - 1) {
        //     // hash ^= (index % 2 == 0) ? ((m_hash << 7) ^ bytes[i] ^ (m_hash >> 3)) :
        //     //     (!((hash << 11) ^ bytes[i] ^ (hash >> 5)))

        //     hash ^= match (this.index % 2 == 0) {
        //         case true => (hash << 7) ^ UInt32(bytes[i]) ^ (hash >> 3)
        //         case false => !(hash << 1) ^ UInt32(bytes[i]) ^ (hash >> 5)
        //     }
        //     this.index += 1
        // }
    }
}
