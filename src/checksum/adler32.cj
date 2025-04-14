package hashlib4cj.checksum

import hashlib4cj.*
import hashlib4cj.toolkit.*

public class Adler32 <: Hash & IChecksum & IBlockHash & IHash32 {
    private let MOD_ADLER = 65521u32
    private var a: UInt32 = 1u32
    private var b: UInt32 = 0u32

    public init() {
        super(4, 1)
    }

    public override func initialize() {
        a = 1u32
        b = 0u32
    }

    @OverflowWrapping
    public override func transformBytes(data: Array<Byte>, index: Int, length: Int) {
        // 参数校验
        if (index < 0 || length < 0 || index + length > data.size) {
            throw Exception("Invalid parameters")
        }

        for (i in index..index + length) {
            a = (a + UInt32(data[i])) % MOD_ADLER
            b = (b + a) % MOD_ADLER
        }
    }

    @OverflowWrapping
    public override func transformFinal(): HashResult {
        return HashResult((b << 16) | a)
    }
}