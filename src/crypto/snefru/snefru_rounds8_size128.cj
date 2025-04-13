package hashlib4cj.crypto.snefru

import hashlib4cj.*

public class SnefruRounds8Size128 <: Snefru {
    public init() {
        super(HashRounds.Rounds8, HashSize.HashSize128)
        initialize()
    }
}