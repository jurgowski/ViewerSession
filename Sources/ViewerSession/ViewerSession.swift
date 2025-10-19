//  Created by Krys Jurgowski on 4/29/18.

import Foundation
import Dispatch

/*
 A simple container for Dependency Injection of Object types.
 */
public final class ViewerSession: @unchecked Sendable {
    public let userId: String
    
    /**
     All initial objects must be unique types.
     */
    public init (userId: String, initialObjects: [AnyObject] = []) {
        self.userId = userId
        self.initialDependencies = Dictionary(uniqueKeysWithValues: initialObjects.map { ( DependencyIdentifier.single(ObjectIdentifier(type(of: $0))), $0 ) })
    }

    private var map: DependencyMap = DependencyMap()
    private let initialDependencies: [DependencyIdentifier: AnyObject]
    private let queue: DispatchQueue = DispatchQueue(label: "session_lock", attributes: .concurrent)
}

public extension ViewerSession {
    /**
     Provides dependency based on object type.
     Guarantees a single instance per object type.
     */
    func provide<Instance>(constructor:@escaping ()->Instance) -> Instance {
        provide(identifier: .single(ObjectIdentifier(Instance.self)), constructor: constructor)
    }
    
    /**
     Provides dependency based on key + object type.
     Guarantees a single instance per key and type pair.
     */
    func provide<Instance>(key: String, constructor:@escaping ()->Instance) -> Instance {
        provide(identifier: .multiple(key, ObjectIdentifier(Instance.self)), constructor: constructor)
    }
    
    /**
     Provides dependencies that were provided at initialization.
     Will fatal if dependency was not provided with initializer.
     */
    func provide<Instance>(type: Instance.Type) -> Instance {
        let identifier: DependencyIdentifier = .single(ObjectIdentifier(Instance.self))
        guard let dependency = initialDependencies[identifier] else { fatalError("Dependency not set during initialization for \(Instance.self)") }
        return dependency as! Instance
    }
}

extension ViewerSession {
    private func provide<T>(identifier: DependencyIdentifier, constructor:@escaping ()->T) -> T {
        var dependency : Dependency<T>?
        queue.sync {
            dependency = map[identifier]
        }
        if let dependency = dependency {
            return dependency.get()
        }
        queue.sync(flags: .barrier) {
            dependency = map[identifier]
            if dependency == nil {
                let newDependency = Dependency({ constructor() })
                map[identifier] = newDependency
                dependency = newDependency
            }
        }
        return dependency!.get()
    }
}
