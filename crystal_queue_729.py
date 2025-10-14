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

    def peek(self):
        """
        Returns the item at the front of the queue without removing it.
        Returns None if the queue is empty.
        """
        if not self.is_empty():
            return self._queue[0]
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


# Example usage:
# my_crystal = Crystal()
# my_crystal.add_to_queue("First")
# my_crystal.add_to_queue("Second")
# print(my_crystal.remove_from_queue())  # Output: "First"
# print(my_crystal.peek())  # Output: "Second"
# print(my_crystal.size())  # Output: 1