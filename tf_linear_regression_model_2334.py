import tensorflow as tf
import numpy as np

# Generate dummy data for demonstration
# Features (X) and target (y) with a linear relationship y = 2*X + 1 plus some noise
X_train = np.random.rand(100, 1).astype(np.float32)
y_train = 2 * X_train + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)

# Define a simple linear regression model using Keras Sequential API
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model with optimizer, loss function, and metrics
model.compile(optimizer='sgd', loss='mean_squared_error', metrics=['mae'])

# Print model summary
model.summary()

# Train the model
print("Training the model...")
model.fit(X_train, y_train, epochs=100, verbose=0)

print("Model training completed.")
print("Example prediction on new data:")
X_test = np.array([[0.5], [0.8]], dtype=np.float32)
predictions = model.predict(X_test)
print(f"Input: {X_test.flatten()}")
print(f"Predicted output: {predictions.flatten()}")