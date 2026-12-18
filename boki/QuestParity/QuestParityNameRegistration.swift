import Foundation
import FirebaseDatabase

extension AuthManager {
    func questRegisterName(_ proposedName: String, completion: @escaping (Bool) -> Void) {
        let name = proposedName.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !name.isEmpty, let userID = currentUserId else { completion(false); return }
        let reference = Database.database().reference().child("users").child(userID)
        reference.runTransactionBlock({ current in
            guard self.currentUserId == userID else { return .abort() }
            guard var profile = current.value as? [String: Any] else { return .success(withValue: current) }
            let saved = profile["userName"]
            guard saved == nil || saved is NSNull || (saved as? String)?.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty == true else { return .abort() }
            profile["userName"] = name
            current.value = profile
            return .success(withValue: current)
        }, andCompletionBlock: { error, committed, snapshot in
            DispatchQueue.main.async {
                completion(error == nil && committed && self.currentUserId == userID
                    && snapshot?.childSnapshot(forPath: "userName").value as? String == name)
            }
        }, withLocalEvents: false)
    }
}
