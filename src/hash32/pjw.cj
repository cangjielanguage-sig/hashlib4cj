package hashlib4cj.hash32

import hashlib4cj.*
import hashlib4cj.extensions

public class PJW <: Hash & IHash32 & IBlockHash {
    private var bitsInUnsignedInt: Int32 = Int32(sizeOf<UInt32>()) * 8
    private let threeQuarters: Int32 = (bitsInUnsignedInt * 3) / 4
    private let oneEighth: Int32 = bitsInUnsignedInt / 8
    private let highBits: UInt32 = UInt32.Max << (bitsInUnsignedInt - oneEighth)

    private var currentHash: UInt32 = 0

    public init() {
        super(4, 1)
    }

    public override func initialize(): Unit {
        currentHash = 0
    }

    @OverflowWrapping
    public override func transformBytes(bytes: Array<UInt8>, index: Int, length: Int): Unit {
        if (index < 0 || length < 0 || index + length > bytes.size) {
            throw Exception("Invalid index or length")
        }

        for (i in index..(index + length)) {
            //currentHash = currentHash.shl(oneEighth).add(bytes[i])
            currentHash  = (currentHash << oneEighth) + UInt32(bytes[i])
            // currentHash = UInt32(temp & 0xFFFFFFFF)
            var test: UInt32 = UInt32(currentHash & highBits)
            if (test != 0) {
                //currentHash = currentHash ^ test.shr(UInt32(threeQuarters)) & !highBits
                currentHash = currentHash ^ (test>>threeQuarters) & !highBits
            }
        }
    }

    public override func transformFinal(): HashResult {
        return HashResult(currentHash)
    }
}