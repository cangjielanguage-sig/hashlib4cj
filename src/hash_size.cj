package hashlib4cj

public enum HashSize {
    | HashSize128(Int64)
    | HashSize160(Int64)
    | HashSize192(Int64)
    | HashSize224(Int64)
    | HashSize256(Int64)
    | HashSize384(Int64)
    | HashSize512(Int64)
    public func getNum(): Int64 {
        match (this) {
            case HashSize128(v) => 16
            case HashSize160(v) => 20
            case HashSize192(v) => 24
            case HashSize224(v) => 28
            case HashSize256(v) => 32
            case HashSize384(v) => 48
            case HashSize512(v) => 64
        }
    }
}