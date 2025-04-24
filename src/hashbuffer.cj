package hashlib4cj

public class HashBuffer <: ToString {
    private var buffer: Array<UInt8>
    private var pos: Int = 0

    protected init(length: Int) {
        buffer = Array<UInt8>(length, repeat: 0)
        initialize()
    }

    public func initialize(): Unit {
        pos = 0
    }

    public func getBytes(): Array<UInt8> {
        pos = 0
        return buffer.clone()
    }
    public func getBytesZeroPadded(): Array<UInt8> {
        let zeros = buffer.size - pos
        if (zeros > 0) {
            buffer[pos..buffer.size].fill(0)
        }
        pos = 0
        return buffer
    }

    @OverflowWrapping
    public func feed(
        data: Array<UInt8>,
        startIndex: Int,
        length: Int,
        processed: UInt64
    ): (Bool, Int, Int, UInt64) {
        if (data.isEmpty() || length == 0) {
            return (false, 0, 0, 0)
        }
        let copyLen = min(buffer.size - pos, length)
        data.copyTo(
            buffer,
            startIndex,
            pos,
            copyLen
        )
        pos += copyLen
        return (isFull, startIndex + copyLen, length - copyLen, processed + UInt64(copyLen))
    }

    @OverflowWrapping
    public func feed(data: Array<UInt8>, length: Int): Bool {

        if (data.isEmpty() || length == 0) {
            return false
        }

        let copyLen = min(buffer.size - pos, length)
        data.copyTo(buffer, 0, pos, copyLen)
        pos += copyLen
        return isFull
    }

    public prop isEmpty: Bool {
        get() {
            pos == 0
        }
    }
    
    public prop position: Int {
        get() {
            pos
        }
    }

    public prop capacity: Int {
        get() {
            buffer.size
        }
    }

    public prop isFull: Bool {
        get() {
            pos == buffer.size
        }
    }

    public override func toString(): String {
        return "HashBuffer[capacity=${capacity}, pos=${pos}, empty=${isEmpty}]"
    }
}
