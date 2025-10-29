#ifndef LAYERS_H
#define LAYERS_H

#include <vector>
#include <random>
#include <cmath>
#include <stdexcept>
#include <iostream>
#include <algorithm>
#include <numeric>
#include <limits>
#include <fstream>

// Base Layer class
class Layer {
public:
    virtual ~Layer() = default;
    virtual std::vector<double> forward(const std::vector<double>& input) = 0;
    virtual std::vector<double> backward(const std::vector<double>& gradient, double learning_rate) = 0;
    virtual void initialize(size_t input_size, size_t output_size) {}
    
    // New methods for saving and loading weights
    virtual bool save_weights(std::ofstream& file) const {
        // Base implementation for layers without weights
        return true;
    }
    
    virtual bool load_weights(std::ifstream& file) {
        // Base implementation for layers without weights
        return true;
    }
};

// Dense (Fully Connected) Layer
class Dense : public Layer {
private:
    std::vector<std::vector<double>> weights;
    std::vector<double> biases;
    std::vector<double> input;
    size_t input_size;
    size_t output_size;
    
    // Xavier initialization
    void xavier_init(size_t in_size, size_t out_size) {
        std::random_device rd;
        std::mt19937 gen(rd());
        double limit = std::sqrt(6.0 / (in_size + out_size));
        std::uniform_real_distribution<double> dis(-limit, limit);
        
        weights.resize(out_size, std::vector<double>(in_size));
        biases.resize(out_size, 0.0);
        
        for (size_t i = 0; i < out_size; i++) {
            for (size_t j = 0; j < in_size; j++) {
                weights[i][j] = dis(gen);
            }
        }
    }
    
public:
    Dense(size_t output_dim) : output_size(output_dim) {}
    
    void initialize(size_t input_dim, size_t output_dim) override {
        input_size = input_dim;
        if (output_dim > 0) {
            output_size = output_dim;
        }
        xavier_init(input_size, output_size);
    }
    
    std::vector<double> forward(const std::vector<double>& input) override {
        if (input.size() != input_size) {
            initialize(input.size(), output_size);
        }
        
        this->input = input;
        std::vector<double> output(output_size, 0.0);
        
        for (size_t i = 0; i < output_size; i++) {
            for (size_t j = 0; j < input_size; j++) {
                output[i] += weights[i][j] * input[j];
            }
            output[i] += biases[i];
        }
        
        return output;
    }
    
    std::vector<double> backward(const std::vector<double>& gradient, double learning_rate) override {
        std::vector<double> input_gradient(input_size, 0.0);
        
        // Update weights and biases
        for (size_t i = 0; i < output_size; i++) {
            for (size_t j = 0; j < input_size; j++) {
                input_gradient[j] += gradient[i] * weights[i][j];
                weights[i][j] -= learning_rate * gradient[i] * input[j];
            }
            biases[i] -= learning_rate * gradient[i];
        }
        
        return input_gradient;
    }
    
    // Save weights and biases to file
    bool save_weights(std::ofstream& file) const override {
        // Save dimensions
        file.write(reinterpret_cast<const char*>(&input_size), sizeof(input_size));
        file.write(reinterpret_cast<const char*>(&output_size), sizeof(output_size));
        
        // Save weights
        for (size_t i = 0; i < output_size; i++) {
            for (size_t j = 0; j < input_size; j++) {
                file.write(reinterpret_cast<const char*>(&weights[i][j]), sizeof(double));
            }
        }
        
        // Save biases
        for (size_t i = 0; i < output_size; i++) {
            file.write(reinterpret_cast<const char*>(&biases[i]), sizeof(double));
        }
        
        return !file.fail();
    }
    
    // Load weights and biases from file
    bool load_weights(std::ifstream& file) override {
        // Load dimensions
        size_t saved_input_size, saved_output_size;
        file.read(reinterpret_cast<char*>(&saved_input_size), sizeof(saved_input_size));
        file.read(reinterpret_cast<char*>(&saved_output_size), sizeof(saved_output_size));
        
        // Check if dimensions match
        if (saved_input_size != input_size || saved_output_size != output_size) {
            if (weights.empty()) {
                // Initialize if not initialized yet
                input_size = saved_input_size;
                output_size = saved_output_size;
                weights.resize(output_size, std::vector<double>(input_size));
                biases.resize(output_size);
            } else {
                return false;
            }
        }
        
        // Load weights
        for (size_t i = 0; i < output_size; i++) {
            for (size_t j = 0; j < input_size; j++) {
                file.read(reinterpret_cast<char*>(&weights[i][j]), sizeof(double));
            }
        }
        
        // Load biases
        for (size_t i = 0; i < output_size; i++) {
            file.read(reinterpret_cast<char*>(&biases[i]), sizeof(double));
        }
        
        return !file.fail();
    }
};

