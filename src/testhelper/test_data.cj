package hashlib4cj.testhelper

import std.collection.*
import hashlib4cj.*
import crypto.crypto.SecureRandom
import hashlib4cj.toolkit.*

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
        var testData = TestData(hash,keys)
        testData.load()
        return testData
    }

    public func load(): Unit {
        var lines = readFileAllLines(getFileName())
        
    }



}
