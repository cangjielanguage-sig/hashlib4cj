package hashlib4cj.hash32

import hashlib4cj.*
import hashlib4cj.extensions

public class Bernstein <: Hash & IHash32 & IBlockHash {
    var bernsteinHash: UInt32 = 0

    public Bernstein() {
        super(4, 1)
    }

    public override func initialize(): Unit {
        bernsteinHash = 5381
    }

    public override func transformFinal(): HashResult {
        return HashResult(bernsteinHash)
    }

    @OverflowWrapping
    public override func transformBytes(bytes: Array<UInt8>, index: Int, length: Int): Unit {
        if (index < 0 || length < 0 || index + length > bytes.size || index + length < 0) {
            throw Exception("Invalid index or length")
        }
        // var _index = index
        for (i in index..(index + length)) {
            bernsteinHash = (bernsteinHash * 33) + UInt32(bytes[i])
            // _index++
        }
        // try {

        // } catch (e: OverflowException) {
        //     println(e.toString())
        //     // println("bernsteinHash: ${bernsteinHash}")
        //     // println("index: ${_index},length: ${length}")
        // }
    }
}
