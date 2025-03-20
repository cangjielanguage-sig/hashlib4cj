package hashlib4cj

public enum HashRounds {
    | Rounds3
    | Rounds4
    | Rounds5
    | Rounds8
    public func getNum(): Int64 {
        match (this) {
            case Rounds3 => 3
            case Rounds4 => 4
            case Rounds5 => 5
            case Rounds8 => 8
        }
    }
}