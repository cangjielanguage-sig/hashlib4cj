package hashlib4cj.hash32

import hashlib4cj.*
import hashlib4cj.extensions
import hashlib4cj.toolkit.*

public class SuperFast <: MultipleTransformNonBlock & IHash32 {
    public init() {
        super(4, 4)
    }

    @OverflowWrapping
    protected override func computeAggregatedBytes(data: Array<Byte>): HashResult {
        let length = data.size

        if (length == 0) {
            return HashResult(0u32)
        }

        var hash = UInt32(length)
        var currentIndex = 0

        while (length - currentIndex >= 4) {
            let part1 = UInt16(data[currentIndex]) | (UInt16(data[currentIndex + 1]) << 8)
            currentIndex += 2
            let part2 = UInt16(data[currentIndex]) | (UInt16(data[currentIndex + 1]) << 8)
            currentIndex += 2

            hash += UInt32(part1)
            let tmp = (UInt32(part2) << 11) ^ hash
            hash = (hash << 16) ^ tmp
            hash += hash >> 11
        }
        

        let remaining = length - currentIndex
        match (remaining) {
            case 3 =>
                let part = UInt16(data[currentIndex]) | (UInt16(data[currentIndex + 1]) << 8)
                currentIndex += 2
                hash += UInt32(part)
                hash ^= hash << 16
                hash ^= UInt32(data[currentIndex]) << 18
                hash += hash >> 11

            case 2 =>
                let part = UInt16(data[currentIndex]) | (UInt16(data[currentIndex + 1]) << 8)
                hash += UInt32(part)
                hash ^= hash << 11
                hash += hash >> 17

            case 1 =>
                hash += UInt32(data[currentIndex])
                hash ^= hash << 10
                hash += hash >> 1

            case _ => ()
        }

        hash ^= hash << 3
        hash += hash >> 5
        hash ^= hash << 4
        hash += hash >> 17
        hash ^= hash << 25
        hash += hash >> 6

        return HashResult(hash)
    }
}
