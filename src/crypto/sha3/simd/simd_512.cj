package hashlib4cj.crypto.sha3.simd

public class SIMD512 <: SIMD512Base {
    public init() {
        super(HashSize512)
        initialize()
    }
}