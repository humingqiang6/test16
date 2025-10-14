class Crystal:
    """
    A simple queue management class.
    """

    def __init__(self):
        self._queue = []

    def add_to_queue(self, item):
        """
        Adds an item to the back of the queue.
        """
        self._queue.append(item)

    def remove_from_queue(self):
        """
        Removes and returns the item from the front of the queue.
        Returns None if the queue is empty.
        """
        if not self._queue:
            return None
        return self._queue.pop(0)

    def peek(self):
        """
        Returns the item at the front of the queue without removing it.
        Returns None if the queue is empty.
        """
        if not self._queue:
            return None
        return self._queue[0]

    def is_empty(self):
        """
        Checks if the queue is empty.
        Returns True if empty, False otherwise.
        """
        return len(self._queue) == 0

    def size(self):
        """
        Returns the number of items in the queue.
        """
        return len(self._queue)

    def display(self):
        """
        Displays the current state of the queue.
        """
        print(f"Queue: {self._queue}")


# Example usage:
if __name__ == "__main__":
    q = Crystal()
    q.add_to_queue("First")
    q.add_to_queue("Second")
    q.display()  # Queue: ['First', 'Second']
    print(q.remove_from_queue())  # First
    print(q.peek())  # Second
    print(q.is_empty())  # False
    print(q.size())  # 1