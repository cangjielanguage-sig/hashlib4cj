package hashlib4cj.toolkit

import std.fs.*
import std.io.*
import std.collection.*

public func readFileAllLines(name: String): Array<String> {
    let list = ArrayList<String>()
    try (file = File(name, Read)) {
        let lines = StringReader(file).lines()
        for (line in lines) {
            list.append(line)
        }
    }
    return list.toArray()
}
