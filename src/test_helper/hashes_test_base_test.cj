package hashlib4cj.test_helper

import hashlib4cj.*
import std.random.Random
import std.collection.ArrayList
import hashlib4cj.extensions.*
import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.toolkit.*
import std.io.*
import std.fs.*

@Test
public class HashesBaseTest {
    protected let random: Random = Random()
    protected let creators: ArrayList<() -> Any> = ArrayList<() -> Any>()
    protected func initCreator(): Unit {
        creators.add(
            all: ArrayList<() -> Any>(
                [
                    {=> Rune(random.nextUInt32())},
                    // Byte为内置类型 UInt8 的别名
                    {=> random.nextUInt8()},
                    {=> random.nextUInt16()},
                    {=> random.nextUInt32()},
                    {=> random.nextUInt64()},
                    {=> random.nextInt8()},
                    {=> random.nextInt16()},
                    {=> random.nextInt32()},
                    {=> random.nextInt64()},
                    {=> random.nextFloat32()},
                    {=> random.nextFloat16()},
                    {=> random.nextString(random.nextInt64(200))},
                    {=> random.nextRunes(random.nextInt64(200))},
                    {=> random.nextBytes(random.nextInt64(200))},
                    {=> random.nextUInt16s(random.nextInt64(200))},
                    {=> random.nextUInt32s(random.nextInt64(200))}
                ]
            )
        )
    }

    //考虑使用宏来构建一个可以自由使用的断言，这样比较符合仓颉的风格?
    protected func testHashSize(hash: IHash): Unit {
        @Expect(hash.hashSize, hash.computeBytes(Array<Byte>(0, repeat: 0)).getBytes().size)
    }

    protected func testComputeforms(hash: IHash): Unit {
        for (creator in creators) {
            for (i in 1..10) {
                var data = creator()
                // var setData: Array<Byte> = Array<Byte>(1024, repeat: 0)
                let bytes = convertToBytes(data)
                var res1 = hash.computeAny(data)
                var res2 = hash.computeBytes(bytes)
                //areEqual(res1, res2, "${hash.name} computeAny and computeBytes are not equal")
                @Expect(res1, res2)
            }
        }
    }

    protected func testHashResult(hash: IHash): Unit {
        hash.initialize()
        hash.transformBytes(random.nextBytes(64))
        let res1: HashResult = hash.transformFinal()
        let res2 = res1.getBytes().clone()
        let res3: HashResult = hash.computeBytes(random.nextBytes(64))
        let res4 = res3.getBytes().clone()

        // TODO areNotEqual(res1, res2) Any类型并不支持比较，res1与res2在编译时即可确定类型，必然不等

        // areNotEqual(res1.getBytes(), res3.getBytes())
        // arrayAreEqual(res1.getBytes(), res2)
        // arrayAreEqual(res3.getBytes(), res4)
        @Expect(res1.getBytes()!=res3.getBytes())
        @Expect(res1.getBytes(), res2)
        @Expect(res3.getBytes(), res4)

        // areNotEqual(res1, res3)
        // arrayAreNotEqual(res2, res4)
        // arrayAreNotEqual(res1.getBytes(), res4)
        // 参考库对十六进制字符串的转换在此处进行了测试 意义不明
        @Expect(res1!=res3)
        @Expect(res2!=res4)
        @Expect(res1.getBytes()!=res4)
    }

    protected func testMultipleTransformsWithRandomData(hash: IHash): Unit {
        testMultipleTransformsWithList(hash, hash, [0, 0])
        testMultipleTransformsWithList(hash, hash, [1, 0])
        testMultipleTransformsWithList(hash, hash, [0, 1])
        for (i in 0..10) {
            let parts = random.nextInt64(20) + 1
            let templist = ArrayList<Int64>(parts)
            for (j in 0..parts) {
                templist.add(random.nextInt64(hash.blockSize * 3 + 1))
            }
        }
        for (i in 0..10) {
            let (anys, bytes) = createDataList()
            let res1 = hash.computeBytes(bytes)
            for (tempAny in anys) {
                hash.transformAny(tempAny)
            }
            let res2 = hash.transformFinal()
            areEqual(res1, res2, "${hash.name},${i} multiple transforms with random data are not equal")
        }
    }

