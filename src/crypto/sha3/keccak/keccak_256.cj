package hashlib4cj.crypto.sha3.keccak

import hashlib4cj.*
import hashlib4cj.toolkit.*
public class Keccak256 <: KeccakBase {
    public init() {
        super(HashSize256)
        initialize()
    }
}