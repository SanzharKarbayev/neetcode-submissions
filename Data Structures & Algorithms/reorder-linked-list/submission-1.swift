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
        let secondHalfHead = findMid(head)
        let reversedSecondHalfHead = reverseList(secondHalfHead)
        merge(head, reversedSecondHalfHead)
    }

    private func findMid(_ head: ListNode?) -> ListNode? {
        var slow = head
        var fast = head
        while fast?.next?.next != nil {
            slow = slow?.next
            fast = fast?.next?.next
        }

        let result = slow?.next
        slow?.next = nil
        return result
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

    private func merge(_ firstHalf: ListNode?, _ secondHalf: ListNode?) {
        var first = firstHalf
        var second = secondHalf
        while second != nil {
            let tmp1 = first?.next
            let tmp2 = second?.next

            first?.next = second
            second?.next = tmp1

            first = tmp1
            second = tmp2
        }
    }
}
