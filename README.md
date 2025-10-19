#  ViewerSession

A simple dependency injection framework based on Object types. 
Dependencies are lazily initializaed upon reference.

## Usage

Dependencies are intended to be defined through extensions.

```swift
extension ViewerSession {
    var backend: Backend {
        return provide { 
            Backend() 
        }
    }

    var analytics: PushNotifications {
        return provide {
            Analytics(backend: self.backend)
        }
    }
}
```

You can define multiple dependencies of the same type via unique keys. 

```swift
extension ViewerSession {
    var videoCache: FileCache {
        return provide(key: "videos") {
            return FileCache(diskCapacity: 2 * 1024 * 1024 * 1024, // 2 GB
                             cachePath: "video/cache")
        }
    }
}

extension ViewerSession {
    var imageCache: FileCache {
        return provide(key: "images") {
            return FileCache(diskCapacity: 200 * 1024 * 1024, // 200 MB
                             cachePath: "image/cache")
        }
    }
}
```
