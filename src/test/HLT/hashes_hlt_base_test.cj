package hashlib4cj.test.HLT

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.*
import hashlib4cj.test_helper.*
import std.random.Random
import std.collection.ArrayList
import hashlib4cj.extensions.*
import hashlib4cj.toolkit.*
import std.io.*
import std.fs.*
import std.reflect.*
import encoding.hex.*

@TestTemplate
public abstract class HashesHLTBaseTest {
    protected let random: Random = Random()
    protected let creators: ArrayList<() -> Any> = ArrayList<() -> Any>()

    @BeforeAll
    protected func initCreator(): Unit {
        creators.add(
            all: ArrayList<() -> Any>(
                [
                    {=> random.nextRune()},
                    {=> random.nextUInt8()},
                    {=> random.nextUInt16()},
                    {=> random.nextUInt32()},
                    {=> random.nextUInt64()},
                    {=> random.nextInt8()},
                    {=> random.nextInt16()},
                    {=> random.nextInt32()},
                    {=> random.nextInt64()},
                    {=> random.nextFloat32()},
                    // {=> random.nextFloat16()},
                    {=> random.nextString(random.nextInt64(200))},
                    {=> random.nextRunes(random.nextInt64(200))},
                    {=> random.nextBytes(random.nextInt64(200))},
                    {=> random.nextUInt16s(random.nextInt64(200))},
                    {=> random.nextUInt32s(random.nextInt64(200))}
                ]
            )
        )
    }

    public func testHLT(hash: IHash): Unit {
        // testMultipleTransformsWithRandomData(hash)
        // testHashStream(hash, 26)
        // testHashStream(hash, Hash.BUFFER_SIZE)
        testAgainstTestFile(hash)
        // testHashFile(hash, 26)
        // testHashFile(hash, Hash.BUFFER_SIZE)
    }

    private func createDataList(): (ArrayList<Any>, Array<Byte>) {
        let anys: ArrayList<Any> = ArrayList<Any>()
        for (creator in creators) {
            anys.add(creator())
        }

        let bytes = ArrayList<Array<Byte>>()
        for (tempAny in anys) {
            bytes.add(convertToBytes(tempAny))
        }

        var length = 0
        for (array in bytes) {
            length += array.size
        }

        var bytesArray = Array<Byte>(length, repeat: 0)
        var dstStart = 0
        for (array in bytes) {
            array.copyTo(bytesArray, 0, dstStart, array.size)
            dstStart += array.size
        }
        return (anys, bytesArray)
    }

    protected func testMultipleTransformsWithRandomData(hash: IHash): Unit {
        testMultipleTransformsWithList(hash, hash, [0, 0])
        testMultipleTransformsWithList(hash, hash, [1, 0])
        testMultipleTransformsWithList(hash, hash, [0, 1])
        for (_ in 0..10) {
            let parts = random.nextInt64(20) + 1
            let templist = ArrayList<Int64>(parts)
            for (_ in 0..parts) {
                templist.add(random.nextInt64(hash.blockSize * 3 + 1))
            }
        }
        for (_ in 0..10) {
            let (anys, bytes) = createDataList()
            let res1 = hash.computeBytes(bytes)
            for (tempAny in anys) {
                hash.transformAny(tempAny)
            }
            let res2 = hash.transformFinal()
            @Expect(res1, res2)
            //areEqual(res1, res2, "${hash.name},${i} multiple transforms with random data are not equal")
        }
    }

    protected func testMultipleTransformsWithList(mutiHash: IHash, hash: IHash, list: Array<Int64>): Unit {
        let value1 = ArrayList<Array<Byte>>(list.size)
        for (length in list) {
            let tempArray = Array<Byte>(length, repeat: random.nextUInt8(UInt8.Max))
            value1.add(tempArray)
        }
        var len = 0
        for (array in value1) {
            len += array.size
        }

        let value2 = Array<Byte>(len, repeat: 0)
        var dstStart = 0
        for (array in value1) {
            array.copyTo(value2, 0, dstStart, array.size)
            dstStart += array.size
        }
        let res1 = hash.computeBytes(value2)
        mutiHash.initialize()
        for (array in value1) {
            mutiHash.transformBytes(array.clone())
            // @Expect(array.toString(),"")
        }
        @Expect(res1, mutiHash.transformFinal())
        //areEqual(hash.computeBytes(value2), mutiHash.transformFinal(), "${hash.name} multiple transforms are not equal")
    }

