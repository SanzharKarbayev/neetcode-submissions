/**
 * Definition for singly-linked list.
 * class ListNode {
 *     var val: Int
 *     var next: ListNode?
 *     init(_ val: Int) {
 *         self.val = val
 *         self.next = nil
 *     }
 * }
 */

class Solution {
    func hasCycle(_ head: ListNode?) -> Bool {
        var set: Set<ObjectIdentifier> = Set()
        var node = head
        while node != nil {
            let objId = ObjectIdentifier(node!)
            if set.contains(objId) {
                return true
            }
            set.insert(objId)
            node = node?.next
        }

        return false
    }
}
