FROM tomcat:9.0

# Remove default apps (optional but clean)
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy WAR into Tomcat
COPY target/myapp.war /usr/local/tomcat/webapps/ROOT.wary

