package hashlib4cj.hash32

import hashlib4cj.*
import hashlib4cj.extensions

public class FNV <: Hash & IHash32 & IBlockHash {
    private var currentHash: UInt32 = 0
    private let FNV_PRIME: UInt32 = 16777619
    private let FNV_BASIS: UInt32 = 2166136261

    public init() {
        super(4, 1)
    }

    public override func initialize(): Unit {
        currentHash = FNV_BASIS
    }

    @OverflowWrapping
    public override func transformBytes(bytes: Array<UInt8>, index: Int, length: Int): Unit {
        if (index < 0 || length < 0 || index + length > bytes.size) {
            throw Exception("Invalid index or length")
        }

        for (i in index..(index + length)) {
            // 64位中间计算防止溢出
            //let hashTemp = currentHash.mul(FNV_PRIME) ^ UInt32(bytes[i])
            // 强制截断为32位
            currentHash = (currentHash*FNV_PRIME) ^ UInt32(bytes[i])
        }
    }

    public override func transformFinal(): HashResult {
        return HashResult(currentHash)
    }
}