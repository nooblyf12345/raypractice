# Use a base image that has Python and Ray pre-installed
FROM rayproject/ray:2.49.1-py310

# Set the working directory in the container
WORKDIR /app

# Copy your Python script into the container
COPY model.py /app/model.py

# Install your Python dependencies
RUN pip install "transformers" "fastapi"

# Command to run the service when the container starts
CMD ["serve", "run", "model.py:translator"]