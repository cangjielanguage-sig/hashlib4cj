package hashlib4cj

import std.collection.*
import hashlib4cj.toolkit.ArraySegment
// TODO 存在错误待解决
public abstract class MultipleTransformNonBlock <: Hash & INonBlockHash {
    private let list: ArrayList<ArraySegment<UInt8>> = ArrayList<ArraySegment<UInt8>>()

    protected init(hashSize: Int, blockSize: Int) {
        super(hashSize, blockSize)
    }

    public open override func initialize(): Unit {
        list.clear()
    }

    public override func transformBytes(
        data: Array<UInt8>,
        index: Int,
        length: Int
    ): Unit {
        // debug.assert(index >= 0 && length >= 0)
        // debug.assert(index + length <= data.size)
        list.add(ArraySegment<UInt8>(data, index, length))
        
    }

    public override func transformFinal(): HashResult {
        let result = computeAggregatedBytes(aggregate())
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
            segment.array.copyTo(result, segment.offset, offset, segment.size)
            offset += segment.size
        }
        return result
    }

    public override func computeBytes(data: Array<UInt8>): HashResult {
        initialize()
        // println("data.size:" + data.size.toString())
        return computeAggregatedBytes(data)
    }

    protected open func computeAggregatedBytes(data: Array<UInt8>): HashResult
}
