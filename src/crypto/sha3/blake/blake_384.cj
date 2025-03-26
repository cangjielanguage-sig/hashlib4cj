package hashlib4cj.crypto.sha3.blake

import hashlib4cj.*
import hashlib4cj.toolkit.*

public class Blake384 <: Blake512Base {
    public init() {
        super(HashSize384)
        initialize()
    }
}