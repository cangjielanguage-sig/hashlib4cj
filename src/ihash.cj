package hashlib4cj

interface IHash {
    prop name: String

    prop blockSize: Int64

    prop hashSize: Int64

    func computeObject(data: Object): HashResult

    func computeByte(data: Byte): HashResult

    func computeRune(data: Rune): HashResult

    //TODO 补充更多

    func Initialize(): Unit

    func TransformBytes(data: Array<Byte>): Unit

    func TransformBytes(data: Array<Byte>, index: Int64): Unit

    func TransformBytes(data: Array<Byte>, index: Int64, length: Int64): Unit

    func Final(): Array<Byte>

    func TransformObject(data: Object): Unit

    func TransformByte(data: Byte): Unit
}
