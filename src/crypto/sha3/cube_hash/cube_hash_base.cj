package hashlib4cj.crypto.sha3.cube_hash

import hashlib4cj.*
import hashlib4cj.toolkit.*

public abstract class CubeHashBase <: BlockHash & ICryptoNotBuildIn {
    private static let ROUNDS: Int = 16
    private var state: Array<UInt32> = Array<UInt32>(32, repeat: 0)
    private static var inits: ?Array<Array<UInt32>> = None

    static init() {
        let hashes: Array<Int> = [28, 32, 48, 64]
        var initArray: Array<Array<UInt32>> = Array<Array<UInt32>>(65, repeat: Array<UInt32>(32, repeat: 0))
        let zeroes: Array<UInt8> = Array<UInt8>(32, repeat: 0)

        for (hashSize in hashes) {
            let cubeHash: CubeHashBase = (CubeHash256() as CubeHashBase).getOrThrow()

            cubeHash.state[0] = UInt32(hashSize)
            cubeHash.state[1] = 32
            cubeHash.state[2] = 16

            for (_ in 0..10) {
                cubeHash.transformBlock(zeroes, 0)
            }
            initArray[hashSize] = Array<UInt32>(32, repeat: 0)
            cubeHash.state.copyTo(initArray[hashSize], 0, 0, 32)
        }

        inits = initArray
    }

    public init(hashSize: HashSize) {
        super(hashSize.getInt(), 32)
        // initialize()
    }

    @OverflowWrapping
    protected override func getResult(): Array<UInt8> {
        return convertUInt32sToBytes(state, index: 0, length: hashSize / 4)
    }

    @OverflowWrapping
    protected override func finish() {
        let pad: Array<UInt8> = Array<UInt8>(blockSize + 1, repeat: 0)
        pad[0] = 0x80
        transformBytes(pad, 0, blockSize - buffer.position)
        state[31] ^= 1
        for (_ in 0..10) {
            transformBlock(pad, 1)
        }
    }

    public override func initialize() {
        match (inits) {
            case Some(v) => v[hashSize].copyTo(state, 0, 0, 32)
            case None => ()
        }
        super.initialize()
    }

