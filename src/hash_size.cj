package hashlib4cj

public enum HashSize {
    | HashSize128
    | HashSize160
    | HashSize192
    | HashSize224
    | HashSize256
    | HashSize384
    | HashSize512
    public func getInt(): Int64 {
        match (this) {
            case HashSize128 => 16
            case HashSize160 => 20
            case HashSize192 => 24
            case HashSize224 => 28
            case HashSize256 => 32
            case HashSize384 => 48
            case HashSize512 => 64
        }
    }
}