    public func testHashStream(hash: IHash, blockSize: Int64): Unit {
        try (v = ValueRestorer({value: Int64 => Hash.BUFFER_SIZE = value}, Hash.BUFFER_SIZE, blockSize)) {
            for (i in 0..2) {
                let data = Array<Byte>(i * 13, repeat: 0)
                random.nextUInt8s(data)

                let stream = ByteBuffer(data)
                let hashResult1 = hash.computeBytes(data)
                let hashResult2 = hash.computeStream(stream, length: -1)
                areEqual(hashResult1, hashResult2, "${hash.name} stream is not equal")
                @Expect(hashResult1, hashResult2)

                let hashResult3 = hash.computeBytes(data.slice(i, i * 7))
                stream.seek(SeekPosition.Begin(i))
                let hashResult4 = hash.computeStream(stream, length: i * 7)
                //areEqual(hashResult3, hashResult4, "${hash.name} stream is not equal")
                @Expect(hashResult3, hashResult4)

                let hashResult5 = hash.computeBytes(data)
                hash.initialize()
                hash.transformBytes(data, 0, i * 3)
                stream.seek(SeekPosition.Begin(i * 3))
                hash.transformStream(stream, length: i * 2)
                hash.transformBytes(data, i * 5)
                let hashResult6 = hash.transformFinal()
                // areEqual(hashResult5, hashResult6, "${hash.name} stream is not equal")
                @Expect(hashResult5, hashResult6)
            }

            for (size in [1, 11, 63, 64, 65, 127, 128, 129, 255, 256, 257, 511, 512, 513, 1023, 1024, 1025, 4011, 64000,
                    66000, 250000, Hash.BUFFER_SIZE * 20 + 511]) {
                let data = Array<Byte>(size, repeat: 0)
                random.nextUInt8s(data)
                let stream = ByteBuffer(data)
                let hashResult1 = hash.computeBytes(data)
                let hashResult2 = hash.computeStream(stream, length: -1)
                areEqual(hashResult1, hashResult2, "${hash.name} stream is not equal")
                @Expect(hashResult1, hashResult2)
            }

            let data = Array<Byte>(1011, repeat: 0)
            Random().nextUInt8s(data)
            let stream = ByteBuffer(data)
            var ex = false
            try {
                stream.seek(SeekPosition.Begin(1011))
                hash.computeStream(stream, length: -1)
            } catch (e: Exception) {
                ex = true
            }
            @Expect(ex, false)

            // ex = false
            // try {
            //     stream.seek(SeekPosition.Begin(1010))
            //     hash.transformStream(stream, length: 2)
            // } catch (e: Exception) {
            //     ex = true
            // }
            // @Assert(ex, true)

            // ex = false
            // try {
            //     stream.seek(SeekPosition.Begin(0))
            //     hash.transformStream(stream, length: 1012)
            // } catch (e: Exception) {
            //     ex = true
            // }
            // @Assert(ex, true)

            @ExpectThrows({
                stream.seek(SeekPosition.Begin(1010))
                hash.transformStream(stream, length: 2)
            })
            @ExpectThrows({
                stream.seek(SeekPosition.Begin(0))
                hash.transformStream(stream, length: 1012)
            })
        }
    }

