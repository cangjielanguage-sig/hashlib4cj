package hashlib4cj.crypto.sha3.blue_midnight_wish

public class BlueMidnightWish384 <: BlueMidnightWish512Base {
    public init() {
        super(HashSize384)
        initialize()
    }
}