# Use Tomcat 9 official image as base
FROM tomcat:9.0

# Remove default ROOT webapp
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy the WAR file from target folder into Tomcat webapps as ROOT
COPY target/LibraryRegistration.war /usr/local/tomcat/webapps/ROOT.war

# Expose Tomcat port
EXPOSE 8080

# Start Tomcat server
CMD ["catalina.sh", "run"]
