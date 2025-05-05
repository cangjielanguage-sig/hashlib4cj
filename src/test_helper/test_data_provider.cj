package hashlib4cj.test_helper

import std.collection.*
import hashlib4cj.*
import std.random.Random
import hashlib4cj.toolkit.*
import std.convert.*
import std.reflect.TypeInfo
import encoding.hex.*
import std.fs.*
import std.io.*

public class TestDataProvider {
    private let hashes: ArrayList<Array<Byte>> = ArrayList<Array<Byte>>()
    private let datas: ArrayList<Array<Byte>> = ArrayList<Array<Byte>>()
    private let repeats: ArrayList<Int64> = ArrayList<Int64>()
    private let hash: IHash
    private var keys: ArrayList<Array<Byte>> = ArrayList<Array<Byte>>()
    private let random = Random(4563487121)
    public prop count: Int64 {
        get() {
            return hashes.size
        }
    }

    protected TestDataProvider(hash: IHash, keys: ArrayList<Array<Byte>>) {
        this.hash = hash
        if (keys.size != 0) {
            this.keys = keys
        }
        if (keys.size != 0) {
            ifNone(hash as IWithKey, {
                => throw Exception("Some of the tests require a hash function with key")
            })
        }
    }

    public func getFileName(): String {
        Path("./").join("test_data").join(TypeInfo.of(hash).name + "_test.txt").toString()
    }

    public func getFilePath(): Path {
        Path("./").join("test_data").join(TypeInfo.of(hash).name + "_test.txt")
    }

    public static func loadFile(hash: IHash): TestDataProvider {
        var keys: ArrayList<Array<Byte>> = ArrayList<Array<Byte>>()
        var testData = TestDataProvider(hash, keys)
        testData.load()
        return testData
    }

    private func load(): Unit {
        // if (!exists(getFileName())) {
        //     save()
        // }
        var lines = readFileAllLines(getFileName())
        let templines = ArrayList<String>()
        for (i in 0..lines.size) {
            if (lines[i].isEmpty()) {
                continue
            }
            let line = lines[i].trimAscii()
            match {
                case line.startsWith("Repeat: ") => repeats.add(Int64.parse(line.removePrefix("Repeat: ")))
                case line.startsWith("Message: ") => datas.add(
                    fromHexString(line.removePrefix("Message: ")).getOrThrow())
                case line == "Message:" => datas.add(Array<Byte>())
                //TODO 统一数据前缀
                case line.startsWith("Text: ") => datas.add(getBytes(line.removePrefix("Text: ")))
                case line.startsWith("Hash: ") => hashes.add(fromHexString(line.removePrefix("Hash: ")).getOrThrow())
                case line.startsWith("Key: ") => keys.add(fromHexString(line.removePrefix("Key: ")).getOrThrow())
                case _ => ()
            }
        }
    }

    public static func saveFile(hash: IHash, keys: ArrayList<Array<Byte>>): Unit {
        let testData = TestDataProvider(hash, keys)
        testData.save()
    }

    private func save() {
        try (file = File.createTemp("./")) {
            let stringWriter = StringWriter<File>(file)
            let maxDataLength = hash.blockSize * 3 + 1
            for (dataLength in 0..=maxDataLength) {
                for (key in keys) {
                    ifSome(hash as IWithKey, {keyed => keyed.key = key})
                }
                saveLine(stringWriter, dataLength)
            }
            if (hash is ICrypto) {
                //let repeats = [167772, 671088]
                let testStr = "abcdefghbcdefghicdefghijdefghijkefghijklfghijklmghijklmnhijklmno"
                let testData = testStr.toArray()
                for (repeat in [167772, 671088]) {
                    hash.initialize()
                    for (_ in 0..repeat) {
                        hash.transformBytes(testData)
                    }
                    let bytes = hash.transformFinal().getBytes()
                    stringWriter.writeln("Repeat: ${(repeat)}")
                    stringWriter.writeln("Text: " + testStr)
                    stringWriter.writeln("Hash: ${toHexString(bytes).toAsciiUpper()}")
                    stringWriter.writeln("")
                    stringWriter.flush()
                }
            }
            removeIfExists(getFileName())
            copy(file.info.path, to: getFilePath(), overwrite: true)
            remove(file.info.path)
        }
    }

    private func saveLine(stringWriter: StringWriter<File>, dataLength: Int64) {
        var data = Array<Byte>(dataLength, repeat: 0)
        random.nextUInt8s(data)
        let bytes = hash.computeBytes(data).getBytes()
        ifSome(hash as IWithKey, {keyed => stringWriter.writeln("Key: " + toHexString(keyed.key))})
        stringWriter.writeln("Repeat: 1")
        stringWriter.writeln("Message: " + toHexString(data))
        stringWriter.writeln("Hash: ${toHexString(bytes).toAsciiUpper()}")
        stringWriter.writeln("")
        stringWriter.flush()
    }

    public func getHash(i: Int64): Array<Byte> {
        return hashes[i].clone()
    }

    public func getData(i: Int64): Array<Byte> {
        return datas[i].clone()
    }

    public func getRepeat(i: Int64): Int64 {
        return repeats[i]
    }

    public func getKey(i: Int64): Array<Byte> {
        return keys[i].clone()
    }
}
