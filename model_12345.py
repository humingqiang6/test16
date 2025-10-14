import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Create a simple Sequential model
model = keras.Sequential([
    layers.Dense(10, activation='relu', input_shape=(784,)),  # Example: 10 neurons, ReLU activation, input size 784
])

# Compile the model (optional for just saving the structure)
# model.compile(optimizer='adam', loss='sparse_categorical_crossentropy')

# Save the model structure (or the entire model)
model.save('my_simple_model.h5') # or 'my_simple_model' for SavedModel format

print("Model created and saved successfully!")