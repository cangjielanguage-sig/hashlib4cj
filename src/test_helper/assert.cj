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

public func collectionaAreEqual<T>(expected: Array<T>, actual: Array<UInt8>): Unit {
    //TODO
}


