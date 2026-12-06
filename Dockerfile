
# 1. Use Python 3.8 as the base image
FROM python:3.8-slim

# 2. Set the working directory inside the container
WORKDIR /app

# 3. Copy requirements.txt into the container
COPY requirements.txt .

# 4. Install Python dependencies
RUN pip install --no-cache-dir "setuptools==44.1.1"
RUN pip install --no-cache-dir -r requirements.txt

# 5. Copy the application files
COPY . .

# 6. Make Flask accessible outside the container
ENV FLASK_APP=app.py
ENV FLASK_RUN_HOST=0.0.0.0

# 7. Expose Flask's port
EXPOSE 5000

# 8. Start the Flask application
CMD ["flask", "run"]
