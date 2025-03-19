package hashlib4cj.crypto.sha3.luffa

import hashlib4cj.*
import hashlib4cj.toolkit.*
public class Luffa512 <: Luffa256Base {
    public init() {
        super(HashSize512)
        initialize()
    }
}