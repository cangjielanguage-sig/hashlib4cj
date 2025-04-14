package hashlib4cj.checksum.crc_32

public class CRC32CASTAGNOLI <: CRC32 {
    public init() {
        // super(CRC32Polynomials.Castagnoli)
        super.generateCRCTable(CRC32Polynomials.Castagnoli)
    }
}