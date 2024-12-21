package hashlib4cj

internal abstract class Hash <: IHash {
    private var _name: String
    private var _hashSize: Int64
    public static let BUFFER_SIZE: Int64 = 64 * 1024

    public init(name: String, hashSize: Int64) {
        this._name = name
        this._hashSize = hashSize
    }

    public prop name: String {
        get() {
            _name
        }
    }

    public prop hashSize: Int64 {
        get() {
            _hashSize
        }
    }

    public func computeBytes(data: Array<Byte>): HashResult {
        initialize()
        transformArray(data)
        let result = transformFinal()
        initialize()
        result
    }
}
