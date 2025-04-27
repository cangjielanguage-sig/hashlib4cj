package hashlib4cj.crypto.sha3.echo

import hashlib4cj.*
import hashlib4cj.toolkit.*

public class Echo256 <: Echo256Base {
    public init() {
        super(HashSize256)
        initialize()
    }
}
