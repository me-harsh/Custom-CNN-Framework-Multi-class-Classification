CXX = g++
CXXFLAGS = -std=c++17 -Wall -Wextra -O3
TARGETS = digit_recognition mnist_cnn
SRCS_DIGIT = main.cpp model.cpp
SRCS_MNIST = mnist_cnn.cpp model.cpp
OBJS_DIGIT = $(SRCS_DIGIT:.cpp=.o)
OBJS_MNIST = $(SRCS_MNIST:.cpp=.o)

.PHONY: all clean

all: $(TARGETS)

digit_recognition: $(OBJS_DIGIT)
	$(CXX) $(CXXFLAGS) -o $@ $^

mnist_cnn: $(OBJS_MNIST)
	$(CXX) $(CXXFLAGS) -o $@ $^

%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

clean:
	rm -f $(OBJS_DIGIT) $(OBJS_MNIST) $(TARGETS) 