package hashlib4cj.test

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.crypto.Gost
import hashlib4cj.*
import hashlib4cj.test_helper.*
import std.random.Random
import std.collection.ArrayList
import hashlib4cj.extensions.RandomExtensions
import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.toolkit.*
import std.io.*
import std.fs.*
import std.reflect.*

@Test
class GostTest <: HashesBaseTest {
    @TestCase
    func gost_test(): Unit {
        testAll(Gost())
        // let hash = Gost()
        // testMultipleTransformsWithList2(hash, hash, [1, 0])
    }
}


// protected func testMultipleTransformsWithList2(mutiHash: IHash, hash: IHash, list: Array<Int64>): Unit {
//     let value1 = ArrayList<Array<Byte>>(list.size)
//     for (length in list) {
//         let tempArray = Array<Byte>(length, repeat: Random().nextUInt8(UInt8.Max))
//         value1.add(tempArray)
//     }
//     println("value1: ${value1}")
//     var len = 0
//     for (array in value1) {
//         len += array.size
//     }

//     let value2 = Array<Byte>(len, repeat: 0)
//     var dstStart = 0
//     for (array in value1) {
//         array.copyTo(value2, 0, dstStart, array.size)
//         dstStart += array.size
//     }
//     println("value2: ${value2}")

//     // 计算单次哈希值
//     let res1 = hash.computeBytes(value2)
//     println("Single transform result: ${res1}")

//     // 初始化多块哈希对象
//     mutiHash.initialize()
//     // var intermediateHash: HashResult? = nil

//     // 分块处理数据
//     for (index in 0..value1.size) {
//         let array = value1[index]
//         println("Transforming block ${index + 1} with length ${array.size}: ${array}")
//         mutiHash.transformBytes(array.clone())
//     }

//     // 获取最终哈希值
//     let res2 = mutiHash.transformFinal()
//     println("Final transform result: ${res2}")

//     // 比较结果
//     @Expect(res1, res2)
// }
