package hashlib4cj.toolkit

// 在构建时设置为临时值，在释放时设置回初始值，配合try语句使用
public class ValueRestorer<T> <: Resource {
    var _originValue: T
    var _valueSetter: (value: T) -> Unit

    public func isClosed(): Bool {
        true
    }

    public func close(): Unit {
        _valueSetter(_originValue)
    }

    public init(valueSetter: (value: T) -> Unit, originValue: T, tempValue: T) {
        _valueSetter = valueSetter
        _originValue = originValue
        _valueSetter(tempValue)
    }
}
