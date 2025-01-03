package hashlib4cj.toolkit

import std.fs.*
import std.io.*
import std.collection.*

public func readFileAllLines(path: String): Array<String> {
    let list = ArrayList<String>()
    try (file = File(path, Read)) {
        let lines = StringReader(file).lines()
        for (line in lines) {
            list.append(line)
        }
    }
    return list.toArray()
}
