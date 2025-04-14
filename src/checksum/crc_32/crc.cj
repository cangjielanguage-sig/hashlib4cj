package hashlib4cj.checksum.crc_32

import hashlib4cj.*

internal open class CRC32 <: Hash & IChecksum & IBlockHash & IHash32 {
    private var crcTable = Array<UInt32>(256, repeat: 0u32)
    private var currentHash: UInt32 = 0
    private let initialValue: UInt32
    private let finalXor: UInt32

    public init(initialValue!: UInt32 = 0xFFFFFFFFu32, finalXor!: UInt32 = 0xFFFFFFFFu32) {
        super(4, 1)
        this.initialValue = initialValue
        this.finalXor = finalXor
        // generateCRCTable(polynomial)
    }

    @OverflowWrapping
    protected func generateCRCTable(poly: UInt32) {
        for (i in 0..256) {
            var crc = UInt32(i)
            for (_ in 0..8) {
                if ((crc & 1u32) == 1u32) {
                    crc = (crc >> 1) ^ poly
                } else {
                    crc = crc >> 1
                }
            }
            crcTable[Int64(i)] = crc
        }
    }

    public override func initialize() {
        currentHash = initialValue
    }

    @OverflowWrapping
    public override func transformBytes(data: Array<Byte>, index: Int, length: Int) {

        var remaining = length
        var currentIndex = index
        while (remaining > 0) {
            let byte = data[currentIndex]
            let tableIndex = Int64(UInt8(currentHash) ^ byte)
            currentHash = (currentHash >> 8) ^ crcTable[tableIndex]
            currentIndex += 1
            remaining -= 1
        }
    }

    public override func transformFinal(): HashResult {
        let finalHash = currentHash ^ finalXor
        return HashResult(finalHash)
    }
}