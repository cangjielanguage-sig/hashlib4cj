package hashlib4cj.toolkit

import std.fs.*
import std.io.*
import std.collection.*

public func readFileAllLines(path: String): Array<String> {
    let list = ArrayList<String>()
    try (file = File(path, Read)) {
        for (line in StringReader(file).lines()) {
            list.add(line)
        }
    }
    return list.toArray()
}
