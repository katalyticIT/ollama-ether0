##
## Dockerfile to get an ollama server with ether0 model aboard
##
## (C) 2026 katalytic IT, www.katalytic-it.com
##

#-- Base image; project was successfully tested with ollama:0.17.7
FROM ollama/ollama:latest


#-- Choose your ether0 model. Currently, tensorblock provides two
# quant types (sizes aprox.):
# Q2_K   -  8.9 GB
# Q3_K_M - 11.5 GB
# For more details see https://huggingface.com/tensorblock/futurehouse_ether0-GGUF
ENV ETHERTAG=Q3_K_M


#-- copy setup script to /tmp folder & execute there
COPY setup.sh /tmp/
RUN  chmod +x /tmp/setup.sh \
 &&  /tmp/setup.sh  hf.co/tensorblock/futurehouse_ether0-GGUF:$ETHERTAG

