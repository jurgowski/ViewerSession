//  Created by Krys Jurgowski on 9/28/25.

import Foundation

enum DependencyIdentifier: Hashable {
    case single(ObjectIdentifier)
    case multiple(String, ObjectIdentifier)
}