    @OverflowWrapping
    protected override func transformBlock(inputData: Array<UInt8>, index: Int) {
        let temp: Array<UInt32> = Array<UInt32>(16, repeat: 0)
        var currentState: Array<UInt32> = Array<UInt32>(32, repeat: 0)
        state.copyTo(currentState, 0, 0, 32)
        let data: Array<UInt32> = convertBytesToUInt32s(inputData, index:index, length:blockSize)

        for (i in 0..data.size) {
            currentState[i] ^= data[i]
        }

        for (_ in 0..ROUNDS) {
            currentState[16] += currentState[0]
            currentState[17] += currentState[1]
            currentState[18] += currentState[2]
            currentState[19] += currentState[3]
            currentState[20] += currentState[4]
            currentState[21] += currentState[5]
            currentState[22] += currentState[6]
            currentState[23] += currentState[7]
            currentState[24] += currentState[8]
            currentState[25] += currentState[9]
            currentState[26] += currentState[10]
            currentState[27] += currentState[11]
            currentState[28] += currentState[12]
            currentState[29] += currentState[13]
            currentState[30] += currentState[14]
            currentState[31] += currentState[15]

            temp[0 ^ 8] = currentState[0]
            temp[1 ^ 8] = currentState[1]
            temp[2 ^ 8] = currentState[2]
            temp[3 ^ 8] = currentState[3]
            temp[4 ^ 8] = currentState[4]
            temp[5 ^ 8] = currentState[5]
            temp[6 ^ 8] = currentState[6]
            temp[7 ^ 8] = currentState[7]
            temp[8 ^ 8] = currentState[8]
            temp[9 ^ 8] = currentState[9]
            temp[10 ^ 8] = currentState[10]
            temp[11 ^ 8] = currentState[11]
            temp[12 ^ 8] = currentState[12]
            temp[13 ^ 8] = currentState[13]
            temp[14 ^ 8] = currentState[14]
            temp[15 ^ 8] = currentState[15]

            for (i in 0..16) {
                currentState[i] = (temp[i] << 7) | (temp[i] >> 25)
            }

            currentState[0] ^= currentState[16]
            currentState[1] ^= currentState[17]
            currentState[2] ^= currentState[18]
            currentState[3] ^= currentState[19]
            currentState[4] ^= currentState[20]
            currentState[5] ^= currentState[21]
            currentState[6] ^= currentState[22]
            currentState[7] ^= currentState[23]
            currentState[8] ^= currentState[24]
            currentState[9] ^= currentState[25]
            currentState[10] ^= currentState[26]
            currentState[11] ^= currentState[27]
            currentState[12] ^= currentState[28]
            currentState[13] ^= currentState[29]
            currentState[14] ^= currentState[30]
            currentState[15] ^= currentState[31]

            temp[0 ^ 2] = currentState[16]
            temp[1 ^ 2] = currentState[17]
            temp[2 ^ 2] = currentState[18]
            temp[3 ^ 2] = currentState[19]
            temp[4 ^ 2] = currentState[20]
            temp[5 ^ 2] = currentState[21]
            temp[6 ^ 2] = currentState[22]
            temp[7 ^ 2] = currentState[23]
            temp[8 ^ 2] = currentState[24]
            temp[9 ^ 2] = currentState[25]
            temp[10 ^ 2] = currentState[26]
            temp[11 ^ 2] = currentState[27]
            temp[12 ^ 2] = currentState[28]
            temp[13 ^ 2] = currentState[29]
            temp[14 ^ 2] = currentState[30]
            temp[15 ^ 2] = currentState[31]

            currentState[16] = temp[0]
            currentState[17] = temp[1]
            currentState[18] = temp[2]
            currentState[19] = temp[3]
            currentState[20] = temp[4]
            currentState[21] = temp[5]
            currentState[22] = temp[6]
            currentState[23] = temp[7]
            currentState[24] = temp[8]
            currentState[25] = temp[9]
            currentState[26] = temp[10]
            currentState[27] = temp[11]
            currentState[28] = temp[12]
            currentState[29] = temp[13]
            currentState[30] = temp[14]
            currentState[31] = temp[15]

            currentState[16] += currentState[0]
            currentState[17] += currentState[1]
            currentState[18] += currentState[2]
            currentState[19] += currentState[3]
            currentState[20] += currentState[4]
            currentState[21] += currentState[5]
            currentState[22] += currentState[6]
            currentState[23] += currentState[7]
            currentState[24] += currentState[8]
            currentState[25] += currentState[9]
            currentState[26] += currentState[10]
            currentState[27] += currentState[11]
            currentState[28] += currentState[12]
            currentState[29] += currentState[13]
            currentState[30] += currentState[14]
            currentState[31] += currentState[15]

            temp[0 ^ 4] = currentState[0]
            temp[1 ^ 4] = currentState[1]
            temp[2 ^ 4] = currentState[2]
            temp[3 ^ 4] = currentState[3]
            temp[4 ^ 4] = currentState[4]
            temp[5 ^ 4] = currentState[5]
            temp[6 ^ 4] = currentState[6]
            temp[7 ^ 4] = currentState[7]
            temp[8 ^ 4] = currentState[8]
            temp[9 ^ 4] = currentState[9]
            temp[10 ^ 4] = currentState[10]
            temp[11 ^ 4] = currentState[11]
            temp[12 ^ 4] = currentState[12]
            temp[13 ^ 4] = currentState[13]
            temp[14 ^ 4] = currentState[14]
            temp[15 ^ 4] = currentState[15]

            for (j in 0..16) {
                currentState[j] = (temp[j] << 11) | (temp[j] >> 21)
            }

            currentState[0] ^= currentState[16]
            currentState[1] ^= currentState[17]
            currentState[2] ^= currentState[18]
            currentState[3] ^= currentState[19]
            currentState[4] ^= currentState[20]
            currentState[5] ^= currentState[21]
            currentState[6] ^= currentState[22]
            currentState[7] ^= currentState[23]
            currentState[8] ^= currentState[24]
            currentState[9] ^= currentState[25]
            currentState[10] ^= currentState[26]
            currentState[11] ^= currentState[27]
            currentState[12] ^= currentState[28]
            currentState[13] ^= currentState[29]
            currentState[14] ^= currentState[30]
            currentState[15] ^= currentState[31]

            temp[0 ^ 1] = currentState[16]
            temp[1 ^ 1] = currentState[17]
            temp[2 ^ 1] = currentState[18]
            temp[3 ^ 1] = currentState[19]
            temp[4 ^ 1] = currentState[20]
            temp[5 ^ 1] = currentState[21]
            temp[6 ^ 1] = currentState[22]
            temp[7 ^ 1] = currentState[23]
            temp[8 ^ 1] = currentState[24]
            temp[9 ^ 1] = currentState[25]
            temp[10 ^ 1] = currentState[26]
            temp[11 ^ 1] = currentState[27]
            temp[12 ^ 1] = currentState[28]
            temp[13 ^ 1] = currentState[29]
            temp[14 ^ 1] = currentState[30]
            temp[15 ^ 1] = currentState[31]

            currentState[16] = temp[0]
            currentState[17] = temp[1]
            currentState[18] = temp[2]
            currentState[19] = temp[3]
            currentState[20] = temp[4]
            currentState[21] = temp[5]
            currentState[22] = temp[6]
            currentState[23] = temp[7]
            currentState[24] = temp[8]
            currentState[25] = temp[9]
            currentState[26] = temp[10]
            currentState[27] = temp[11]
            currentState[28] = temp[12]
            currentState[29] = temp[13]
            currentState[30] = temp[14]
            currentState[31] = temp[15]
        }

        currentState.copyTo(state, 0, 0, 32)
    }
}
