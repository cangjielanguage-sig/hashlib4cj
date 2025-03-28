package hashlib4cj.crypto.sha3.blake

public class Blake224 <: Blake256Base {
    public init() {
        super(HashSize224)
        initialize()
    }
}