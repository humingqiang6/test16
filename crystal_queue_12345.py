"""
A class to manage a queue of crystals.
"""
from collections import deque


class Crystal:
    """
    A simple class to represent a Crystal and manage a queue of them.
    """

    def __init__(self):
        """
        Initializes the Crystal manager with an empty queue.
        """
        self._queue = deque()

    def add_crystal(self, name):
        """
        Adds a crystal to the end of the queue.

        Args:
            name (str): The name of the crystal to add.
        """
        self._queue.append(name)

    def remove_crystal(self):
        """
        Removes and returns the name of the crystal from the front of the queue.

        Returns:
            str: The name of the crystal removed, or None if the queue is empty.
        """
        if self._queue:
            return self._queue.popleft()
        return None

    def peek(self):
        """
        Returns the name of the crystal at the front of the queue without removing it.

        Returns:
            str: The name of the front crystal, or None if the queue is empty.
        """
        if self._queue:
            return self._queue[0]
        return None

    def size(self):
        """
        Returns the number of crystals currently in the queue.

        Returns:
            int: The size of the queue.
        """
        return len(self._queue)

    def is_empty(self):
        """
        Checks if the queue is empty.

        Returns:
            bool: True if the queue is empty, False otherwise.
        """
        return len(self._queue) == 0


# Example usage:
if __name__ == "__main__":
    crystal_manager = Crystal()
    crystal_manager.add_crystal("Amethyst")
    crystal_manager.add_crystal("Topaz")
    crystal_manager.add_crystal("Ruby")

    print(f"Queue size: {crystal_manager.size()}")
    print(f"First in queue: {crystal_manager.peek()}")
    print(f"Removed from queue: {crystal_manager.remove_crystal()}")
    print(f"New first in queue: {crystal_manager.peek()}")
    print(f"Queue size: {crystal_manager.size()}")