    protected func testMultipleTransformsWithList(mutiHash: IHash, hash: IHash, list: Array<Int64>): Unit {
        let value1 = ArrayList<Array<Byte>>(list.size)
        for (length in list) {
            let tempArray = Array<Byte>(length, repeat: 0)
            for (i in 0..tempArray.size) {
                tempArray[i] = random.nextUInt8(UInt8.Max)
            }
            value1.add(tempArray)
        }
        //HACK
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
        mutiHash.initialize()
        for (array in value1) {
            mutiHash.transformBytes(array)
        }
        areEqual(hash.computeBytes(value2), mutiHash.transformFinal(), "${hash.name} multiple transforms are not equal")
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

    public func testHashStream(hash: IHash, blockSize: Int64): Unit {
        try (v = ValueRestorer({value: Int64 => Hash.BUFFER_SIZE = value}, Hash.BUFFER_SIZE, blockSize)) {
            for (i in 0..10) {
                let data = Array<Byte>(i * 13, repeat: 0)
                Random().nextUInt8s(data)

                let stream = ByteBuffer(data)
                let hashResult1 = hash.computeBytes(data)
                let hashResult2 = hash.computeStream(stream, length: -1)
                // areEqual(hashResult1, hashResult2, "${hash.name} stream is not equal")
                @Expect(hashResult1, hashResult2)

                let hashResult3 = hash.computeBytes(data.subArray(i, i * 7))
                stream.seek(SeekPosition.Begin(i))
                let hashResult4 = hash.computeStream(stream, length: i * 7)
                //areEqual(hashResult3, hashResult4, "${hash.name} stream is not equal")
                @Expect(hashResult3, hashResult4)

                let hashResult5 = hash.computeBytes(data)
                hash.initialize()
                hash.transformBytes(data, i, i * 3)
                stream.seek(SeekPosition.Begin(i * 3))
                hash.transformStream(stream, length: i * 2)
                hash.transformBytes(data, i * 5)
                let hashResult6 = hash.transformFinal()
                // areEqual(hashResult5, hashResult6, "${hash.name} stream is not equal")
                @Expect(hashResult5, hashResult6)
            }

            let sizes = [1, 11, 63, 64, 65, 127, 128, 129, 255, 256, 257, 511, 512, 513, 1023, 1024, 1025, 4011, 64000,
                66000, 250000, Hash.BUFFER_SIZE * 20 + 511]
            for (size in sizes) {
                let data = Array<Byte>(size, repeat: 0)
                Random().nextUInt8s(data)
                let stream = ByteBuffer(data)
                let hashResult1 = hash.computeBytes(data)
                let hashResult2 = hash.computeStream(stream, length: -1)
                // areEqual(hashResult1, hashResult2, "${hash.name} stream is not equal")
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
        }
    }

    public func testHashFile(hash: IHash, blockSize: Int64): Unit {
        let fileName = Directory.createTemp("tmpFileForTest").toString()
        try (v = ValueRestorer({value: Int64 => Hash.BUFFER_SIZE = value}, Hash.BUFFER_SIZE, blockSize)) {
            for (i in 0..10) {
                let tempData = Array<Byte>(i * 13, repeat: 0)
                Random().nextUInt8s(tempData)
                try (tempFile = File.createTemp(fileName)) {
                    tempFile.write(tempData)
                }
                let hashResult1 = hash.computeBytes(tempData)
                let hashResult2 = hash.computeFile(fileName, 0, -1)
                @Expect(hashResult1, hashResult2)

                let hashResult3 = hash.computeBytes(tempData.subArray(i, i * 7))
                let hashResult4 = hash.computeFile(fileName, i, i * 7)
                @Expect(hashResult3, hashResult4)

                let hashResult5 = hash.computeBytes(tempData)
                hash.initialize()
                hash.transformBytes(tempData, 0, i * 3)
                hash.transformFile(fileName, i * 3, i * 2)
                hash.transformBytes(tempData, i * 5)
                let hashResult6 = hash.transformFinal()
                @Expect(hashResult5, hashResult6)
                // let hashResult6 = hash.transformFinal()
                // @Expect(hashResult5, hashResult6)

            }
            let sizes = [1, 11, 63, 64, 65, 127, 128, 129, 255, 256, 257, 511, 512, 513, 1023, 1024, 1025, 4011, 64000,
                66000, 250000, Hash.BUFFER_SIZE * 20 + 511]
            for (size in sizes) {
                let tempData = Array<Byte>(size, repeat: 0)
                Random().nextUInt8s(tempData)
                try (tempFile = File.createTemp(fileName)) {
                    tempFile.write(tempData)
                }
                let hashResult1 = hash.computeBytes(tempData)
                let hashResult2 = hash.computeFile(fileName, 0, -1)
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
            remove(fileName)
        }
    }
}
