package hashlib4cj.crypto.tiger

import hashlib4cj.*
import hashlib4cj.toolkit.*
public class Tiger3Rounds <: Tiger {
    public init() {
        super(Rounds3)
        initialize()
    }
}