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
    func reorderList(_ head: ListNode?) {
        var slow = head
        var fast = head
        while fast?.next?.next != nil {
            slow = slow?.next
            fast = fast?.next?.next
        }

        let secondHalfHead = slow?.next
        slow?.next = nil
        var reversedSecondHalfHead = reverseList(secondHalfHead)

        var firstHalfHead = head
        while reversedSecondHalfHead != nil {
            let tmp1 = firstHalfHead?.next
            let tmp2 = reversedSecondHalfHead?.next

            firstHalfHead?.next = reversedSecondHalfHead
            reversedSecondHalfHead?.next = tmp1

            firstHalfHead = tmp1
            reversedSecondHalfHead = tmp2
        }
    }

    private func reverseList(_ head: ListNode?) -> ListNode? {
        var previousNode: ListNode? = nil
        var currentNode = head
        while let node = currentNode {
            let nextNode = node.next
            node.next = previousNode
            previousNode = node
            currentNode = nextNode
        }

        return previousNode
    }
}
