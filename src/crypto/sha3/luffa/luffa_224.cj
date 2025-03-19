package hashlib4cj.crypto.sha3.luffa

import hashlib4cj.*
import hashlib4cj.toolkit.*

public class Luffa224 <: Luffa256Base {
    public init() {
        super(HashSize224)
        initialize()
    }
}