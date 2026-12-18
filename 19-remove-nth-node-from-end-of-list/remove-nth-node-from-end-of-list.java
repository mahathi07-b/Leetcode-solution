class Solution {
    public ListNode removeNthFromEnd(ListNode head, int n) {
        ListNode dummy = new ListNode(0, head);
        ListNode fast = dummy;
        ListNode slow = dummy;

        // Advance fast by n + 1 steps so there is an n-node gap between slow and fast
        for (int i = 0; i <= n; i++) {
            fast = fast.next;
        }

        // Move both pointers until fast hits null
        while (fast != null) {
            fast = fast.next;
            slow = slow.next;
        }

        // Unlink the target node
        slow.next = slow.next.next;

        return dummy.next;
    }
}