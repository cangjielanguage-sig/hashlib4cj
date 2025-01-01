package hashlib4cj.toolkit

import std.fs.*
import std.io.*
import std.collection.*

public func readFileAllLines(name: String): Array<String> {
    let list = ArrayList<String>()
    try (file = File(name, Read)) {
        let line = StringReader(file).lines()
        for (l in line) {
            list.append(l)
        }
    }
    return list.toArray()
}
