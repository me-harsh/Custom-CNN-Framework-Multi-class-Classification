#ifndef MODEL_H
#define MODEL_H

#include <vector>
#include <memory>
#include <random>
#include <string>
#include <fstream>
#include "layers.h"

class Model {
private:
    std::vector<std::unique_ptr<Layer>> layers;
    double learning_rate;
    
public:
    Model(double lr = 0.01) : learning_rate(lr) {}
    
    void add(std::unique_ptr<Layer> layer) {
        layers.push_back(std::move(layer));
    }
    
    std::vector<double> predict(const std::vector<double>& input) {
        std::vector<double> output = input;
        for (auto& layer : layers) {
            output = layer->forward(output);
        }
        return output;
    }
    
    void train(const std::vector<std::vector<double>>& x_train, 
               const std::vector<std::vector<double>>& y_train, 
               int epochs, 
               int batch_size);
    
    double cross_entropy_loss(const std::vector<double>& y_pred, const std::vector<double>& y_true);
    std::vector<double> cross_entropy_loss_derivative(const std::vector<double>& y_pred, const std::vector<double>& y_true);
    
    // Save model weights to a file
    bool save_weights(const std::string& filename) {
        std::ofstream file(filename, std::ios::binary);
        if (!file.is_open()) {
            return false;
        }
        
        // Save number of layers
        size_t num_layers = layers.size();
        file.write(reinterpret_cast<const char*>(&num_layers), sizeof(num_layers));
        
        // Save learning rate
        file.write(reinterpret_cast<const char*>(&learning_rate), sizeof(learning_rate));
        
        // Save each layer's weights
        for (auto& layer : layers) {
            if (!layer->save_weights(file)) {
                file.close();
                return false;
            }
        }
        
        file.close();
        return true;
    }
    
    // Load model weights from a file
    bool load_weights(const std::string& filename) {
        std::ifstream file(filename, std::ios::binary);
        if (!file.is_open()) {
            return false;
        }
        
        // Load number of layers
        size_t num_layers;
        file.read(reinterpret_cast<char*>(&num_layers), sizeof(num_layers));
        
        // Check if the model has the same number of layers
        if (num_layers != layers.size()) {
            file.close();
            return false;
        }
        
        // Load learning rate
        file.read(reinterpret_cast<char*>(&learning_rate), sizeof(learning_rate));
        
        // Load each layer's weights
        for (auto& layer : layers) {
            if (!layer->load_weights(file)) {
                file.close();
                return false;
            }
        }
        
        file.close();
        return true;
    }
};

#endif // MODEL_H 