    public func testHashFile(hash: IHash, blockSize: Int64): Unit {
        let filePath: Path = Path("./tempFile.txt")
        if (exists(filePath)) {
            remove(filePath)
        }
        try (v = ValueRestorer({value: Int64 => Hash.BUFFER_SIZE = value}, Hash.BUFFER_SIZE, blockSize)) {
            for (i in 0..2) {
                let tempData = Array<Byte>(i * 13, repeat: 0)
                random.nextUInt8s(tempData)
                try (tempFile = File(filePath, Write)) {
                    tempFile.write(tempData)
                }
                let hashResult1 = hash.computeBytes(tempData)
                let hashResult2 = hash.computeFileFromPath(filePath, 0, -1)
                @Expect(hashResult1, hashResult2)

                let hashResult3 = hash.computeBytes(tempData.subArray(i, i * 7))
                let hashResult4 = hash.computeFileFromPath(filePath, i, i * 7)
                @Expect(hashResult3, hashResult4)

                let hashResult5 = hash.computeBytes(tempData)
                hash.initialize()
                hash.transformBytes(tempData, 0, i * 3)
                hash.transformFile(filePath, i * 3, i * 2)
                hash.transformBytes(tempData, i * 5)
                let hashResult6 = hash.transformFinal()
                @Expect(hashResult5, hashResult6)
                // let hashResult6 = hash.transformFinal()
                // @Expect(hashResult5, hashResult6)

            }
            // let sizes = 
            for (size in [1, 11, 63, 64, 65, 127, 128, 129, 255, 256, 257, 511, 512, 513, 1023, 1024, 1025, 4011, 64000,
                    66000, 250000, Hash.BUFFER_SIZE * 20 + 511]) {
                let tempData = Array<Byte>(size, repeat: 0)
                random.nextUInt8s(tempData)
                try (tempFile = File(filePath, Write)) {
                    tempFile.write(tempData)
                }
                let hashResult1 = hash.computeBytes(tempData)
                let hashResult2 = hash.computeFileFromPath(filePath, 0, -1)
                @Expect(hashResult1, hashResult2)
            }
            let data = Array<Byte>(1011, repeat: 0)
            Random().nextUInt8s(data)
            let stream = ByteBuffer(data)
            // TODO 考虑使用更好的写法
            var ex = false
            try {
                stream.seek(SeekPosition.Begin(1011))
                hash.computeStream(stream, length: -1)
            } catch (e: Exception) {
                ex = true
            }
            @Expect(ex, false)
            // ex = false
            // try {
            //     stream.seek(SeekPosition.Begin(1010))
            //     hash.transformStream(stream, length: 2)
            // } catch (e: Exception) {
            //     ex = true
            // }
            // @Assert(ex, true)

            // ex = false
            // try {
            //     stream.seek(SeekPosition.Begin(0))
            //     hash.transformStream(stream, length: 1012)
            // } catch (e: Exception) {
            //     ex = true
            // }
            // @Assert(ex, true)
            @ExpectThrows({
                stream.seek(SeekPosition.Begin(1010))
                hash.transformStream(stream, length: 2)
            })
            @ExpectThrows({
                stream.seek(SeekPosition.Begin(0))
                hash.transformStream(stream, length: 1012)
            })
        } finally {
            remove(filePath)
        }
    }

    public func testAgainstTestFile(hash: IHash) {
        let testData = TestDataProvider.loadFile(hash)
        for (i in 0..testData.count) {
            let outputArray = toHexString(testData.getHash(i)).toAsciiUpper()
            if (testData.getRepeat(i) != 1) {
                continue
            }
            // ifSome(hash as IWithKey, {
            //     v => v.key = testData.getKey(i)
            //     
            // })
            match(hash as IHashWithKey){
                case Some(h) => 
                    h.key = testData.getKey(i)
                    // println("key:" + testData.getKey(i).toString())
                    // println("data:" + testData.getData(i).toString())
                    // println("output:" + outputArray) 
                    let res = h.computeBytes(testData.getData(i)).toString()
                    // areEqual(outputArray, res
                    // ,"key:" + testData.getKey(i).toString() + " data:" + toHexString(testData.getData(i)).toAsciiUpper() + " output:" + outputArray + " res:" + res)
                case None => @Expect(outputArray, hash.computeBytes(testData.getData(i)).toString())
            }
            
            // let expectedHash = toHexString(testData.getHash(i)).toAsciiUpper()
            // let repeatCount = testData.getRepeat(i)
            // let data = testData.getData(i)
            // ifSome(hash as IWithKey, {v => v.key = testData.getKey(i)})
            // hash.initialize()
            // for (_ in 0..repeatCount) {
            //     hash.transformBytes(data)
            // }
            // let actualHash = hash.transformFinal().toString()

            // @Expect(expectedHash, actualHash)
        }
    }
}
