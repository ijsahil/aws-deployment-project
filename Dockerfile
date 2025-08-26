# Start with a base image that has Python pre-installed
FROM python:3.8-slim

# Set the working directory inside the container
WORKDIR /app

# Copy the files from your computer into the container
COPY . .

# Install the libraries from requirements.txt
RUN pip install -r requirements.txt

# Tell Docker the container listens on port 5000
EXPOSE 5000

# The command to run when the container starts
CMD ["python", "app.py"]
