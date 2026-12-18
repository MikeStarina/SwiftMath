import Foundation

/// Locates mathFonts.bundle without trapping inside Bundle.module.
///
/// The generated accessor checks the app bundle root and an absolute path
/// under .build. A packaged app stores SwiftMath_SwiftMath.bundle in
/// Contents/Resources, and both of those paths are empty on another Mac.
enum MathFontsBundle {
    static func url() -> URL? {
        let wrapper = "SwiftMath_SwiftMath.bundle"
        let nested = "mathFonts.bundle"
        var candidates: [URL] = []
        if let resources = Bundle.main.resourceURL {
            candidates.append(resources.appendingPathComponent(wrapper).appendingPathComponent(nested))
        }
        if let executable = Bundle.main.executableURL?.deletingLastPathComponent() {
            candidates.append(executable.appendingPathComponent(wrapper).appendingPathComponent(nested))
        }
        candidates.append(Bundle.main.bundleURL.appendingPathComponent(wrapper).appendingPathComponent(nested))
        for candidate in candidates where FileManager.default.fileExists(atPath: candidate.path) {
            return candidate
        }
        return Bundle.module.url(forResource: "mathFonts", withExtension: "bundle")
    }
}
