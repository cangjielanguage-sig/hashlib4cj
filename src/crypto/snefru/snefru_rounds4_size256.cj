package hashlib4cj.crypto.snefru

import hashlib4cj.*
import hashlib4cj.toolkit.*

public class SnefruRounds4Size256 <: Snefru {
    public init() {
        super(HashRounds.Rounds4, HashSize.HashSize256)
        initialize()
    }
}