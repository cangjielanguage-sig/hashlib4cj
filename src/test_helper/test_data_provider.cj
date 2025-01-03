package hashlib4cj.test_helper

import std.collection.*
import hashlib4cj.*
import crypto.crypto.SecureRandom
import hashlib4cj.toolkit.*
import std.convert.*
import std.reflect.TypeInfo
import encoding.hex.*
import std.fs.*

public class TestDataProvider {
    private let hashes: ArrayList<Array<Byte>> = ArrayList<Array<Byte>>()
    private let datas: ArrayList<Array<Byte>> = ArrayList<Array<Byte>>()
    private let repeats: ArrayList<Int64> = ArrayList<Int64>()
    private let hash: IHash
    private var keys: ArrayList<Array<Byte>> = ArrayList<Array<Byte>>()
    //原使用梅森旋转，此处为仓颉推荐的安全真随机数
    private let random = SecureRandom()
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
            if (hash is IWithKey) {
                // TODO Debug.assert
            }
        }
    }

    public func getFileName(): String {
        // TODO 可能不止一种路径 需要后续考虑
        Path("./")
            .join("src")
            .join("test_helper")
            .join("test_data")
            .join(TypeInfo.of(hash).name + "_test.txt")
            .toString()
    }

    public static func loadFile(hash: IHash): TestDataProvider {
        var keys: ArrayList<Array<Byte>> = ArrayList<Array<Byte>>()
        var testData = TestDataProvider(hash, keys)
        testData.load()
        return testData
    }

    public func load(): Unit {
        var lines = readFileAllLines(getFileName())
        let templines = ArrayList<String>()
        for (i in 0..lines.size) {
            if (lines[i].isEmpty()) {
                continue
            }
            let line = lines[i].trimAscii()
            // templines.append(lines[i].trimAscii())
            match {
                case line.startsWith("Repeat: ") => repeats.append(Int64.parse(line.removePrefix("Repeat: ")))
                case line.startsWith("Messsage: ") => datas.append(
                    fromHexString(line.removePrefix("Messsage: ")).getOrThrow())
                case line == "Messsage:" => datas.append(Array<Byte>())
                case line == "Text: " => getBytes(line.removePrefix("Text: "))
                case line.startsWith("Hash: ") => hashes.append(fromHexString(line.removePrefix("Hash: ")).getOrThrow())
                case line.startsWith("Key: ") => keys.append(fromHexString(line.removePrefix("Key: ")).getOrThrow())
                case _ => ()
            }
        }
        // TODO assert
    }

    // TODO
    public static func saveFile(hash: IHash, keys: ArrayList<Array<Byte>>): Unit {
        let testData = TestDataProvider(hash, keys)
        testData.save()
    }
    public func save(): Unit {
        throw Exception("Not implemented")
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
