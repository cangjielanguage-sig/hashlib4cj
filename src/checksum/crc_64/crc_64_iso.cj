package hashlib4cj.checksum.crc_64

public class CRC64ISO <: CRC64 {
    public init() {
        super.generateCRCTable(CRC64Polynomials.ISO)
    }
}