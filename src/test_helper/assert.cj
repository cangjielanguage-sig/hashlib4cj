package hashlib4cj.test_helper

public func areEqual<T>(expected: T, actual: T): Unit where T <: Equatable<T> & ToString {
    if (expected != actual) {
        throw Exception("Expected ${expected} but got ${actual}")
    }
}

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

public func collectionaAreEqual<T>(expected: Array<T>, actual: Array<T>): Unit where T <: Equatable<T> & ToString {
    if (expected.size != actual.size) {
        throw Exception("Not equal length, expected ${expected.size} but got ${actual.size}")
    }
    for (i in 0..expected.size where expected[i] != actual[i]) {
        throw Exception("Expected ${expected[i]} but got ${actual[i]}, index ${i}")
    }
}

public func collectionaAreEqual<T>(expected: Array<T>, actual: Array<T>, messsage: String): Unit where T <: Equatable<T> & ToString {
    if (expected.size != actual.size) {
        throw Exception("Not equal length, expected ${expected.size} but got ${actual.size}")
    }
    for (i in 0..expected.size where expected[i] != actual[i]) {
        throw Exception(messsage)
    }
}
