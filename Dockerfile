# Use a base image with Ruby pre-installed.
# Downgrade to Ruby 3.2, BuildWise isn't compatible w/ Ruby 3.3.
FROM ruby:3.2-slim

# Set the working directory
WORKDIR /var/www/sinatra/

# Download and unzip BuildWise to the working directory
# This step assumes the BuildWise zip file is in the build context
ADD buildwise.zip /var/www/sinatra/

RUN apt-get update -qq && apt-get install -y build-essential default-libmysqlclient-dev unzip
RUN mkdir -p /var/www/sinatra/shared \
    && echo "abcde12345" > /var/www/sinatra/shared/server.digest \
    && unzip buildwise.zip -d . \
    && rm buildwise.zip \
    && mv buildwise-* buildwise \
    && cd buildwise \
    && bundle install

# # # Install required gems
# RUN bundle install

# Expose the port the server will run on
EXPOSE 80/tcp 3618/tcp

# Run the BuildWise server when the container starts
CMD ["bash", "buildwise/startup-demo.sh"]
