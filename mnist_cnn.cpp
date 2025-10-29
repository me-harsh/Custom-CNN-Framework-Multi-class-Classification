#include <iostream>
#include <memory>
#include <chrono>
#include <iomanip>
#include <fstream>
#include <string>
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

// Generate Kaggle submission file
void generate_submission(Model& model, const std::vector<std::vector<double>>& x_test, const std::string& output_path) {
    std::ofstream submission_file(output_path);
    if (!submission_file.is_open()) {
        throw std::runtime_error("Failed to open file for writing: " + output_path);
    }
    
    // Write header
    submission_file << "ImageId,Label" << std::endl;
    
    // Generate predictions
    for (size_t i = 0; i < x_test.size(); i++) {
        // Make prediction
        std::vector<double> pred = model.predict(x_test[i]);
        
        // Find predicted class (index of max value)
        size_t pred_class = std::max_element(pred.begin(), pred.end()) - pred.begin();
        
        // Write to file (ImageId is 1-indexed in Kaggle's format)
        submission_file << (i + 1) << "," << pred_class << std::endl;
    }
    
    submission_file.close();
    std::cout << "Submission file generated at: " << output_path << std::endl;
}

// Create the CNN model
std::unique_ptr<Model> create_model(double learning_rate = 0.005) {
    auto model = std::make_unique<Model>(learning_rate);
    
    // MNIST images are 28x28 pixels with 1 channel
    const size_t img_height = 28;
    const size_t img_width = 28;
    const size_t img_channels = 1;
    
    // Add Conv2D layer - 1
    model->add(std::make_unique<Conv2D>(
        img_height, img_width, img_channels, 
        3, // kernel size 
        16, // filters
        1, // stride
        1  // padding
    ));
    
    // Add ReLU activation
    model->add(std::make_unique<ReLU>());
    
    // Add MaxPool layer - 1
    model->add(std::make_unique<MaxPool2D>(
        28, // height after padding
        28, // width after padding
        16, // channels (from prev conv layer)
        2,  // pool size
        2   // stride
    ));
    
    // Add Conv2D layer - 2
    model->add(std::make_unique<Conv2D>(
        14, // height after maxpool
        14, // width after maxpool
        16, // channels from prev layer
        3,  // kernel size
        32, // filters
        1,  // stride
        1   // padding
    ));
    
    // Add ReLU activation
    model->add(std::make_unique<ReLU>());
    
    // Add MaxPool layer - 2
    model->add(std::make_unique<MaxPool2D>(
        14, // height after padding
        14, // width after padding
        32, // channels (from prev conv layer)
        2,  // pool size
        2   // stride
    ));
    
    // Flatten layer (7x7x32 = 1568)
    model->add(std::make_unique<Flatten>());
    
    // Dense layer
    model->add(std::make_unique<Dense>(128));
    
    // Add ReLU activation
    model->add(std::make_unique<ReLU>());
    
    // Output layer
    model->add(std::make_unique<Dense>(10));
    
    // Add Softmax activation
    model->add(std::make_unique<Softmax>());
    
    return model;
}

