class Crystal:
    """
    A simple queue management class.
    """
    def __init__(self):
        self._queue = []

    def add_to_queue(self, item):
        """
        Adds an item to the end of the queue.
        """
        self._queue.append(item)

    def remove_from_queue(self):
        """
        Removes and returns the item from the front of the queue.
        Returns None if the queue is empty.
        """
        if not self.is_empty():
            return self._queue.pop(0)
        return None

    def is_empty(self):
        """
        Checks if the queue is empty.
        """
        return len(self._queue) == 0

    def size(self):
        """
        Returns the number of items in the queue.
        """
        return len(self._queue)

    def peek(self):
        """
        Returns the item at the front of the queue without removing it.
        Returns None if the queue is empty.
        """
        if not self.is_empty():
            return self._queue[0]
        return None

    def get_queue(self):
        """
        Returns a copy of the internal queue list.
        """
        return self._queue.copy()

# Example usage:
if __name__ == "__main__":
    c = Crystal()
    c.add_to_queue("first")
    c.add_to_queue("second")
    print(f"Queue size: {c.size()}")  # Queue size: 2
    print(f"Peek front: {c.peek()}")  # Peek front: first
    print(f"Removed item: {c.remove_from_queue()}")  # Removed item: first
    print(f"Queue is empty: {c.is_empty()}")  # Queue is empty: False