#ifndef DATA_LOADER_H
#define DATA_LOADER_H

#include <vector>
#include <string>
#include <fstream>
#include <sstream>
#include <iostream>
#include <stdexcept>

class DataLoader {
public:
    // Load CSV data for digit recognition
    static std::pair<std::vector<std::vector<double>>, std::vector<std::vector<double>>> 
    load_mnist_data(const std::string& filepath, bool is_training = true, 
                    double train_ratio = 0.8, bool normalize = true) {
        
        std::ifstream file(filepath);
        if (!file.is_open()) {
            throw std::runtime_error("Failed to open file: " + filepath);
        }
        
        std::vector<std::vector<double>> x_data;
        std::vector<std::vector<double>> y_data;
        
        std::string line;
        // Skip header if it exists
        std::getline(file, line);
        
        // Check if we have a label column (first line after header)
        bool has_labels = true;
        if (!file.eof()) {
            std::string first_data_line;
            std::getline(file, first_data_line);
            file.seekg(0); // Go back to start
            std::getline(file, line); // Skip header again
            
            std::stringstream ss(first_data_line);
            std::string first_value;
            if (std::getline(ss, first_value, ',')) {
                try {
                    int label = std::stoi(first_value);
                    // If we can convert to int and it's between 0-9, assume it's a label
                    has_labels = (label >= 0 && label <= 9);
                } catch (const std::exception&) {
                    has_labels = false;
                }
            }
        }
        
        // Process file based on whether it has labels
        while (std::getline(file, line)) {
            std::stringstream ss(line);
            std::string value;
            std::vector<double> row;
            
            if (has_labels) {
                // First column is the label
                std::getline(ss, value, ',');
                int label = std::stoi(value);
                
                // One-hot encode the label (0-9)
                std::vector<double> one_hot(10, 0.0);
                one_hot[label] = 1.0;
                y_data.push_back(one_hot);
            } else {
                // No labels, just use a placeholder (all zeros)
                y_data.push_back(std::vector<double>(10, 0.0));
            }
            
            // Read pixel values
            while (std::getline(ss, value, ',')) {
                double pixel_value = std::stod(value);
                
                // Normalize to [0, 1] if requested
                if (normalize) {
                    pixel_value /= 255.0;
                }
                
                row.push_back(pixel_value);
            }
            
            x_data.push_back(row);
        }
        
        // If no labels in test data, return as is
        if (!has_labels && !is_training) {
            return {x_data, y_data};
        }
        
        // Split data into train and test if requested
        size_t total_samples = x_data.size();
        size_t train_samples = static_cast<size_t>(total_samples * train_ratio);
        
        if (is_training) {
            return {
                std::vector<std::vector<double>>(x_data.begin(), x_data.begin() + train_samples),
                std::vector<std::vector<double>>(y_data.begin(), y_data.begin() + train_samples)
            };
        } else {
            return {
                std::vector<std::vector<double>>(x_data.begin() + train_samples, x_data.end()),
                std::vector<std::vector<double>>(y_data.begin() + train_samples, y_data.end())
            };
        }
    }
    
    // Load unlabeled CSV data for prediction
    static std::vector<std::vector<double>> 
    load_unlabeled_mnist_data(const std::string& filepath, bool normalize = true) {
        std::ifstream file(filepath);
        if (!file.is_open()) {
            throw std::runtime_error("Failed to open file: " + filepath);
        }
        
        std::vector<std::vector<double>> x_data;
        
        std::string line;
        // Skip header if it exists
        std::getline(file, line);
        
        while (std::getline(file, line)) {
            std::stringstream ss(line);
            std::string value;
            std::vector<double> row;
            
            // Read pixel values
            while (std::getline(ss, value, ',')) {
                double pixel_value = std::stod(value);
                
                // Normalize to [0, 1] if requested
                if (normalize) {
                    pixel_value /= 255.0;
                }
                
                row.push_back(pixel_value);
            }
            
            x_data.push_back(row);
        }
        
        return x_data;
    }
    
    // Reshape flat array to 2D image format (for CNN)
    static std::vector<std::vector<std::vector<double>>> 
    reshape_to_images(const std::vector<std::vector<double>>& flat_data, 
                      size_t height, size_t width) {
        
        std::vector<std::vector<std::vector<double>>> images;
        
        for (const auto& flat_image : flat_data) {
            std::vector<std::vector<double>> image(height, std::vector<double>(width));
            
            for (size_t i = 0; i < height; i++) {
                for (size_t j = 0; j < width; j++) {
                    size_t idx = i * width + j;
                    if (idx < flat_image.size()) {
                        image[i][j] = flat_image[idx];
                    }
                }
            }
            
            images.push_back(image);
        }
        
        return images;
    }
    
    // Convert 2D images to the format expected by our CNN (flattened with channels)
    static std::vector<std::vector<double>> 
    images_to_cnn_input(const std::vector<std::vector<std::vector<double>>>& images, 
                        size_t height, size_t width, size_t channels = 1) {
        
        std::vector<std::vector<double>> cnn_input;
        
        for (const auto& image : images) {
            std::vector<double> flat_image;
            
            // For grayscale, we have only one channel
            for (size_t c = 0; c < channels; c++) {
                for (size_t i = 0; i < height; i++) {
                    for (size_t j = 0; j < width; j++) {
                        flat_image.push_back(image[i][j]);
                    }
                }
            }
            
            cnn_input.push_back(flat_image);
        }
        
        return cnn_input;
    }
};

#endif // DATA_LOADER_H 