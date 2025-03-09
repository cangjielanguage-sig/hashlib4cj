package hashlib4cj.hash32

import hashlib4cj.*
import hashlib4cj.extensions.WrappingOpShort

public class SuperFast <: MultipleTransformNonBlock & IHash32 {
    public init() {
        super(4, 4)
    }

    protected override func computeAggregatedBytes(data: Array<UInt8>): HashResult {
        let length = data.size
        if (length == 0) {
            return HashResult(0)
        }

        var hash: UInt32 = UInt32(length)
        // var currentIndex = 0
        // var remaining = length

        // while (remaining >= 4) {
        //     let part1 = UInt16(data[currentIndex]) | (UInt16(data[currentIndex + 1]).shl(8))
        //     currentIndex += 2

        //     let part2 = UInt16(data[currentIndex]) | (UInt16(data[currentIndex + 1]).shl(8))
        //     currentIndex += 2

        //     hash = UInt32(part1.add(hash))
        //     let tmp = (UInt32(part2).shl(11)) ^ hash
        //     hash = hash.shl(16) ^ tmp
        //     hash = hash ^ (hash.shr(11))

        //     remaining -= 4
        // }

        // match (remaining) {
        //     case 3 =>
        //         let part = UInt16(data[currentIndex]) | (UInt16(data[currentIndex + 1]).shl(8))
        //         currentIndex += 2
        //         hash = hash.add(UInt32(part))
        //         hash = hash ^ (hash.shl(16))
        //         hash = hash ^ (UInt32(data[currentIndex]).shl(18))
        //         hash = hash.add(hash.shr(11))

        //     case 2 =>
        //         let part = UInt16(data[currentIndex]) | (UInt16(data[currentIndex + 1]).shl(8))
        //         hash = hash.add(UInt32(part))
        //         hash = hash ^ (hash.shl(11))
        //         hash = hash.add(hash.shr(17))

        //     case 1 =>
        //         hash = hash.add(UInt32(data[currentIndex]))
        //         hash = hash ^ (hash.shl(10))
        //         hash = hash.add(hash.shr(1))

        //     case _ => ()
        // }

        // // 最终混合
        // hash = hash ^ (hash.shl(3))
        // hash = hash.add(hash.shr(5))
        // hash = hash ^ (hash.shl(4))
        // hash = hash.add(hash.shr(17))
        // hash = hash ^ (hash.shl(25))
        // hash = hash.add(hash.shr(6))

        return HashResult(hash)
    }
}
