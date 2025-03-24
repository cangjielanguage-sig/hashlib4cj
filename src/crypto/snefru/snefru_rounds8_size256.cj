package hashlib4cj.crypto.snefru

import hashlib4cj.*
import hashlib4cj.toolkit.*

public class SnefruRounds8Size256 <: Snefru {
    public init() {
        super(HashRounds.Rounds8, HashSize.HashSize256)
        initialize()
    }
}