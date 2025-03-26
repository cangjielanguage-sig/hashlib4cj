package hashlib4cj.crypto.sha3.blake

import hashlib4cj.*
import hashlib4cj.toolkit.*

public class Blake224 <: Blake256Base {
    public init() {
        super(HashSize224)
        initialize()
    }
}