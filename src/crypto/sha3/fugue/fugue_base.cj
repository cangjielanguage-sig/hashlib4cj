package hashlib4cj.crypto.sha3.fugue

import hashlib4cj.*
import hashlib4cj.toolkit.*

//TODO 尚未完成
// internal abstract class FugueBase <: BlockHash & ICryptoNotBuildIn {
//     protected var base: Int32 = 0
//     protected var state: Array<UInt32> = Array<UInt32>(36, repeat: 0)

//     public init(size: HashSize, blockSize: Int) {
//         super(size.getInt(), blockSize, bufferSize: 4)
//         //Initialize
//     }

//     protected override func finish(): Unit {
//         let bits = processedBytes * 8
//         var padIndex = 4 - Int64(processedBytes % 4)
//         if (padIndex == 4) {
//             padIndex = 0
//         }
//         let pad = Array<UInt8>(padIndex + 8, repeat: 0)
//         convertUInt64ToBytesSwapOrder(bits, pad, padIndex)

//         padIndex += 8
//         transformBytes(pad, 0, padIndex)
//     }

//     public override func initialize(): Unit {
//         base = 0
//         state[0..blockSize - hashSize / 4].fill(0)
//         super.initialize()
//     }

//     public override func transformBytes(data: Array<UInt8>, inputIndex: Int, inputLength: Int): Unit {
//         if (data.size == 0) {
//             return
//         }
//         var (index, length) = (inputIndex, inputLength)
//         if (!buffer.isEmpty) {
//             (_, index, length, processedBytes) = buffer.feed(data, inputIndex, inputLength, processedBytes)
//             if (buffer.isFull) {
//                 transformBlocks(buffer.getBytes(), 0, 4)
//             }
//         }

//         if (inputLength >= 4) {
//             let bytes = (inputLength / 4) * 4
//             processedBytes += UInt64(bytes)
//             transformBlocks(data, index, bytes)
//             index += bytes
//             length -= bytes
//         }

//         if (length > 0) {
//             (_, index, length, processedBytes) = buffer.feed(data, inputIndex, inputLength, processedBytes)
//         }
//     }
//     public override func computeBytes(data: Array<UInt8>): HashResult {
//         initialize();
//         transformBytes(data, 0, data.size);
//         return transformFinal();
//     }

//     protected override func transformBlock(data: Array<UInt8>, inputIndex: Int): Unit {
//         throw Exception("Fugue does not support transformBlock")
//     }
//     protected func transformBlocks(data: Array<UInt8>, inputIndex: Int, inputLength: Int): Unit
// }
