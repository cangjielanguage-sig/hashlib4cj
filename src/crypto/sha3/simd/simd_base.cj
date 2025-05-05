package hashlib4cj.crypto.sha3.simd

import hashlib4cj.*
import hashlib4cj.toolkit.*

internal abstract class SIMDBase <: BlockHash & ICryptoNotBuildIn {
    protected let state: Array<UInt32>

    public init(size: HashSize, blockSize: Int) {
        super(size.getInt(), blockSize)
        state = Array<UInt32>(blockSize / 4, repeat: 0)
    }

    protected func fft8(y: Array<Int32>, index: Int, stripe: Int) {
        var u: Int32
        var v: Int32

        u = y[index + stripe * 0]
        v = y[index + stripe * 4]
        y[index + stripe * 0] = u + v
        y[index + stripe * 4] = (u - v) << (2 * 0)

        u = y[index + stripe * 1]
        v = y[index + stripe * 5]
        y[index + stripe * 1] = u + v
        y[index + stripe * 5] = (u - v) << (2 * 1)

        u = y[index + stripe * 2]
        v = y[index + stripe * 6]
        y[index + stripe * 2] = u + v
        y[index + stripe * 6] = (u - v) << (2 * 2)

        u = y[index + stripe * 3]
        v = y[index + stripe * 7]
        y[index + stripe * 3] = u + v
        y[index + stripe * 7] = (u - v) << (2 * 3)

        y[index + stripe * 6] = (y[index + stripe * 6] & 255) - (y[index + stripe * 6] >> 8)
        y[index + stripe * 7] = (y[index + stripe * 7] & 255) - (y[index + stripe * 7] >> 8)

        u = y[index + stripe * 0]
        v = y[index + stripe * 2]
        y[index + stripe * 0] = u + v
        y[index + stripe * 2] = (u - v) << (2 * 0)

        u = y[index + stripe * 4]
        v = y[index + stripe * 6]
        y[index + stripe * 4] = u + v
        y[index + stripe * 6] = (u - v) << (2 * 0)

        u = y[index + stripe * 1]
        v = y[index + stripe * 3]
        y[index + stripe * 1] = u + v
        y[index + stripe * 3] = (u - v) << (2 * 2)

        u = y[index + stripe * 5]
        v = y[index + stripe * 7]
        y[index + stripe * 5] = u + v
        y[index + stripe * 7] = (u - v) << (2 * 2)

        y[index + stripe * 7] = (y[index + stripe * 7] & 255) - (y[index + stripe * 7] >> 8)

        u = y[index + stripe * 0]
        v = y[index + stripe * 1]
        y[index + stripe * 0] = u + v
        y[index + stripe * 1] = (u - v) << (2 * 0)

        u = y[index + stripe * 2]
        v = y[index + stripe * 3]
        y[index + stripe * 2] = u + v
        y[index + stripe * 3] = (u - v) << (2 * 0)

        u = y[index + stripe * 4]
        v = y[index + stripe * 5]
        y[index + stripe * 4] = u + v
        y[index + stripe * 5] = (u - v) << (2 * 0)

        u = y[index + stripe * 6]
        v = y[index + stripe * 7]
        y[index + stripe * 6] = u + v
        y[index + stripe * 7] = (u - v) << (2 * 0)

        var temp = (y[index + stripe * 0] & 255) - (y[index + stripe * 0] >> 8)
        if (temp <= 128) {
            y[index + stripe * 0] = temp
        } else {
            y[index + stripe * 0] = temp - 257
        }

        temp = (y[index + stripe * 1] & 255) - (y[index + stripe * 1] >> 8)
        if (temp <= 128) {
            y[index + stripe * 1] = temp
        } else {
            y[index + stripe * 1] = temp - 257
        }

        temp = (y[index + stripe * 2] & 255) - (y[index + stripe * 2] >> 8)
        if (temp <= 128) {
            y[index + stripe * 2] = temp
        } else {
            y[index + stripe * 2] = temp - 257
        }

        temp = (y[index + stripe * 3] & 255) - (y[index + stripe * 3] >> 8)
        if (temp <= 128) {
            y[index + stripe * 3] = temp
        } else {
            y[index + stripe * 3] = temp - 257
        }

        temp = (y[index + stripe * 4] & 255) - (y[index + stripe * 4] >> 8)
        if (temp <= 128) {
            y[index + stripe * 4] = temp
        } else {
            y[index + stripe * 4] = temp - 257
        }

        temp = (y[index + stripe * 5] & 255) - (y[index + stripe * 5] >> 8)
        if (temp <= 128) {
            y[index + stripe * 5] = temp
        } else {
            y[index + stripe * 5] = temp - 257
        }

        temp = (y[index + stripe * 6] & 255) - (y[index + stripe * 6] >> 8)
        if (temp <= 128) {
            y[index + stripe * 6] = temp
        } else {
            y[index + stripe * 6] = temp - 257
        }

        temp = (y[index + stripe * 7] & 255) - (y[index + stripe * 7] >> 8)
        if (temp <= 128) {
            y[index + stripe * 7] = temp
        } else {
            y[index + stripe * 7] = temp - 257
        }
    }

    protected override func transformBlock(data: Array<UInt8>, index: Int) {
        transformBlock(data, index, false)
    }

    protected override func getResult(): Array<UInt8> {
        convertUInt32sToBytes(state, index: 0, length: hashSize / 4)
    }

    protected override func finish() {
        if (!buffer.isEmpty) {
            transformBlock(buffer.getBytesZeroPadded(), 0)
        }
        
        let bits = UInt64(processedBytes) * 8

        var pad = Array<UInt8>(blockSize, repeat: 0)

        var padIndex = 0

        convertUInt64ToBytes(bits, pad, padIndex)
        transformBlock(pad, 0, true)
    }

    protected func transformBlock(data: Array<UInt8>, index: Int, final: Bool): Unit
}

