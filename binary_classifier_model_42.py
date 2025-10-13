import torch
import torch.nn as nn
import torch.nn.functional as F

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    It takes a feature vector of size `input_size` and outputs a single value
    representing the probability of the positive class (after sigmoid).
    """
    def __init__(self, input_size: int, hidden_size: int = 64):
        super(BinaryClassifier, self).__init__()
        self.fc1 = nn.Linear(input_size, hidden_size)
        self.fc2 = nn.Linear(hidden_size, 32)
        self.fc3 = nn.Linear(32, 1)  # Single output for binary classification
        self.dropout = nn.Dropout(0.2)

    def forward(self, x: torch.Tensor) -> torch.Tensor:
        x = F.relu(self.fc1(x))
        x = self.dropout(x)
        x = F.relu(self.fc2(x))
        x = self.dropout(x)
        x = torch.sigmoid(self.fc3(x))  # Sigmoid for binary classification probability
        return x

# Example usage:
if __name__ == "__main__":
    input_features = 10
    model = BinaryClassifier(input_size=input_features)
    print(model)

    # Example input tensor (batch_size=5, input_features=10)
    example_input = torch.randn(5, input_features)
    output = model(example_input)
    print(f"Input shape: {example_input.shape}")
    print(f"Output shape: {output.shape}")
    print(f"Output (probabilities): {output}")