// ReLU Activation Layer
class ReLU : public Layer {
private:
    std::vector<double> output;
    
public:
    std::vector<double> forward(const std::vector<double>& input) override {
        output.resize(input.size());
        for (size_t i = 0; i < input.size(); i++) {
            output[i] = std::max(0.0, input[i]);
        }
        return output;
    }
    
    std::vector<double> backward(const std::vector<double>& gradient, double learning_rate) override {
        std::vector<double> input_gradient(gradient.size());
        for (size_t i = 0; i < gradient.size(); i++) {
            input_gradient[i] = output[i] > 0 ? gradient[i] : 0;
        }
        return input_gradient;
    }
    
    // ReLU has no weights to save
};

// Softmax Activation Layer
class Softmax : public Layer {
private:
    std::vector<double> output;
    
public:
    std::vector<double> forward(const std::vector<double>& input) override {
        output.resize(input.size());
        
        // Find max for numerical stability
        double max_val = *std::max_element(input.begin(), input.end());
        
        // Compute exponentials
        double sum_exp = 0.0;
        for (size_t i = 0; i < input.size(); i++) {
            output[i] = std::exp(input[i] - max_val);
            sum_exp += output[i];
        }
        
        // Normalize
        for (size_t i = 0; i < input.size(); i++) {
            output[i] /= sum_exp;
        }
        
        return output;
    }
    
    std::vector<double> backward(const std::vector<double>& gradient, double learning_rate) override {
        // For softmax, this is typically combined with cross-entropy loss
        // and the derivative is calculated in the loss function
        return gradient;
    }
    
    // Softmax has no weights to save
};

// Flatten Layer
class Flatten : public Layer {
private:
    size_t input_height = 0;
    size_t input_width = 0;
    size_t input_channels = 0;
    
public:
    Flatten() {}
    
    void set_input_shape(size_t height, size_t width, size_t channels) {
        input_height = height;
        input_width = width;
        input_channels = channels;
    }
    
    std::vector<double> forward(const std::vector<double>& input) override {
        // Input is already a flattened vector, just pass it through
        return input;
    }
    
    std::vector<double> backward(const std::vector<double>& gradient, double learning_rate) override {
        // Pass gradient as is for now
        return gradient;
    }
    
    // Save dimensions
    bool save_weights(std::ofstream& file) const override {
        file.write(reinterpret_cast<const char*>(&input_height), sizeof(input_height));
        file.write(reinterpret_cast<const char*>(&input_width), sizeof(input_width));
        file.write(reinterpret_cast<const char*>(&input_channels), sizeof(input_channels));
        return !file.fail();
    }
    
    // Load dimensions
    bool load_weights(std::ifstream& file) override {
        file.read(reinterpret_cast<char*>(&input_height), sizeof(input_height));
        file.read(reinterpret_cast<char*>(&input_width), sizeof(input_width));
        file.read(reinterpret_cast<char*>(&input_channels), sizeof(input_channels));
        return !file.fail();
    }
};

// Convolutional Layer (Conv2D)
class Conv2D : public Layer {
private:
    size_t input_height;
    size_t input_width;
    size_t input_channels;
    size_t kernel_size;
    size_t num_filters;
    size_t stride;
    size_t padding;
    
    // Filters: [num_filters][input_channels][kernel_size][kernel_size]
    std::vector<std::vector<std::vector<std::vector<double>>>> filters;
    std::vector<double> biases;
    
    // For backprop
    std::vector<double> input;
    size_t output_height;
    size_t output_width;
    
    void initialize_filters() {
        std::random_device rd;
        std::mt19937 gen(rd());
        double limit = std::sqrt(6.0 / (input_channels * kernel_size * kernel_size + num_filters));
        std::uniform_real_distribution<double> dis(-limit, limit);
        
        filters.resize(num_filters);
        for (size_t f = 0; f < num_filters; f++) {
            filters[f].resize(input_channels);
            for (size_t c = 0; c < input_channels; c++) {
                filters[f][c].resize(kernel_size);
                for (size_t i = 0; i < kernel_size; i++) {
                    filters[f][c][i].resize(kernel_size);
                    for (size_t j = 0; j < kernel_size; j++) {
                        filters[f][c][i][j] = dis(gen);
                    }
                }
            }
        }
        
        biases.resize(num_filters, 0.0);
    }
    