int main(int argc, char** argv) {
    // File paths
    std::string train_path = "train.csv";
    std::string test_path = "test.csv";
    std::string model_path = "mnist_model.bin";
    std::string submission_path = "submission.csv";
    
    // Default settings
    bool should_train = true;
    bool load_model = false;
    bool save_model = true;
    int epochs = 50;
    
    // Parse command line arguments
    for (int i = 1; i < argc; i++) {
        std::string arg = argv[i];
        if (arg == "--no-train") {
            should_train = false;
        } else if (arg == "--load-model") {
            load_model = true;
        } else if (arg == "--no-save-model") {
            save_model = false;
        } else if (arg == "--epochs" && i + 1 < argc) {
            epochs = std::stoi(argv[i + 1]);
            i++;
        } else if (arg == "--model-path" && i + 1 < argc) {
            model_path = argv[i + 1];
            i++;
        } else if (arg == "--submission-path" && i + 1 < argc) {
            submission_path = argv[i + 1];
            i++;
        } else if (arg == "--help") {
            std::cout << "Usage: " << argv[0] << " [options]" << std::endl;
            std::cout << "Options:" << std::endl;
            std::cout << "  --no-train             Skip training and only generate submission" << std::endl;
            std::cout << "  --load-model           Load a pre-trained model" << std::endl;
            std::cout << "  --no-save-model        Don't save the trained model" << std::endl;
            std::cout << "  --epochs <num>         Number of training epochs (default: 50)" << std::endl;
            std::cout << "  --model-path <path>    Path to save/load model (default: mnist_model.bin)" << std::endl;
            std::cout << "  --submission-path <p>  Path to save submission file (default: submission.csv)" << std::endl;
            return 0;
        }
    }
    
    try {
        // Create model
        std::unique_ptr<Model> model = create_model();
        std::cout << "Model created successfully" << std::endl;
        
        // Load model if requested
        if (load_model) {
            std::cout << "Loading model from " << model_path << "..." << std::endl;
            if (model->load_weights(model_path)) {
                std::cout << "Model loaded successfully" << std::endl;
            } else {
                std::cerr << "Failed to load model" << std::endl;
                return 1;
            }
        }
        
        // Training phase
        if (should_train) {
            std::cout << "Loading training dataset from: " << train_path << std::endl;
            
            // Load training data
            auto [x_train_full, y_train_full] = DataLoader::load_mnist_data(train_path, true, 1.0);
            std::cout << "Loaded " << x_train_full.size() << " training samples" << std::endl;
            
            // Split training data into training and validation sets
            size_t validation_size = static_cast<size_t>(x_train_full.size() * 0.1); // Use 10% for validation
            size_t train_size = x_train_full.size() - validation_size;
            
            std::vector<std::vector<double>> x_train(x_train_full.begin(), x_train_full.begin() + train_size);
            std::vector<std::vector<double>> y_train(y_train_full.begin(), y_train_full.begin() + train_size);
            
            std::vector<std::vector<double>> x_val(x_train_full.begin() + train_size, x_train_full.end());
            std::vector<std::vector<double>> y_val(y_train_full.begin() + train_size, y_train_full.end());
            
            std::cout << "Using " << x_train.size() << " samples for training and " << x_val.size() << " samples for validation" << std::endl;
            
            // MNIST images are 28x28 pixels
            const size_t img_height = 28;
            const size_t img_width = 28;
            const size_t img_channels = 1; // grayscale
            
            // Reshape flat data to image format
            auto x_train_images = DataLoader::reshape_to_images(x_train, img_height, img_width);
            auto x_val_images = DataLoader::reshape_to_images(x_val, img_height, img_width);
            
            // Convert to CNN input format (flattened with channels)
            auto x_train_cnn = DataLoader::images_to_cnn_input(x_train_images, img_height, img_width, img_channels);
            auto x_val_cnn = DataLoader::images_to_cnn_input(x_val_images, img_height, img_width, img_channels);
            
            // Train the model with mini-batches
            auto start_time = std::chrono::high_resolution_clock::now();
            
            model->train(x_train_cnn, y_train, epochs, 32); // Train with specified epochs
            
            auto end_time = std::chrono::high_resolution_clock::now();
            auto duration = std::chrono::duration_cast<std::chrono::seconds>(end_time - start_time);
            std::cout << "Training completed in " << duration.count() << " seconds" << std::endl;
            
            // Evaluate on validation set
            double val_accuracy = evaluate(*model, x_val_cnn, y_val);
            std::cout << "Validation accuracy: " << std::fixed << std::setprecision(4) << val_accuracy * 100.0 << "%" << std::endl;
            
            // Save model if requested
            if (save_model) {
                std::cout << "Saving model to " << model_path << "..." << std::endl;
                if (model->save_weights(model_path)) {
                    std::cout << "Model saved successfully" << std::endl;
                } else {
                    std::cerr << "Failed to save model" << std::endl;
                }
            }
        }
        
        // Generate submission file
        std::cout << "Loading test dataset from: " << test_path << std::endl;
        std::vector<std::vector<double>> x_test = DataLoader::load_unlabeled_mnist_data(test_path);
        std::cout << "Loaded " << x_test.size() << " test samples" << std::endl;
        
        // MNIST images are 28x28 pixels
        const size_t img_height = 28;
        const size_t img_width = 28;
        const size_t img_channels = 1; // grayscale
        
        // Reshape and convert test data
        auto x_test_images = DataLoader::reshape_to_images(x_test, img_height, img_width);
        auto x_test_cnn = DataLoader::images_to_cnn_input(x_test_images, img_height, img_width, img_channels);
        
        // Generate submission file
        generate_submission(*model, x_test_cnn, submission_path);
        
    } catch (const std::exception& e) {
        std::cerr << "Error: " << e.what() << std::endl;
        return 1;
    }
    
    return 0;
} 