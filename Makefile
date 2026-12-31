.PHONY: build clean

build:
	mvn -f services/pom.xml clean package

clean:
	mvn -f services/pom.xml clean
