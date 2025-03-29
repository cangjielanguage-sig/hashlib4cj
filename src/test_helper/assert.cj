package hashlib4cj.test_helper

// HACK 对于分开执行的单元测试，可能不需要的分别打印信息，此处仅仅用于必要时的Debug
public func areEqual<T>(expected: T, actual: T): Unit where T <: Equatable<T> & ToString {
    if (expected != actual) {
        throw Exception("Expected ${expected} but got ${actual}")
    }
}

// public func areEqual(expected: Any, actual: Any): Unit {
//     if (expected != actual) {
//         throw Exception("Expected ${expected} but got ${actual}")
//     }
// }
public func areEqual<T>(expected: T, actual: T, messsage: String): Unit where T <: Equatable<T> & ToString {
    if (expected != actual) {
        throw Exception(messsage)
    }
}

public func areNotEqual<T>(notExpected: T, actual: T): Unit where T <: Equatable<T> & ToString {
    if (notExpected == actual) {
        throw Exception("Expected ${notExpected} but got ${actual}")
    }
}

public func areNotEqual<T>(notExpected: T, actual: T, messsage: String): Unit where T <: Equatable<T> & ToString {
    if (notExpected == actual) {
        throw Exception(messsage)
    }
}

public func arrayAreEqual<T>(expected: Array<T>, actual: Array<T>): Unit where T <: Equatable<T> & ToString {
    if (expected.size != actual.size) {
        throw Exception("Not equal length, expected ${expected.size} but got ${actual.size}")
    }
    for (i in 0..expected.size where expected[i] != actual[i]) {
        throw Exception("Expected ${expected[i]} but got ${actual[i]}, index ${i}")
    }
}

public func arrayAreEqual<T>(expected: Array<T>, actual: Array<T>, messsage: String): Unit where T <: Equatable<T> & ToString {
    if (expected.size != actual.size) {
        throw Exception("Not equal length, expected ${expected.size} but got ${actual.size}")
    }
    for (i in 0..expected.size where expected[i] != actual[i]) {
        throw Exception(messsage)
    }
}

public func arrayAreNotEqual<T>(expected: Array<T>, actual: Array<T>): Unit where T <: Equatable<T> & ToString {
    if (expected.size != actual.size) {
        return
    }
    for (i in 0..expected.size where expected[i] != actual[i]) {
        return
    }
    throw Exception("arrayAreEqual"+actual.toString())
}

public func arrayAreNotEqual<T>(expected: Array<T>, actual: Array<T>, messsage: String): Unit where T <: Equatable<T> & ToString {
    if (expected.size != actual.size) {
        return
    }
    for (i in 0..expected.size where expected[i] == actual[i]) {
        throw Exception(messsage)
    }
}

public func isTrue(value: Bool): Unit {
    if (!value) {
        throw Exception("Expected true but got false")
    }
}

public func isFalse(value: Bool): Unit {
    if (value) {
        throw Exception("Expected false but got true")
    }
}
