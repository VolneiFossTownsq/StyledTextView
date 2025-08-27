import Foundation

extension String {
    var localizable: String {
        return NSLocalizedString(self, comment: "")
    }
    
    func localizable(_ arguments: CVarArg...) -> String {
        return String(format: NSLocalizedString(self, comment: ""), arguments: arguments)
    }
}
