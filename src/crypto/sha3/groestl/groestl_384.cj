package hashlib4cj.crypto.sha3.groestl

public class Groestl384 <: Groestl512Base {
    public init() {
        super(HashSize384)
        initialize()
    }
}