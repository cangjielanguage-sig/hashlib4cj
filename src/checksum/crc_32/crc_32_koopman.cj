package hashlib4cj.checksum.crc_32

public class CRC32KOOPMAN<: CRC32 {
    public init() {
        super.generateCRCTable(CRC32Polynomials.Castagnoli)
    }
}