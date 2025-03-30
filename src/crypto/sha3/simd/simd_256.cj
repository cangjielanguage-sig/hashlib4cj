package hashlib4cj.crypto.sha3.simd

public class SIMD256 <: SIMD256Base {
    public init() {
        super(HashSize256)
        initialize()
    }
}