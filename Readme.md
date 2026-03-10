
# ollama-ether0

Run ollama serving Futurehouses ether0 model while accessing it with your
browser over a nice web interface.

## Introduction

Futurehouses _ether0_ model is a scientific reasoning large language model, dataset, and reward functions
for chemistry. The LLM offers a chat where you may ask specific questions about chemistry, like for
a proposal of a reaction outcome or how to modify a molecule to reach a specific effect like more acidity
or less toxicity. There's a few examples listed below; for more details have a look at
[Futurehouses webpage](https://www.futurehouse.org/research-announcements/ether0-a-scientific-reasoning-model-for-chemistry).

The original model is about 94 GB big - far too much to run it on a consumer market hardware. Even with
professional CUDA devices you'll need more than one card AND a strong server hardware to get this model lifted.

But tensorblock did the job to [requantisize](https://huggingface.co/tensorblock/futurehouse_ether0-GGUF) (or downsize) the model
and to reformat it into the GGUF file format, making it easier to load with tools like ollama. The broke it
down to 2bit and 3bit models which are between 9 and 11 GB in size, fitting the model into the VRAM
of quite a range of affordable GPU. Of course the requantisized models do have a heavy quality loss,
but they give the possibility to get a glimpse into the capabilities of ether0.

![Example screenshot of a conversation with ether0](img/ether0-q3_k_m-screenshot.png "Example Screenshot")

## The components

* [ether0 model](https://github.com/Future-House/ether0): a scientific reasoning model, dataset, and reward functions for chemistry.
* [Ollama server](https://ollama.com): a system for running large language models (LLM) locally on consumer hardware. The project's tagline is "Get up and running with large language models."
* [openwebui](https://docs.openwebui.com): an extensible, feature-rich, and user-friendly self-hosted AI platform designed to operate entirely offline.

## What you need
* A quad-core CPU, at least 16 GB of RAM and 50 GB free disk space.
* A modern Linux system with Nvidias drivers and CUDA installed.
* Docker installed and up and running. Optionally you've got docker-compose installed.

## Start the services

Start the ollama container, serving the ether0 model:

```
docker run -d -it --rm --gpus all --name ether0_ollama -p 11434:11434   katalytic/ollama-ether0:Q3_K_M
```

Start the web user interface:
```
docker run -d --rm -p 8080:8080 --name webui-ollama --add-host=host.docker.internal:host-gateway ghcr.io/open-webui/open-webui:latest
```

Alternatively, you may use the docker-compose file provided in this repository:
```
docker-compose up -d  # start; omit -d if you want to directly see the logs
docker-compose down   # stop;  use ctrl-c in interactive mode
```


## Example tasks for ether0

* Propose a modification of benzoic acid to decrease its pKa by one unit.
* Propose the product of a reaction between malonic acid and 2-phenylbutan-1-ol given that some concentrated sulfuric acid is added, and what are the best conditions for obtaining a high yield?


## Test system

This docker setup was successfully tested in the following environment:
* CPU: Intel(R) Core(TM) i5-4570 CPU @ 3.20GHz (4 cores)
* RAM: 24 GB DDR3
* GPU: NVIDIA GeForce RTX 3060
* OS: Linux 24.04
* CUDA: CUDA Version: 13.0

## Licensing

The software in this repository is licensed under the Apache 2.0 license. Tensorblock licensed their
model under the Apache 2.0 license, too. For more information see the _LICENSE_ file.

## Links

* [Futurehouses webpage](https://www.futurehouse.org/research-announcements/ether0-a-scientific-reasoning-model-for-chemistry)
* [ether0 model at huggingface](https://huggingface.co/futurehouse/ether0)
* [ether0 github repo](https://github.com/Future-House/ether0)
* [Ollama server](https://ollama.com)
* [openwebui](https://docs.openwebui.com)
