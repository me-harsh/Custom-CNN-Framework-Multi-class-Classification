#include <iostream>
#include <memory>
#include <chrono>
#include <iomanip>
#include "model.h"
#include "layers.h"
#include "data_loader.h"

// Evaluate model on test data
double evaluate(Model& model, const std::vector<std::vector<double>>& x_test, 
                const std::vector<std::vector<double>>& y_test) {
    
    if (x_test.empty() || y_test.empty() || x_test.size() != y_test.size()) {
        throw std::invalid_argument("Invalid test data");
    }
    
    size_t correct = 0;
    
    for (size_t i = 0; i < x_test.size(); i++) {
        // Make prediction
        std::vector<double> pred = model.predict(x_test[i]);
        
        // Find predicted class (index of max value)
        size_t pred_class = std::max_element(pred.begin(), pred.end()) - pred.begin();
        
        // Find true class
        size_t true_class = std::max_element(y_test[i].begin(), y_test[i].end()) - y_test[i].begin();
        
        if (pred_class == true_class) {
            correct++;
        }
    }
    
    return static_cast<double>(correct) / x_test.size();
}

int main() {
    // Use the specific dataset files
    std::string train_path = "train.csv";
    std::string test_path = "test.csv";
    
    std::cout << "Loading training dataset from: " << train_path << std::endl;
    
    try {
        // Load training data
        auto [x_train_flat, y_train] = DataLoader::load_mnist_data(train_path, true, 1.0); // Use all training data
        std::cout << "Loaded " << x_train_flat.size() << " training samples" << std::endl;
        
        // Load test data - if test.csv has labels
        bool test_has_labels = true;
        std::vector<std::vector<double>> x_test_flat, y_test;
        
        try {
            std::cout << "Loading test dataset from: " << test_path << std::endl;
            auto test_data = DataLoader::load_mnist_data(test_path, false, 1.0);
            x_test_flat = test_data.first;
            y_test = test_data.second;
            std::cout << "Loaded " << x_test_flat.size() << " test samples with labels" << std::endl;
        } catch (const std::exception& e) {
            std::cerr << "Warning: Could not load test data with labels. Assuming test data has no labels." << std::endl;
            test_has_labels = false;
            // If test data has no labels, we'll need to handle it differently
            // For now, we'll just use a portion of training data for testing
            if (x_train_flat.size() > 1000) {
                size_t split_idx = static_cast<size_t>(x_train_flat.size() * 0.8);
                x_test_flat = std::vector<std::vector<double>>(x_train_flat.begin() + split_idx, x_train_flat.end());
                y_test = std::vector<std::vector<double>>(y_train.begin() + split_idx, y_train.end());
                
                // Update training data
                x_train_flat = std::vector<std::vector<double>>(x_train_flat.begin(), x_train_flat.begin() + split_idx);
                y_train = std::vector<std::vector<double>>(y_train.begin(), y_train.begin() + split_idx);
                
                std::cout << "Using " << x_test_flat.size() << " samples from training data for testing" << std::endl;
            }
        }
        
        // MNIST images are 28x28 pixels
        const size_t img_height = 28;
        const size_t img_width = 28;
        const size_t img_channels = 1; // grayscale
        
        // Reshape flat data to image format for visualization
        auto x_train_images = DataLoader::reshape_to_images(x_train_flat, img_height, img_width);
        auto x_test_images = DataLoader::reshape_to_images(x_test_flat, img_height, img_width);
        
        // Convert to CNN input format (flattened with channels)
        auto x_train = DataLoader::images_to_cnn_input(x_train_images, img_height, img_width, img_channels);
        auto x_test = DataLoader::images_to_cnn_input(x_test_images, img_height, img_width, img_channels);
        
        // Create model
        Model model(0.001); // learning rate
        
        // Add Conv2D layer - 1
        model.add(std::make_unique<Conv2D>(
            img_height, img_width, img_channels, 
            3, // kernel size 
            16, // filters
            1, // stride
            1  // padding
        ));
        
        // Add ReLU activation
        model.add(std::make_unique<ReLU>());
        
        // Add MaxPool layer - 1
        model.add(std::make_unique<MaxPool2D>(
            28, // height after padding
            28, // width after padding
            16, // channels (from prev conv layer)
            2,  // pool size
            2   // stride
        ));
        
        // Add Conv2D layer - 2
        model.add(std::make_unique<Conv2D>(
            14, // height after maxpool
            14, // width after maxpool
            16, // channels from prev layer
            3,  // kernel size
            32, // filters
            1,  // stride
            1   // padding
        ));
        
        // Add ReLU activation
        model.add(std::make_unique<ReLU>());
        
        // Add MaxPool layer - 2
        model.add(std::make_unique<MaxPool2D>(
            14, // height after padding
            14, // width after padding
            32, // channels (from prev conv layer)
            2,  // pool size
            2   // stride
        ));
        
        // Flatten layer (7x7x32 = 1568)
        model.add(std::make_unique<Flatten>());
        
        // Dense layer
        model.add(std::make_unique<Dense>(128));
        
        // Add ReLU activation
        model.add(std::make_unique<ReLU>());
        
        // Output layer
        model.add(std::make_unique<Dense>(10));
        
        // Add Softmax activation
        model.add(std::make_unique<Softmax>());
        
        std::cout << "Model created successfully" << std::endl;
        
        // Train the model with mini-batches
        auto start_time = std::chrono::high_resolution_clock::now();
        
        model.train(x_train, y_train, 5, 32); // epochs, batch_size
        
        auto end_time = std::chrono::high_resolution_clock::now();
        auto duration = std::chrono::duration_cast<std::chrono::seconds>(end_time - start_time);
        std::cout << "Training completed in " << duration.count() << " seconds" << std::endl;
        
        if (test_has_labels) {
            // Evaluate model
            double accuracy = evaluate(model, x_test, y_test);
            std::cout << "Test accuracy: " << std::fixed << std::setprecision(4) << accuracy * 100.0 << "%" << std::endl;
        } else {
            std::cout << "No labeled test data available for evaluation" << std::endl;
        }
        
    } catch (const std::exception& e) {
        std::cerr << "Error: " << e.what() << std::endl;
        return 1;
    }
    
    return 0;
}