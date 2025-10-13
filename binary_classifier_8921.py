import torch
import torch.nn as nn
import torch.optim as optim
import numpy as np

class BinaryClassifier(nn.Module):
    """
    A simple feedforward neural network for binary classification.
    """
    def __init__(self, input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
        super(BinaryClassifier, self).__init__()
        self.network = nn.Sequential(
            nn.Linear(input_size, hidden_size1),
            nn.ReLU(),
            nn.Dropout(dropout_rate),
            nn.Linear(hidden_size1, hidden_size2),
            nn.ReLU(),
            nn.Dropout(dropout_rate),
            nn.Linear(hidden_size2, 1),
            nn.Sigmoid()
        )

    def forward(self, x):
        return self.network(x)

if __name__ == "__main__":
    # Example usage
    input_dim = 10
    model = BinaryClassifier(input_size=input_dim)

    # Example data
    X = torch.randn(32, input_dim)
    y = torch.randint(0, 2, (32, 1)).float()

    # Loss and optimizer
    criterion = nn.BCELoss()
    optimizer = optim.Adam(model.parameters(), lr=0.001)

    # Training loop (dummy)
    model.train()
    for epoch in range(10):
        optimizer.zero_grad()
        outputs = model(X)
        loss = criterion(outputs, y)
        loss.backward()
        optimizer.step()
        print(f'Epoch {epoch+1}/10, Loss: {loss.item():.4f}')

    print("\nModel definition and training loop completed.")
    print(f"Model architecture:\n{model}")
