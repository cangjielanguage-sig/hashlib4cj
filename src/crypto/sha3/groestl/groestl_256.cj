package hashlib4cj.crypto.sha3.groestl

import hashlib4cj.*
import hashlib4cj.toolkit.*

public class Groestl256 <: Groestl256Base {
    public init() {
        super(HashSize256)
        initialize()
    }
}