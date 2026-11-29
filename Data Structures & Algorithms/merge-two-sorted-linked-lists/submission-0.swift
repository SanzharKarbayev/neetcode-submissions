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
    func mergeTwoLists(_ list1: ListNode?, _ list2: ListNode?) -> ListNode? {
        let dummy = ListNode(0)
        var node1 = list1
        var node2 = list2
        var result: ListNode? = dummy

        while node1 != nil && node2 != nil {
            if (node1?.val ?? 0) < (node2?.val ?? 0) {
                result?.next = node1
                node1 = node1?.next
            } else {
                result?.next = node2
                node2 = node2?.next
            }

            result = result?.next
        }

        result?.next = node1 ?? node2

        return dummy.next
    }
}
