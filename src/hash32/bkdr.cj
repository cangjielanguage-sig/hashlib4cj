package hashlib4cj.hash32

import hashlib4cj.*
import std.math.numeric.BigInt

public class BKDR <: Hash & IHash32 & IBlockHash {
    var bkdrHash: UInt32 = 0
    let seed: UInt64 = 131

    public BKDR() {
        super(4, 1)
    }

    public override func initialize(): Unit {
        bkdrHash = 0
    }

    public override func transformFinal(): HashResult {
        return HashResult(bkdrHash)
    }

    public override func transformBytes(bytes: Array<UInt8>, index: Int, length: Int): Unit {
        if (index < 0 || length < 0 || index + length > bytes.size || index + length < 0) {
            throw Exception("Invalid index or length")
        }
        var _index = index
        for (_ in 0..length) {
            let temp = UInt64(bkdrHash) * seed + UInt64(bytes[_index])
            bkdrHash = UInt32(temp & 0xFFFFFFFF)
            _index++
        }
        // try {

        // } catch (e: OverflowException) {
        //     println(e.toString())
        //     // println("bernsteinHash: ${bernsteinHash}")
        //     // println("index: ${_index},length: ${length}")
        // }
    }
}
