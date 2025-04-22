package hashlib4cj.test

import hashlib4cj.*
import hashlib4cj.test_helper.*
import std.random.Random
import std.collection.ArrayList
import hashlib4cj.extensions.*
import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.toolkit.*
import std.io.*
import std.fs.*
import std.reflect.*
import encoding.hex.*

@TestTemplate
public abstract class HashesBaseTest {
    protected let random: Random = Random()
    protected let creators: ArrayList<() -> Any> = ArrayList<() -> Any>()

    @BeforeAll
    protected func initCreator(): Unit {
        creators.add(
            all: ArrayList<() -> Any>(
                [
                    {=> random.nextRune()},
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
                    // TODO 暂时不考虑支持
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

    public func testAll(hash: IHash): Unit {
        // testHashSize(hash)
        // testInitialization(hash)
        // testComputeforms(hash)
        // testHashResult(hash)
        // testMultipleTransformsWithRandomData(hash)
        // testHashStream(hash, 26)
        // testHashStream(hash, Hash.BUFFER_SIZE)
        // testAgainstTestFile(hash)
        // testHashFile(hash, 26)
        // testHashFile(hash, Hash.BUFFER_SIZE)
        // testFastHash32(hash)
        // testKey(hash)
    }

    protected func testHashSize(hash: IHash): Unit {
        @Expect(hash.hashSize, hash.computeBytes(Array<Byte>(0, repeat: 0)).getBytes().size)
    }

    protected func testInitialization(iHash: IHash) {
        let hash = (iHash as Hash).getOrThrow()
        for (i in 0..(hash.blockSize * 3 + 1)) {
            let hash2 = (ClassTypeInfo.of(hash).construct([]) as Hash).getOrThrow()
            let v: Array<Byte> = random.nextBytes(i)

            let h1: HashResult = hash.computeBytes(v)
            let h2: HashResult = hash2.computeBytes(v)
            @Expect(h1,h2)
        }

        hash.transformByte(0x55)
        let r1: HashResult = hash.computeBytes([0x55, 0x55])

        hash.transformByte(0x55)
        hash.initialize()
        let r2: HashResult = hash.computeBytes([0x55, 0x55])

        hash.computeBytes([0x55, 0x55])
        hash.transformByte(0x55)
        hash.transformByte(0x55)
        let r3: HashResult = hash.transformFinal()

        hash.computeBytes([0x55, 0x55])
        hash.initialize()
        hash.transformByte(0x55)
        hash.transformByte(0x55)
        let r4: HashResult = hash.transformFinal()

        hash.transformByte(0x55)
        hash.initialize()
        hash.transformByte(0x55)
        hash.transformByte(0x55)
        let r5: HashResult = hash.transformFinal()

        @Expect(r1, r2)
        @Expect(r2, r3)
        @Expect(r3, r4)
        @Expect(r4, r5)

        hash.initialize()
        let r6: HashResult = hash.transformFinal()
        let r7: HashResult = hash.transformFinal()
        hash.computeBytes([0x55, 0x55])
        let r8: HashResult = hash.transformFinal()

        let hash3 = (ClassTypeInfo.of(hash).construct([]) as Hash).getOrThrow()
        let r9: HashResult = hash3.transformFinal()

        @Expect(r6, r7)
        @Expect(r7, r8)
        @Expect(r9, r9)

        hash.initialize()
        hash.transformByte(0x55)
        let h1: HashResult = hash.transformFinal()
        hash.initialize()
        hash.transformByte(0x55)
        hash.computeBytes([0x55, 0x55])
        hash.transformByte(0x55)
        let h2: HashResult = hash.transformFinal()

        @Expect(h1, h2)

        hash.initialize()
        hash.transformByte(0x55)
        let h3: HashResult = hash.transformFinal()
        hash.initialize()
        hash.transformByte(0x55)
        hash.computeBytes([0x55, 0x55])
        hash.transformByte(0xA3)
        let h4: HashResult = hash.transformFinal()
        @Expect(h3 != h4)
        //arrayAreNotEqual(h3.getBytes(), h4.getBytes())
        if (hash is IFastHash32) {
            let fastHash: IFastHash32 = (hash as IFastHash32).getOrThrow()
            let fastList: ArrayList<() -> Unit> = ArrayList<() -> Unit>(
                [
                    {=> fastHash.computeByteFast(55)},
                    {=> fastHash.computeBytesFast([0x55, 0x55])},
                    {=> fastHash.computeRuneFast(r'c')},
                    {=> fastHash.computeRunesFast([r'c', r'c'])},
                    {=> fastHash.computeFloat64Fast(3.456489566e156)},
                    {=> fastHash.computeFloat64sFast([3.456489566e156, 3.456489566e156])},
                    {=> fastHash.computeFloat32Fast(3.45698986e16)},
                    {=> fastHash.computeFloat32sFast([3.45698986e16, 3.45698986e16])},
                    {=> fastHash.computeInt32Fast(1234567456)},
                    {=> fastHash.computeInt32sFast([1234567456, 1234567456])},
                    {=> fastHash.computeInt64Fast(7632345678765765765)},
                    {=> fastHash.computeInt64sFast([7632345678765765765, 7632345678765765765])},
                    {=> fastHash.computeInt16Fast(22345)},
                    {=> fastHash.computeInt16sFast([22345, 22345])},
                    {=> fastHash.computeStringFast("test")},
                    {=> fastHash.computeUInt32Fast(3234567456)},
                    {=> fastHash.computeUInt32sFast([3234567456, 3234567456])},
                    {=> fastHash.computeUInt64Fast(9632345678765765765)},
                    {=> fastHash.computeUInt64sFast([9632345678765765765, 9632345678765765765])},
                    {=> fastHash.computeUInt16Fast(42345)},
                    {=> fastHash.computeUInt16sFast([42345, 42345])}
                ]
            )
            // let fast_list: ArrayList<() -> Any> = ArrayList<() -> Any>(
            //     [
            //         
            //         
            //         {=> fast_hash.computeCharsFast(Array<Rune>(['c', 'c']))},
            //         {=> fast_hash.computeDoubleFast(3.456489566e156)},
            //         {=> fast_hash.computeDoublesFast(Array<Double>([3.456489566e156, 3.456489566e156]))},
            //         {=> fast_hash.computeFloatFast(3.45698986e16)},
            //         {=> fast_hash.computeFloatsFast(Array<Float>([3.45698986e16, 3.45698986e16]))},
            //         {=> fast_hash.computeIntFast(1234567456)},
            //         {=> fast_hash.computeIntsFast(Array<Int>([1234567456, 1234567456]))},
            //         {=> fast_hash.computeLongFast(7632345678765765765)},
            //         {=> fast_hash.computeLongsFast(Array<Long>([7632345678765765765, 7632345678765765765]))},
            //         {=> fast_hash.computeShortFast(22345)},
            //         {=> fast_hash.computeShortsFast(Array<Short>([22345, 22345]))},
            //         {=> fast_hash.computeStringFast("test")},
            //         {=> fast_hash.computeUIntFast(3234567456)},
            //         {=> fast_hash.computeUIntsFast(Array<UInt>([3234567456, 3234567456]))},
            //         {=> fast_hash.computeULongFast(9632345678765765765)},
            //         {=> fast_hash.computeULongsFast(Array<ULong>([9632345678765765765, 9632345678765765765]))},
            //         {=> fast_hash.computeUShortFast(42345)},
            //         {=> fast_hash.computeUShortsFast(Array<UShort>([42345, 42345]))}
            //     ]
            // )

            for (fast in fastList) {
                hash.initialize()
                hash.transformByte(0x55)
                let h1: HashResult = hash.transformFinal()
                hash.initialize()
                hash.transformByte(0x55)
                fast()
                hash.transformByte(0xA3)
                let h2: HashResult = hash.transformFinal()

                @Expect(h1 != h2)
            }
        }
    }

    protected func testComputeforms(hash: IHash): Unit {
        for (creator in creators) {
            for (i in 1..10) {
                var data = creator()
                // var setData: Array<Byte> = Array<Byte>(1024, repeat: 0)
                let bytes = convertToBytes(data)
                var res1 = hash.computeAny(data)
                var res2 = hash.computeBytes(bytes)
                areEqual(res1, res2, "${hash.name} computeAny and computeBytes are not equal")
                @Expect(res1, res2)
            }
        }
    }

    protected func testHashResult(hash: IHash): Unit {
        hash.initialize()
        hash.transformBytes(random.nextBytes(64))
        let res1: HashResult = hash.transformFinal().clone()
        let res2 = res1.getBytes().clone()
        let res3: HashResult = hash.computeBytes(random.nextBytes(64))
        let res4 = res3.getBytes().clone()
        @Expect(random.nextBytes(64)!=random.nextBytes(64))
        // TODO areNotEqual(res1, res2) Any类型并不支持比较，res1与res2在编译时即可确定类型，必然不等

        // areNotEqual(res1.getBytes(), res3.getBytes())
        // arrayAreEqual(res1.getBytes(), res2)
        // arrayAreEqual(res3.getBytes(), res4)
        // @Expect(res1==res3&&res4==res2)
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
            @Expect(res1, res2)
            areEqual(res1, res2, "${hash.name},${i} multiple transforms with random data are not equal")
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
            //HACK 一个循环以上的测试，是否能够完成测试存疑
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

    public func testKey(hash: IHash): Unit {
        ifSome(
            hash as IHashWithKey,
            {
                keyedHash =>
                let keyLength = match (keyedHash.keyLength) {
                    case Some(value) => value
                    case None => 251
                }
                let key: Array<Byte> = random.nextBytes(keyLength)
                key[0] = 11

                keyedHash.key = key
                @Expect(key, keyedHash.key)

                keyedHash.key[0] = 12
                @Expect(key, keyedHash.key)

                key[0] = 12
                @Expect(key!=keyedHash.key)

                key[0] = 11
                @Expect(key, keyedHash.key)

                keyedHash.initialize()
                @Expect(key, keyedHash.key)

                keyedHash.computeByte(56)
                @Expect(key, keyedHash.key)

                keyedHash.computeBytes(key)
                @Expect(key, keyedHash.key)

                keyedHash.initialize()
                keyedHash.transformBytes(key)
                keyedHash.transformFinal()
                @Expect(key, keyedHash.key)

                keyedHash.initialize()
                keyedHash.transformBytes(key)
                keyedHash.transformBytes(key)
                let res1 = keyedHash.transformFinal()

                keyedHash.initialize()
                keyedHash.transformBytes(key)
                key[0] = 12
                keyedHash.key = key
                key[0] = 11
                keyedHash.transformBytes(key)
                let res2 = keyedHash.transformFinal()
                // areEqual(res1, res2, "${hash.name} computeAny and computeBytes are not equal")
                @Expect(res1, res2)
            }
        )
        // match (inputHash) {
        //     case hash: IHashWithKey =>
        //         let keyLength = match (hash.keyLength) {
        //             case Some(value) => value
        //             case None => 251
        //         }
        //         let key: Array<Byte> = random.nextBytes(keyLength)
        //         key[0] = 11

        //         hash.Key = key
        //         @Expect(key, hash.Key)

        //         hash.Key[0] = 12
        //         @Expect(key, hash.Key)

        //         key[0] = 12
        //         @Expect(key!=hash.Key)

        //         key[0] = 11
        //         @Expect(key, hash.Key)

        //         hash.initialize()
        //         @Expect(key, hash.Key)

        //         hash.computeByte(56)
        //         @Expect(key, hash.Key)

        //         hash.computeBytes(key)
        //         @Expect(key, hash.Key)

        //         hash.initialize()
        //         hash.transformBytes(key)
        //         hash.transformFinal()
        //         @Expect(key, hash.Key)

        //         hash.initialize()
        //         hash.transformBytes(key)
        //         hash.transformBytes(key)
        //         let res1 = hash.transformFinal()

        //         hash.initialize()
        //         hash.transformBytes(key)
        //         key[0] = 12
        //         hash.Key = key
        //         key[0] = 11
        //         hash.transformBytes(key)
        //         let res2 = hash.transformFinal()
        //         // areEqual(res1, res2, "${hash.name} computeAny and computeBytes are not equal")
        //         @Expect(res1, res2)
        //     case _ => ()
        // }
    }

    public func testHashFile(hash: IHash, blockSize: Int64): Unit {
        let filePath: Path = Path("./tempFile.txt")
        if (exists(filePath)) {
            remove(filePath)
        }
        try (v = ValueRestorer({value: Int64 => Hash.BUFFER_SIZE = value}, Hash.BUFFER_SIZE, blockSize)) {
            //HACK 一个循环以上的测试，是否能够完成测试存疑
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
            ifSome(hash as IWithKey, {v => v.key = testData.getKey(i)})
            @Expect(outputArray, hash.computeBytes(testData.getData(i)).toString())
        }
    }

    public func testFastHash32(hash: IHash): Unit {
        ifSome(
            hash as IFastHash32,
            {
                fastHash => for (i in 0..10) {
                    // Bytes测试
                    var data1: Array<Byte> = random.nextBytes(
                        match (i) {
                            case 0 => 0
                            case _ => Int64(random.nextUInt32() % 200)
                        })
                    let res1 = fastHash.computeBytesFast(data1)
                    let res2 = hash.computeBytes(data1)
                    @Expect(res1, res2.getInt32())

                    // UInt32测试
                    let data2 = random.nextUInt32()
                    let res3 = fastHash.computeUInt32Fast(data2)
                    let res4 = hash.computeUInt32(data2)
                    @Expect(res3, res4.getInt32())

                    // Byte测试
                    let data3 = random.nextUInt8()
                    let res5 = fastHash.computeByteFast(data3)
                    let res6 = hash.computeByte(data3)
                    @Expect(res5, res6.getInt32())

                    // Int32测试
                    let data4 = random.nextInt32()
                    let res7 = fastHash.computeInt32Fast(data4)
                    let res8 = hash.computeInt32(data4)
                    @Expect(res7, res8.getInt32())

                    // Float64测试
                    let data5 = random.nextFloat64()
                    let res9 = fastHash.computeFloat64Fast(data5)
                    let res10 = hash.computeFloat64(data5)
                    @Expect(res9, res10.getInt32())

                    // Int64测试
                    let data6 = random.nextInt64()
                    let res11 = fastHash.computeInt64Fast(data6)
                    let res12 = hash.computeInt64(data6)
                    @Expect(res11, res12.getInt32())

                    // 数组类测试模板
                    func testArray<T>(gen: (Int) -> Array<T>, fast: (Array<T>) -> Int32,
                        normal: (Array<T>) -> HashResult) {
                        let arr = gen(match (i) {
                            case 0 => 0
                            case _ => Int64(random.nextUInt32() % 200)
                        })

                        @Expect(fast(arr), normal(arr).getInt32())
                    }
                    // let arr = random.nextUInt32s(match (i) {
                    //     case 0 => 0
                    //     case _ => Int64(random.nextUInt32() % 200)
                    // })
                    // let res14 = _fastHash.computeUInt32sFast(arr)
                    // let res15 = hash.computeUInt32s(arr)
                    // println("这是第"+i.toString())
                    // println("arr:"+arr.toString())
                    // println("res14:"+res14.toString())
                    // println("res15:"+res15.getInt32().toString())
                    // @Expect(res14, res15.getInt32())

                    // // UInt32数组
                    testArray(
                        random.nextUInt32s,
                        fastHash.computeUInt32sFast,
                        hash.computeUInt32s
                    )

                    // Float32数组
                    testArray(
                        random.nextFloat32s,
                        fastHash.computeFloat32sFast,
                        hash.computeFloat32s
                    )

                    //字符串测试
                    let strData = random.nextString(match (i) {
                        case 0 => 0
                        case _ => Int64(random.nextUInt32() % 200)
                    })
                    let res13 = fastHash.computeStringFast(strData)
                    let res14 = hash.computeStringUTF8(strData)
                    @Expect(res13, res14.getInt32())

                    // Rune测试
                    let runeData = random.nextRune()
                    let res15 = fastHash.computeRuneFast(runeData)
                    let res16 = hash.computeRune(runeData)
                    @Expect(res15, res16.getInt32())
                }
            }
        )
    }
}
