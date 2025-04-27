package hashlib4cj.crypto.sha3.echo

import hashlib4cj.*
import hashlib4cj.toolkit.*

public class Echo384 <: Echo512Base {
    public init() {
        super(HashSize384)
        initialize()
    }
}