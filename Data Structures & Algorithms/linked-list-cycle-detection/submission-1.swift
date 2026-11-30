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
        var link1 = head
        var link2 = head
        while link2?.next != nil {
            link1 = link1?.next
            link2 = link2?.next?.next

            if link1 === link2 {
                return true
            }
        }

        return false
    }
}
