# CNN from Scratch in C++

This project implements a Convolutional Neural Network (CNN) from scratch in C++ without using any external machine learning libraries. The implementation includes all the layers needed for a complete CNN architecture suitable for handwritten digit recognition (MNIST dataset).

## Table of Contents

1. [Features](#features)
2. [Implementation Details](#implementation-details)
3. [Requirements](#requirements)
4. [Building the Project](#building-the-project)
5. [Usage](#usage)
6. [CNN Architecture](#cnn-architecture)
7. [Results](#results)

## Features

- **Built from scratch**: No dependencies on external deep learning libraries
- **Complete CNN components**:
  - Conv2D (convolutional layer)
  - MaxPool2D (max pooling layer)
  - Flatten (flatten layer)
  - Dense (fully connected layer)
  - ReLU (activation function)
  - Softmax (activation function for classification)
- **Model saving/loading**: Save trained models and load them later
- **Kaggle submission**: Generate formatted submission files for the Digits Recognizer competition

## Implementation Details

- **Forward Propagation**: Each layer implements a forward method that takes input data and produces output.
- **Backward Propagation**: Each layer implements a backward method that calculates gradients and updates weights.
- **Stochastic Gradient Descent**: The model uses mini-batch SGD for optimization.
- **Cross-entropy Loss**: Used for classification tasks.
- **Model Persistence**: Binary serialization of model weights and architecture.

## Requirements

- C++17 compatible compiler (g++ or clang++)
- MNIST dataset in CSV format (from Kaggle):
  - `train.csv`: Training data with labels
  - `test.csv`: Test data for submission

## Building the Project

```bash
# Clean and build all targets
make clean && make all

# Build only the digit recognition model
make digit_recognition

# Build only the MNIST CNN (with save/load functionality)
make mnist_cnn
```

## Usage

The project provides two executables:

- `digit_recognition`: Basic CNN implementation
- `mnist_cnn`: Enhanced CNN with model saving/loading and Kaggle submission features

### Training and Using the CNN

```bash
# Train a model for 50 epochs (default) and save to mnist_model.bin
./mnist_cnn

# Train for a specific number of epochs
./mnist_cnn --epochs 100

# Load a pre-trained model and continue training
./mnist_cnn --load-model --epochs 25

# Load a pre-trained model and generate a submission without training
./mnist_cnn --load-model --no-train

# See all available options
./mnist_cnn --help
```

### Command-line Options

```
Usage: ./mnist_cnn [options]
Options:
  --no-train             Skip training and only generate submission
  --load-model           Load a pre-trained model
  --no-save-model        Don't save the trained model
  --epochs <num>         Number of training epochs (default: 50)
  --model-path <path>    Path to save/load model (default: mnist_model.bin)
  --submission-path <p>  Path to save submission file (default: submission.csv)
```

## CNN Architecture

The implemented CNN architecture consists of:

1. **Input Layer**: 28x28 grayscale images (MNIST format)
2. **Convolutional Layer 1**: 16 filters, 3x3 kernel, stride 1, padding 1
3. **ReLU Activation**
4. **Max Pooling Layer 1**: 2x2 pool size, stride 2
5. **Convolutional Layer 2**: 32 filters, 3x3 kernel, stride 1, padding 1
6. **ReLU Activation**
7. **Max Pooling Layer 2**: 2x2 pool size, stride 2
8. **Flatten Layer**: Converts 2D feature maps to 1D vector
9. **Dense Layer 1**: 128 units
10. **ReLU Activation**
11. **Dense Layer 2 (Output)**: 10 units (one per digit)
12. **Softmax Activation**: Converts outputs to probabilities

## Results

When trained for 50 epochs on the MNIST dataset, the model achieves:

- Training with Stochastic Gradient Descent (batch size = 32)
- Loss reduces from ~2.3 to ~0.3 over the training period
- Validation accuracy reaches approximately 92-93%

The model generalizes well to unseen data and can be used to generate submissions for the Kaggle Digit Recognizer competition.

## Academic Statement

This project was implemented as an assignment to demonstrate a deep understanding of:

1. Neural network fundamentals
2. Backpropagation algorithm
3. Convolutional neural networks
4. C++ programming with complex data structures

All code was written from scratch without the use of external machine learning libraries to ensure a thorough understanding of the underlying algorithms and mathematics.

## Future Improvements

- Batch normalization layer
- Dropout layer for regularization
- Additional optimization methods (Adam, RMSProp, etc.)
- Support for reading other dataset formats

## License

This project is open source and available under the MIT License.
