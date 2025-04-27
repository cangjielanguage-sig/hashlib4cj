package hashlib4cj

abstract class BlockHash <: Hash & IBlockHash {
    protected let buffer: HashBuffer
    protected var processedBytes: UInt64

    protected init(hashSize: Int64, blockSize: Int64, bufferSize!: Int64 = blockSize) {
        super(hashSize, blockSize)
        buffer = HashBuffer(bufferSize)
        processedBytes = 0
    }

    @OverflowWrapping
    public override open func transformBytes(
        data: Array<UInt8>,
        index: Int,
        length: Int
    ): Unit {
        if (length == 0) {
            return
        }
        var currentIndex = index
        var remaining = length
        if (!buffer.isEmpty) {
            var isFull = false
            (isFull, currentIndex, remaining, processedBytes) = buffer.feed(
                data,
                currentIndex,
                remaining,
                processedBytes
            )
            if (isFull) {
                transformBuffer()
            }
        }

        while (remaining >= buffer.capacity) {
            processedBytes += UInt64(buffer.capacity)
            transformBlock(data, currentIndex)
            currentIndex += buffer.capacity
            remaining -= buffer.capacity
        }

        if (remaining > 0) {
            (_, currentIndex, remaining, processedBytes) = buffer.feed(
                data,
                currentIndex,
                remaining,
                processedBytes
            )
        }
    }

    public open override func initialize(): Unit {
        buffer.initialize()
        processedBytes = 0
    }

    public override func transformFinal(): HashResult {
        finish()
        let result = getResult()
        initialize()
        return HashResult(result)
    }

    protected func transformBuffer(): Unit {
        transformBlock(buffer.getBytes(), 0)
    }

    protected func finish(): Unit
    protected func transformBlock(data: Array<UInt8>, index: Int): Unit
    protected func getResult(): Array<UInt8>
}
