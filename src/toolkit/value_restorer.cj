package hashlib4cj.toolkit

// 在构建时设置为临时值，在释放时设置回初始值，配合try语句使用
public class ValueRestorer <: Resource {
    var _originValue: Any
    var _valueSetter: (value: Any) -> Unit

    public func isClosed(): Bool {
        true
    }

    public func close(): Unit {
        _valueSetter(_originValue)
    }

    public init(valueSetter: (value: Any) -> Unit, originValue: Any, tempValue: Any) {
        _valueSetter = valueSetter
        _originValue = originValue
        _valueSetter(tempValue)
    }
}
