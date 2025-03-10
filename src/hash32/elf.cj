package hashlib4cj.hash32

import hashlib4cj.*
import std.math.numeric.*
import hashlib4cj.extensions
// TODO 需要补充单元测试，对于算法的测试需要进行统一构建，等待bug修复完毕后进行
public class ELF <: Hash & IHash32 & IBlockHash {
    var currentHash: UInt32 = 0

    public func initialize(): Unit {
        currentHash = 0
    }

    public ELF() {
        super(4, 1)
    }

    public override func transformFinal(): HashResult {
        HashResult(currentHash)
    }

    @OverflowWrapping
    public override func transformBytes(bytes: Array<UInt8>, index: Int64, length: Int64): Unit {
        if (length < 0) {
            throw Exception("The length cannot be negative")
        }
        if (index < 0) {
            throw Exception("The index cannot be negative")
        }
        if (bytes.size < index + length) {
            throw Exception("The index and length must refer to a valid memory range")
        }
        for (i in 0..length) {
            currentHash = UInt32(bytes[i + index]) + (currentHash >> 4)
            let highBits = UInt32(bytes[i + index]) + (currentHash >> 4)
            if (highBits != 0) {
                currentHash ^= highBits >> 24
            }
            currentHash &= !(highBits)
        }
    }
}
