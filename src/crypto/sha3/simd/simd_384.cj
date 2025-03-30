package hashlib4cj.crypto.sha3.simd

public class SIMD384 <: SIMD512Base {
    public init() {
        super(HashSize384)
        initialize()
    }
}