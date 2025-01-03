package hashlib4cj.testhelper

import std.collection.*
import hashlib4cj.*
import crypto.crypto.SecureRandom
import hashlib4cj.toolkit.*
import std.convert.*
import encoding.hex.*

enum FileLineHead {
    | Hash | Input | Output
}

public class TestData {
    private let hashes: ArrayList<Array<Byte>> = ArrayList<Array<Byte>>()
    private let datas: ArrayList<Array<Byte>> = ArrayList<Array<Byte>>()
    private let repeats: ArrayList<Int64> = ArrayList<Int64>()
    private let hash: IHash
    private var keys: ArrayList<Array<Byte>> = ArrayList<Array<Byte>>()
    private let random = SecureRandom()
    protected TestData(hash: IHash, keys: ArrayList<Array<Byte>>) {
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
        // TODO 待补充
        throw Exception("not implement")
    }

    public func load(hash: IHash): TestData {
        var keys: ArrayList<Array<Byte>> = ArrayList<Array<Byte>>()
        var testData = TestData(hash, keys)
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
}
