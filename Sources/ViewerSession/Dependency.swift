//  Created by Krys Jurgowski on 9/28/25.

import Foundation

class Dependency<T> {
    private var constructor: (() -> T)?
    private var instance: T?
    
    init(instance: T) {
        self.instance = instance
    }

    init(_ constructor:@escaping () -> T) {
        self.constructor = constructor
    }

    func get() -> T {
        if let instance = instance {
            return instance
        }
        guard let constructor = constructor else {
            fatalError("Circular Dependency in Session: \(T.self)")
        }
        let instance = constructor()
        self.constructor = nil
        self.instance = instance
        return instance
    }
}