    // Helper to get value at position with padding
    double get_padded_input(const std::vector<double>& input, int h, int w, int c) {
        // If position is in padding area, return 0
        if (h < 0 || h >= static_cast<int>(input_height) || 
            w < 0 || w >= static_cast<int>(input_width)) {
            return 0.0;
        }
        
        // Calculate index in the flattened input vector
        size_t idx = c * input_height * input_width + h * input_width + w;
        if (idx >= input.size()) {
            return 0.0;
        }
        return input[idx];
    }
    
public:
    Conv2D(size_t in_height, size_t in_width, size_t in_channels, 
           size_t k_size, size_t filters, size_t s = 1, size_t p = 0) :
        input_height(in_height), input_width(in_width), input_channels(in_channels),
        kernel_size(k_size), num_filters(filters), stride(s), padding(p) {
            
        // Calculate output dimensions
        output_height = (input_height - kernel_size + 2 * padding) / stride + 1;
        output_width = (input_width - kernel_size + 2 * padding) / stride + 1;
        
        initialize_filters();
    }
    
    std::vector<double> forward(const std::vector<double>& input) override {
        this->input = input;
        
        // Initialize output tensor: [num_filters][output_height][output_width]
        std::vector<double> output(num_filters * output_height * output_width, 0.0);
        
        // For each filter
        for (size_t f = 0; f < num_filters; f++) {
            // For each position in the output
            for (size_t oh = 0; oh < output_height; oh++) {
                for (size_t ow = 0; ow < output_width; ow++) {
                    // Calculate corresponding position in input
                    int in_h_start = static_cast<int>(oh * stride) - static_cast<int>(padding);
                    int in_w_start = static_cast<int>(ow * stride) - static_cast<int>(padding);
                    
                    double sum = 0.0;
                    
                    // Convolve the filter with the input patch
                    for (size_t c = 0; c < input_channels; c++) {
                        for (size_t kh = 0; kh < kernel_size; kh++) {
                            for (size_t kw = 0; kw < kernel_size; kw++) {
                                int in_h = in_h_start + static_cast<int>(kh);
                                int in_w = in_w_start + static_cast<int>(kw);
                                
                                sum += get_padded_input(input, in_h, in_w, c) * filters[f][c][kh][kw];
                            }
                        }
                    }
                    
                    // Add bias and store in output
                    size_t out_idx = f * output_height * output_width + oh * output_width + ow;
                    output[out_idx] = sum + biases[f];
                }
            }
        }
        
        return output;
    }
    
    std::vector<double> backward(const std::vector<double>& gradient, double learning_rate) override {
        // Initialize gradients for filters and biases
        std::vector<std::vector<std::vector<std::vector<double>>>> filter_gradients(
            num_filters, std::vector<std::vector<std::vector<double>>>(
                input_channels, std::vector<std::vector<double>>(
                    kernel_size, std::vector<double>(kernel_size, 0.0))));
        
        std::vector<double> bias_gradients(num_filters, 0.0);
        
        // Initialize input gradients
        std::vector<double> input_gradients(input_channels * input_height * input_width, 0.0);
        
        // For each filter
        for (size_t f = 0; f < num_filters; f++) {
            // For each position in the output
            for (size_t oh = 0; oh < output_height; oh++) {
                for (size_t ow = 0; ow < output_width; ow++) {
                    size_t out_idx = f * output_height * output_width + oh * output_width + ow;
                    double out_grad = gradient[out_idx];
                    
                    // Calculate corresponding position in input
                    int in_h_start = static_cast<int>(oh * stride) - static_cast<int>(padding);
                    int in_w_start = static_cast<int>(ow * stride) - static_cast<int>(padding);
                    
                    // Update bias gradient
                    bias_gradients[f] += out_grad;
                    
                    // Calculate filter gradients
                    for (size_t c = 0; c < input_channels; c++) {
                        for (size_t kh = 0; kh < kernel_size; kh++) {
                            for (size_t kw = 0; kw < kernel_size; kw++) {
                                int in_h = in_h_start + static_cast<int>(kh);
                                int in_w = in_w_start + static_cast<int>(kw);
                                
                                double in_val = get_padded_input(input, in_h, in_w, c);
                                filter_gradients[f][c][kh][kw] += out_grad * in_val;
                                
                                // Calculate input gradients
                                if (in_h >= 0 && in_h < static_cast<int>(input_height) && 
                                    in_w >= 0 && in_w < static_cast<int>(input_width)) {
                                    size_t in_idx = c * input_height * input_width + in_h * input_width + in_w;
                                    input_gradients[in_idx] += out_grad * filters[f][c][kh][kw];
                                }
                            }
                        }
                    }
                }
            }
        }
        
        // Update filters and biases
        for (size_t f = 0; f < num_filters; f++) {
            for (size_t c = 0; c < input_channels; c++) {
                for (size_t kh = 0; kh < kernel_size; kh++) {
                    for (size_t kw = 0; kw < kernel_size; kw++) {
                        filters[f][c][kh][kw] -= learning_rate * filter_gradients[f][c][kh][kw];
                    }
                }
            }
            biases[f] -= learning_rate * bias_gradients[f];
        }
        
        return input_gradients;
    }
    
