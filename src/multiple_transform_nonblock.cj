package hashlib4cj

import std.collection.*
// TODO 存在错误待解决
public abstract class MultipleTransformNonBlock <: Hash & INonBlockHash {
    private let list: ArrayList<Array<UInt8>> = ArrayList<Array<UInt8>>()

    protected init(hashSize: Int, blockSize: Int) {
        super(hashSize, blockSize)
    }

    public override func initialize(): Unit {
        list.clear()
    }

    public override func transformBytes(
        data: Array<UInt8>,
        index: Int,
        length: Int
    ): Unit {
        // debug.assert(index >= 0 && length >= 0)
        // debug.assert(index + length <= data.size)

        // 创建数据副本
        let segment = Array<UInt8>(length, repeat: 0)
        data.copyTo(segment, index, 0, length)
        list.add(segment)
    }

    public override func transformFinal(): HashResult {
        let aggregated = aggregate()
        let result = computeAggregatedBytes(aggregated)
        initialize()
        return result
    }

    private func aggregate(): Array<UInt8> {
        var totalLength = 0
        for (segment in list) {
            totalLength += segment.size
        }

        let result = Array<UInt8>(totalLength, repeat: 0)
        var offset = 0

        for (segment in list) {
            segment.copyTo(result, 0, offset, segment.size)
            offset += segment.size
        }

        return result
    }

    public override func computeBytes(data: Array<UInt8>): HashResult {
        initialize()
        return computeAggregatedBytes(data)
    }

    protected open func computeAggregatedBytes(data: Array<UInt8>): HashResult
}
