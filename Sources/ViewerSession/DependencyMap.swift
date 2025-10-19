//  Created by Krys Jurgowski on 9/28/25.

import Foundation

class DependencyMap {
    private var map: [DependencyIdentifier: Any]
    
    init(_ map: [DependencyIdentifier: Any] = [:]) {
        self.map = map
    }

    subscript<T>(identifier: DependencyIdentifier) -> Dependency<T>? {
        get { return map[identifier] as! Dependency<T>? }
        set { map[identifier] = newValue }
    }
}
