package hashlib4cj

abstract class BlockHash <: Hash & IBlockHash {
    protected let buffer: HashBuffer
    protected var processedBytes: UInt64

    protected init(hashSize: Int64, blockSize: Int64, bufferSize!: Int64 = -1) {
        //默认值可以调整
        super(hashSize, blockSize)
        buffer = HashBuffer(match (bufferSize) {
            case -1 => blockSize
            case _ => bufferSize
        })
        processedBytes = 0
    }

    @OverflowWrapping
    public override open func transformBytes(
        data: Array<UInt8>,
        index: Int,
        length: Int
    ): Unit {
        // debug.assert(index >= 0 && length >= 0)
        // debug.assert(index + length <= data.size)
        //HACK 临时处理
        if (length == 0) {
            return
        }
        var currentIndex = index
        var remaining = length

        // 处理缓冲区残留数据
        if (!buffer.isEmpty) {
            var tempProcessed = processedBytes
            let (isFull, newIndex, newLength, newProcessed) = buffer.feed(
                data,
                currentIndex,
                remaining,
                tempProcessed
            )

            currentIndex = newIndex
            remaining = newLength
            processedBytes = newProcessed

            if (isFull) {
                transformBuffer()
            }
        }

        // 处理完整区块
        while (remaining >= buffer.capacity) {
            processedBytes += UInt64(buffer.capacity)
            transformBlock(data, currentIndex)
            currentIndex += buffer.capacity
            remaining -= buffer.capacity
        }

        // 处理剩余数据
        if (remaining > 0) {
            var tempProcessed = processedBytes
            let (_, newIndex, newLength, newProcessed) = buffer.feed(
                data,
                currentIndex,
                remaining,
                tempProcessed
            )

            // 更新状态量
            processedBytes = newProcessed
            remaining = newLength
            currentIndex = newIndex
        }
    }

    public open override func initialize(): Unit {
        buffer.initialize()
        processedBytes = 0
    }

    public override func transformFinal(): HashResult {
        finish()

        // debug.assert(buffer.isEmpty, "Buffer not empty after finalization")

        let result = getResult()
        // debug.assert(result.size == hashSize, "Invalid hash size")

        initialize()
        return HashResult(result)
    }

    protected func transformBuffer(): Unit {
        // debug.assert(buffer.isFull, "Buffer not full")
        transformBlock(buffer.getBytes(), 0)
    }

    protected func finish(): Unit
    protected func transformBlock(data: Array<UInt8>, index: Int): Unit
    protected func getResult(): Array<UInt8>
}
