#use the official python image from the docker hub
FROM python:3.9-slim

# set the working directory
WORKDIR /app

#copy the current directory content into the container at /app
COPY . /app

#intall the require dependencies
RUN pip install flask

#make port 5000 available to the world outside the container
EXPOSE 5000

#Run app.py when the container launches
CMD ["python", "app.py"]