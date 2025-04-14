package hashlib4cj.checksum.crc_64

public class CRC64ECMA <: CRC64 {
    public init() {
        super.generateCRCTable(CRC64Polynomials.ECMA_182)
    }
}