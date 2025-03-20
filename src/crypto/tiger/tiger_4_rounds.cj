package hashlib4cj.crypto.tiger

import hashlib4cj.*
import hashlib4cj.toolkit.*
public class Tiger4Rounds <: Tiger {
    public init() {
        super(Rounds4)
        initialize()
    }
}