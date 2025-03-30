package hashlib4cj.crypto.sha3.simd

public class SIMD224 <: SIMD256Base {
    public init() {
        super(HashSize224)
        initialize()
    }
}