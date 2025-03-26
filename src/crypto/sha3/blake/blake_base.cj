package hashlib4cj.crypto.sha3.blake

import hashlib4cj.*
import hashlib4cj.toolkit.*

internal abstract class BlakeBase <: BlockHash & ICryptoNotBuildIn{
    protected var nullt: Bool = false
    public init(hashSize: HashSize, blockSize: Int64) {
        super(hashSize.getInt(), blockSize)
        //initialize()
    }

    public open override func initialize(): Unit {
        nullt = false
        super.initialize()
    }
}
