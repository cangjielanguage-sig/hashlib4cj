package hashlib4cj.crypto

import hashlib4cj.*
import hashlib4cj.toolkit.*

public class RadioGatun64 <: BlockHash & ICryptoNotBuildIn {
    private let MILL_SIZE = 19
    private let BELT_WIDTH = 3
    private let BELT_LENGTH = 13
    private let BLANK_ITERATIONS = 16

    private var mill = Array<UInt64>(MILL_SIZE, repeat: 0u64)
    private var belt = Array<Array<UInt64>>()
    // private var belt = Array<Array<UInt64>>(BELT_LENGTH, repeat: Array<UInt64>(BELT_WIDTH, repeat: 0u64))

    public init() {
        super(32, 8 * BELT_WIDTH)
        initialize()
    }

    public override func initialize() {
        mill.fill(0u64)
        belt = Array<Array<UInt64>>(BELT_LENGTH,{a => Array<UInt64>(3, repeat: 0u64)})
        // for (i in 0..BELT_LENGTH) {
        //     belt[i].fill(0u64)
        // }
        super.initialize()
    }

    protected override func finish() {
        let paddingSize = blockSize - (Int64(processedBytes) % blockSize)
        var pad = Array<Byte>(paddingSize, repeat: 0)
        pad[0] = 0x01
        transformBytes(pad, 0, paddingSize)

        for (_ in 0..BLANK_ITERATIONS) {
            roundFunction()
        }
    }

    protected override func getResult(): Array<Byte> {
        var result = Array<UInt64>(hashSize / 8, repeat: 0u64)
        for (i in 0..hashSize / 16) {
            roundFunction()
            mill.copyTo(result, 1, i * 2, 2)
        }
        return convertUInt64sToBytes(result)
    }

    protected override func transformBlock(data: Array<Byte>, index: Int) {
        let workData = convertBytesToUInt64s(data, index: index, length: blockSize)
        for (i in 0..BELT_WIDTH) {
            mill[16 + i] ^= workData[i]
            belt[0][i] ^= workData[i]
        }
        roundFunction()
    }

    private func roundFunction() {
        let lastBelt = belt[BELT_LENGTH - 1]

        // 逆序循环处理
        for (i in (BELT_LENGTH-1)..0:-1) {
            belt[i] = belt[i - 1]
        }
        belt[0] = lastBelt

        for (i in 0..12) {
            belt[i + 1][i % BELT_WIDTH] ^= mill[i + 1]
        }

        var a = Array<UInt64>(MILL_SIZE, repeat: 0u64)
        for (i in 0..MILL_SIZE) {
            let i1 = (i + 1) % MILL_SIZE
            let i2 = (i + 2) % MILL_SIZE
            a[i] = mill[i] ^ (mill[i1] | !mill[i2])
        }

        for (i in 0..MILL_SIZE) {
            let rotAmount = (i * (i + 1) / 2) % 64
            mill[i] = rotateRight(a[(7 * i) % MILL_SIZE], rotAmount)
        }

        for (i in 0..MILL_SIZE) {
            let i1 = (i + 1) % MILL_SIZE
            let i4 = (i + 4) % MILL_SIZE
            a[i] = mill[i] ^ mill[i1] ^ mill[i4]
        }

        a[0] ^= 0x01u64
        a.copyTo(mill)

        for (i in 0..BELT_WIDTH) {
            mill[13 + i] ^= lastBelt[i]
        }
    }
}