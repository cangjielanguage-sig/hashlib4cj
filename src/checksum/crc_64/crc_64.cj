package hashlib4cj.checksum.crc_64

import hashlib4cj.*

internal open class CRC64 <: Hash & IChecksum & IBlockHash & IHash64 {
    private var crcTable = Array<UInt64>(256, repeat: 0u64)
    private var currentHash: UInt64 = 0u64
    private let initialValue: UInt64
    private let finalXor: UInt64

    public init(initialValue!: UInt64 = UInt64.Max, finalXor!: UInt64 = UInt64.Max) {
        super(8, 1)
        this.initialValue = initialValue
        this.finalXor = finalXor
        //generateCRCTable(poly: UInt64)
    }

    @OverflowWrapping
    protected func generateCRCTable(poly: UInt64) {
        for (i in 0..256) {
            var crc = UInt64(i)
            for (_ in 0..8) {
                if ((crc & 1u64) == 1u64) {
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
        // debug.assert(index >= 0, "Invalid index")
        // debug.assert(length >= 0, "Invalid length")
        // debug.assert(index + length <= data.count, "Index out of range")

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