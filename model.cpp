#include "model.h"
#include <cmath>
#include <iostream>
#include <random>
#include <algorithm>

double Model::cross_entropy_loss(const std::vector<double>& y_pred, const std::vector<double>& y_true) {
    double loss = 0.0;
    for (size_t i = 0; i < y_true.size(); i++) {
        // Add small epsilon to avoid log(0)
        double pred = std::max(y_pred[i], 1e-15);
        loss -= y_true[i] * std::log(pred);
    }
    return loss;
}

std::vector<double> Model::cross_entropy_loss_derivative(const std::vector<double>& y_pred, const std::vector<double>& y_true) {
    std::vector<double> gradient(y_pred.size());
    for (size_t i = 0; i < y_pred.size(); i++) {
        // For softmax + cross-entropy, the gradient is simply pred - true
        gradient[i] = y_pred[i] - y_true[i];
    }
    return gradient;
}

void Model::train(const std::vector<std::vector<double>>& x_train, 
                 const std::vector<std::vector<double>>& y_train, 
                 int epochs, 
                 int batch_size) {
    
    if (x_train.empty() || y_train.empty() || x_train.size() != y_train.size()) {
        throw std::invalid_argument("Invalid training data");
    }
    
    size_t n_samples = x_train.size();
    
    // Create indices for shuffling
    std::vector<size_t> indices(n_samples);
    std::iota(indices.begin(), indices.end(), 0);
    
    std::random_device rd;
    std::mt19937 g(rd());
    
    // Training loop
    for (int epoch = 0; epoch < epochs; epoch++) {
        // Shuffle indices
        std::shuffle(indices.begin(), indices.end(), g);
        
        double total_loss = 0.0;
        
        // Process in batches
        for (size_t batch_start = 0; batch_start < n_samples; batch_start += batch_size) {
            size_t batch_end = std::min(batch_start + batch_size, n_samples);
            size_t batch_size_actual = batch_end - batch_start;
            
            // Accumulate gradients over the batch
            std::vector<double> accumulated_gradients;
            double batch_loss = 0.0;
            
            for (size_t i = batch_start; i < batch_end; i++) {
                size_t idx = indices[i];
                
                // Forward pass
                std::vector<double> output = predict(x_train[idx]);
                
                // Calculate loss
                double loss = cross_entropy_loss(output, y_train[idx]);
                batch_loss += loss;
                
                // Calculate loss gradient
                std::vector<double> loss_grad = cross_entropy_loss_derivative(output, y_train[idx]);
                
                // Initialize accumulated gradients if this is the first sample in batch
                if (accumulated_gradients.empty()) {
                    accumulated_gradients = loss_grad;
                } else {
                    // Add to accumulated gradients
                    for (size_t j = 0; j < loss_grad.size(); j++) {
                        accumulated_gradients[j] += loss_grad[j];
                    }
                }
            }
            
            // Average the gradients over the batch
            for (double& grad : accumulated_gradients) {
                grad /= batch_size_actual;
            }
            
            // Backward pass through all layers
            std::vector<double> gradient = accumulated_gradients;
            for (auto it = layers.rbegin(); it != layers.rend(); ++it) {
                gradient = (*it)->backward(gradient, learning_rate);
            }
            
            total_loss += batch_loss / batch_size_actual;
        }
        
        // Print epoch info
        std::cout << "Epoch " << epoch + 1 << "/" << epochs 
                  << " - Loss: " << total_loss / std::ceil(static_cast<double>(n_samples) / batch_size) 
                  << std::endl;
    }
} 