package hashlib4cj.crypto.sha3.echo

import hashlib4cj.*
import hashlib4cj.toolkit.*

public class Echo512 <: Echo512Base {
    public init() {
        super(HashSize512)
        initialize()
    }
}