    std::pair<size_t, size_t> get_output_dims() const {
        return {output_height, output_width};
    }
    
    size_t get_output_channels() const {
        return num_filters;
    }
    
    // Save convolution layer parameters
    bool save_weights(std::ofstream& file) const override {
        // Save dimensions
        file.write(reinterpret_cast<const char*>(&input_height), sizeof(input_height));
        file.write(reinterpret_cast<const char*>(&input_width), sizeof(input_width));
        file.write(reinterpret_cast<const char*>(&input_channels), sizeof(input_channels));
        file.write(reinterpret_cast<const char*>(&kernel_size), sizeof(kernel_size));
        file.write(reinterpret_cast<const char*>(&num_filters), sizeof(num_filters));
        file.write(reinterpret_cast<const char*>(&stride), sizeof(stride));
        file.write(reinterpret_cast<const char*>(&padding), sizeof(padding));
        
        // Save filters
        for (size_t f = 0; f < num_filters; f++) {
            for (size_t c = 0; c < input_channels; c++) {
                for (size_t kh = 0; kh < kernel_size; kh++) {
                    for (size_t kw = 0; kw < kernel_size; kw++) {
                        file.write(reinterpret_cast<const char*>(&filters[f][c][kh][kw]), sizeof(double));
                    }
                }
            }
        }
        
        // Save biases
        for (size_t f = 0; f < num_filters; f++) {
            file.write(reinterpret_cast<const char*>(&biases[f]), sizeof(double));
        }
        
        return !file.fail();
    }
    
    // Load convolution layer parameters
    bool load_weights(std::ifstream& file) override {
        // Load dimensions
        size_t saved_input_height, saved_input_width, saved_input_channels;
        size_t saved_kernel_size, saved_num_filters, saved_stride, saved_padding;
        
        file.read(reinterpret_cast<char*>(&saved_input_height), sizeof(saved_input_height));
        file.read(reinterpret_cast<char*>(&saved_input_width), sizeof(saved_input_width));
        file.read(reinterpret_cast<char*>(&saved_input_channels), sizeof(saved_input_channels));
        file.read(reinterpret_cast<char*>(&saved_kernel_size), sizeof(saved_kernel_size));
        file.read(reinterpret_cast<char*>(&saved_num_filters), sizeof(saved_num_filters));
        file.read(reinterpret_cast<char*>(&saved_stride), sizeof(saved_stride));
        file.read(reinterpret_cast<char*>(&saved_padding), sizeof(saved_padding));
        
        // Check if dimensions match
        if (saved_input_height != input_height || saved_input_width != input_width ||
            saved_input_channels != input_channels || saved_kernel_size != kernel_size ||
            saved_num_filters != num_filters || saved_stride != stride || 
            saved_padding != padding) {
            return false;
        }
        
        // Load filters
        for (size_t f = 0; f < num_filters; f++) {
            for (size_t c = 0; c < input_channels; c++) {
                for (size_t kh = 0; kh < kernel_size; kh++) {
                    for (size_t kw = 0; kw < kernel_size; kw++) {
                        file.read(reinterpret_cast<char*>(&filters[f][c][kh][kw]), sizeof(double));
                    }
                }
            }
        }
        
        // Load biases
        for (size_t f = 0; f < num_filters; f++) {
            file.read(reinterpret_cast<char*>(&biases[f]), sizeof(double));
        }
        
        return !file.fail();
    }
};

// Max Pooling Layer (MaxPool2D)
class MaxPool2D : public Layer {
private:
    size_t input_height;
    size_t input_width;
    size_t input_channels;
    size_t pool_size;
    size_t stride;
    
