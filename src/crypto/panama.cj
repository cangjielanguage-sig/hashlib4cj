package hashlib4cj.crypto

import hashlib4cj.*
import hashlib4cj.toolkit.*

public class Panama <: BlockHash & ICryptoNotBuildIn {
    private var COLUMNS = 17
    private var STAGE_SIZE = 32
    private var TAP_MASK = 0x1F

    private var state = Array<UInt32>(COLUMNS, repeat: 0u32)
    private var stages = Array<Array<UInt32>>(STAGE_SIZE, repeat: Array<UInt32>(8, repeat: 0u32))
    private var tap = 0

    public init() {
        super(32, 32)
        initialize()
    }

    public override func initialize() {
        state.fill(0u32)
        stages.fill(Array<UInt32>(8, repeat: 0u32))
        tap = 0
        super.initialize()
    }
    protected override func finish() {
        let paddingSize = blockSize - (Int64(processedBytes) % blockSize)
        let pad = Array<Byte>(paddingSize, repeat: 0)
        pad[0] = 0x01
        transformBytes(pad, 0, paddingSize)
        var theta = Array<UInt32>(COLUMNS, repeat: 0u32)
        for (_ in 0..32) {
            let tap4 = (tap + 4) & TAP_MASK
            let tap16 = (tap + 16) & TAP_MASK
            tap = (tap - 1) & TAP_MASK
            let tap25 = (tap + 25) & TAP_MASK

            generateTheta(theta)
            stages[tap25][0] ^= stages[tap][2]
            stages[tap25][1] ^= stages[tap][3]
            stages[tap25][2] ^= stages[tap][4]
            stages[tap25][3] ^= stages[tap][5]
            stages[tap25][4] ^= stages[tap][6]
            stages[tap25][5] ^= stages[tap][7]
            stages[tap25][6] ^= stages[tap][0]
            stages[tap25][7] ^= stages[tap][1]
            stages[tap][0] ^= state[1]
            stages[tap][1] ^= state[2]
            stages[tap][2] ^= state[3]
            stages[tap][3] ^= state[4]
            stages[tap][4] ^= state[5]
            stages[tap][5] ^= state[6]
            stages[tap][6] ^= state[7]
            stages[tap][7] ^= state[8]
            state[0] = theta[0] ^ 0x01u32
            state[1] = theta[1] ^ stages[tap4][0]
            state[2] = theta[2] ^ stages[tap4][1]
            state[3] = theta[3] ^ stages[tap4][2]
            state[4] = theta[4] ^ stages[tap4][3]
            state[5] = theta[5] ^ stages[tap4][4]
            state[6] = theta[6] ^ stages[tap4][5]
            state[7] = theta[7] ^ stages[tap4][6]
            state[8] = theta[8] ^ stages[tap4][7]
            state[9] = theta[9] ^ stages[tap16][0]
            state[10] = theta[10] ^ stages[tap16][1]
            state[11] = theta[11] ^ stages[tap16][2]
            state[12] = theta[12] ^ stages[tap16][3]
            state[13] = theta[13] ^ stages[tap16][4]
            state[14] = theta[14] ^ stages[tap16][5]
            state[15] = theta[15] ^ stages[tap16][6]
            state[16] = theta[16] ^ stages[tap16][7]
        }
    }

    private func generateTheta(theta: Array<UInt32>) {
        var gamma = Array<UInt32>(COLUMNS, repeat: 0u32)
        var pi = Array<UInt32>(COLUMNS, repeat: 0u32)
        for (i in 0..COLUMNS) {
            let next1 = (i + 1) % COLUMNS
            let next2 = (i + 2) % COLUMNS
            gamma[i] = state[i] ^ (state[next1] | !state[next2])
        }

        pi[0] = gamma[0]
        pi[1] = rotateLeft(gamma[7], 1)
        pi[2] = rotateLeft(gamma[14], 3)
        pi[3] = rotateLeft(gamma[4], 6)
        pi[4] = rotateLeft(gamma[11], 10)
        pi[5] = rotateLeft(gamma[1], 15)
        pi[6] = rotateLeft(gamma[8], 21)
        pi[7] = rotateLeft(gamma[15], 28)
        pi[8] = rotateLeft(gamma[5], 4)
        pi[9] = rotateLeft(gamma[12], 13)
        pi[10] = rotateLeft(gamma[2], 23)
        pi[11] = rotateLeft(gamma[9], 2)
        pi[12] = rotateLeft(gamma[16], 14)
        pi[13] = rotateLeft(gamma[6], 27)
        pi[14] = rotateLeft(gamma[13], 9)
        pi[15] = rotateLeft(gamma[3], 24)
        pi[16] = rotateLeft(gamma[10], 8)

        for (i in 0..COLUMNS) {
            let i1 = (i + 1) % COLUMNS
            let i4 = (i + 4) % COLUMNS
            theta[i] = pi[i] ^ pi[i1] ^ pi[i4]
        }
    }

    protected override func transformBlock(data: Array<Byte>, index: Int) {
        let workBuffer = Array<UInt32>(8, repeat: 0u32)
        convertBytesToUInt32s(data, index, blockSize, workBuffer)
        var theta = Array<UInt32>(COLUMNS, repeat: 0u32)

        let tap16 = (tap + 16) & TAP_MASK
        tap = (tap - 1) & TAP_MASK
        let tap25 = (tap + 25) & TAP_MASK

        generateTheta(theta)

        // region 更新stages
        stages[tap25][0] ^= stages[tap][2]
        stages[tap25][1] ^= stages[tap][3]
        stages[tap25][2] ^= stages[tap][4]
        stages[tap25][3] ^= stages[tap][5]
        stages[tap25][4] ^= stages[tap][6]
        stages[tap25][5] ^= stages[tap][7]
        stages[tap25][6] ^= stages[tap][0]
        stages[tap25][7] ^= stages[tap][1]

        for (i in 0..8) {
            stages[tap][i] ^= workBuffer[i]
        }
        // endregion

        // region 更新state
        state[0] = theta[0] ^ 0x01u32
        for (i in 0..8) {
            state[i + 1] = theta[i + 1] ^ workBuffer[i]
        }
        for (i in 9..17) {
            state[i] = theta[i] ^ stages[tap16][i - 9]
        }
        // endregion
    }
    // endregion

    // region 工具方法
    protected override func getResult(): Array<Byte> {
        convertUInt32sToBytes(state, index: 9, length: 8)
    }

    // private func rotateLeft(x: UInt32, n: Int) : UInt32 {
    //     (x << n) | (x >> (32 - n))
    // }

    private func convertBytesToUInt32s(data: Array<Byte>, index: Int, length: Int): Array<UInt32> {
        // assert(length % 4 == 0, "长度必须是4的倍数")
        let result = Array<UInt32>(length / 4, repeat: 0u32)
        for (i in 0..result.size) {
            let offset = index + i * 4
            result[i] = UInt32(data[offset]) | (UInt32(data[offset + 1]) << 8) | (UInt32(data[offset + 2]) << 16) | (UInt32(data[offset +
                    3]) << 24)
        }
        return result
    }
}
