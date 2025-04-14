package hashlib4cj.checksum.crc_32

public class CRC32IEEE <: CRC32 {
    public init() {
        // super(CRC32Polynomials.IEEE_802_3)
        super.generateCRCTable(CRC32Polynomials.IEEE_802_3)
    }
}