    // For backprop
    std::vector<size_t> max_indices;
    std::vector<double> input;
    size_t output_height;
    size_t output_width;
    
public:
    MaxPool2D(size_t in_height, size_t in_width, size_t in_channels, 
              size_t p_size, size_t s = 0) :
        input_height(in_height), input_width(in_width), input_channels(in_channels),
        pool_size(p_size), stride(s == 0 ? p_size : s) {
            
        // Calculate output dimensions
        output_height = (input_height - pool_size) / stride + 1;
        output_width = (input_width - pool_size) / stride + 1;
    }
    
    std::vector<double> forward(const std::vector<double>& input) override {
        this->input = input;
        
        // Initialize output tensor: [channels][output_height][output_width]
        std::vector<double> output(input_channels * output_height * output_width, 0.0);
        
        // Keep track of which indices had the max value
        max_indices.resize(input_channels * output_height * output_width);
        
        // For each channel
        for (size_t c = 0; c < input_channels; c++) {
            // For each position in the output
            for (size_t oh = 0; oh < output_height; oh++) {
                for (size_t ow = 0; ow < output_width; ow++) {
                    // Calculate corresponding position in input
                    size_t in_h_start = oh * stride;
                    size_t in_w_start = ow * stride;
                    
                    // Find max value in the pool region
                    double max_val = std::numeric_limits<double>::lowest();
                    size_t max_idx = 0;
                    
                    for (size_t ph = 0; ph < pool_size; ph++) {
                        for (size_t pw = 0; pw < pool_size; pw++) {
                            size_t in_h = in_h_start + ph;
                            size_t in_w = in_w_start + pw;
                            
                            if (in_h < input_height && in_w < input_width) {
                                size_t in_idx = c * input_height * input_width + in_h * input_width + in_w;
                                
                                if (in_idx < input.size() && input[in_idx] > max_val) {
                                    max_val = input[in_idx];
                                    max_idx = in_idx;
                                }
                            }
                        }
                    }
                    
                    // Store max value and its index
                    size_t out_idx = c * output_height * output_width + oh * output_width + ow;
                    output[out_idx] = max_val;
                    max_indices[out_idx] = max_idx;
                }
            }
        }
        
        return output;
    }
    
    std::vector<double> backward(const std::vector<double>& gradient, double learning_rate) override {
        // Initialize input gradients
        std::vector<double> input_gradients(input_channels * input_height * input_width, 0.0);
        
        // For each position in the output
        for (size_t i = 0; i < gradient.size(); i++) {
            // The gradient flows only through the maximum value from each pool
            input_gradients[max_indices[i]] += gradient[i];
        }
        
        return input_gradients;
    }
    
    std::pair<size_t, size_t> get_output_dims() const {
        return {output_height, output_width};
    }
    
    // Save pooling layer parameters
    bool save_weights(std::ofstream& file) const override {
        // Save dimensions
        file.write(reinterpret_cast<const char*>(&input_height), sizeof(input_height));
        file.write(reinterpret_cast<const char*>(&input_width), sizeof(input_width));
        file.write(reinterpret_cast<const char*>(&input_channels), sizeof(input_channels));
        file.write(reinterpret_cast<const char*>(&pool_size), sizeof(pool_size));
        file.write(reinterpret_cast<const char*>(&stride), sizeof(stride));
        
        return !file.fail();
    }
    
    // Load pooling layer parameters
    bool load_weights(std::ifstream& file) override {
        // Load dimensions
        size_t saved_input_height, saved_input_width, saved_input_channels;
        size_t saved_pool_size, saved_stride;
        
        file.read(reinterpret_cast<char*>(&saved_input_height), sizeof(saved_input_height));
        file.read(reinterpret_cast<char*>(&saved_input_width), sizeof(saved_input_width));
        file.read(reinterpret_cast<char*>(&saved_input_channels), sizeof(saved_input_channels));
        file.read(reinterpret_cast<char*>(&saved_pool_size), sizeof(saved_pool_size));
        file.read(reinterpret_cast<char*>(&saved_stride), sizeof(saved_stride));
        
        // Check if dimensions match
        if (saved_input_height != input_height || saved_input_width != input_width ||
            saved_input_channels != input_channels || saved_pool_size != pool_size ||
            saved_stride != stride) {
            return false;
        }
        
        return !file.fail();
    }
};

#endif // LAYERS_H 