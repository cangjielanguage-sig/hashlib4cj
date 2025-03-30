package hashlib4cj.crypto.sha3.groestl

public class Groestl224 <: Groestl256Base {
    public init() {
        super(HashSize224)
        initialize()
    }
}