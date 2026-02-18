# Projeto de Blog na Nuvem com Azure

![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge\&logo=github\&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-2496ED?style=for-the-badge\&logo=docker\&logoColor=white)
![NGINX](https://img.shields.io/badge/NGINX-009639?style=for-the-badge\&logo=nginx\&logoColor=white)
![Microsoft Azure](https://img.shields.io/badge/Azure-0078D4?style=for-the-badge\&logo=microsoft-azure\&logoColor=white)

## 📌 Sobre o Projeto

Este projeto foi desenvolvido durante o curso Microsoft Azure Cloud Native 2026, promovido pela Digital Innovation One (DIO). 

Consiste em um Blog web hospedado na nuvem utilizando serviços da Microsoft Azure, com deploy via containers usando Docker e hospedagem em Azure Container Apps.
O objetivo é demonstrar o funcionamento de aplicações web hospedadas na nuvem, acessíveis publicamente via URL.

O blog é composto por páginas estáticas servidas pelo NGINX dentro de um container Docker.

## Estrutura do Projeto

* `Blog/html/index.html` – Página inicial do blog
* `Blog/html/create-post.html` – Tela para criação de novos posts
* `Blog/html/post-detail.html` – Detalhe de cada post
* `Dockerfile` – Configuração do container com NGINX
* `img/` – Capturas de tela da aplicação e diagrama do projeto
* `script.ps1` – Registro e anotação dos comandos utilizados no projeto

#### Diagrama do Projeto

<img src="img/diagrama-projeto.png" width="70%" />

## Screenshots

#### Tela Inicial do Blog

<img src="img/blog-index.png" width="70%" />

#### Tela de Criação de Post

<img src="img/blog-create-post.png" width="70%" />

#### Tela de Detalhe do Post

<img src="img/blog-post-detail.png" width="70%" />

#### Página Inicial com Posts

<img src="img/blog-home-posts.png" width="70%" />

## ▶️ Como Rodar o Projeto

Para rodar o projeto e reproduzir o deploy, foi utilizado:

* Use terminal PowerShell no Visual Studio Code
* Extensão do PowerShell no VS Code
* Azure CLI autenticado na conta da Microsoft Azure

O passo a passo completo de build da imagem Docker, execução local, criação dos recursos na nuvem e publicação do container está documentado no arquivo `script.ps1`.

> Basta abrir o projeto no VS Code, garantir que o Azure CLI esteja logado (`az login`) e seguir os comandos registrados no `script.ps1`, substituindo os placeholders pelos seus próprios valores.

## Registro dos Comandos

O projeto inclui um arquivo `script.ps1` utilizado como registro e anotação dos comandos executados durante o desenvolvimento e deploy da aplicação.

Esse arquivo serve para:

* Documentar o passo a passo do processo de build da imagem Docker
* Registrar os comandos usados para criação de recursos na Microsoft Azure
* Explicar o fluxo de publicação da imagem no Azure Container Registry
* Demonstrar o processo de criação e publicação do app no Azure Container Apps

> O `script.ps1` não foi criado para automação, mas sim como material de estudo e documentação dos comandos utilizados ao longo do projeto.

## Tecnologias Utilizadas

| Tecnologia               | Finalidade                              |
| ------------------------ | --------------------------------------- |
| Docker                   | Containerização da aplicação            |
| NGINX                    | Servir páginas estáticas                |
| Microsoft Azure          | Hospedagem do container                 |
| Azure Container Registry | Armazenamento da imagem Docker          |
| Azure Container Apps     | Publicação do container com URL pública |

## Aprendizados

* Build e deploy de aplicações web em containers
* Publicação de imagens no Azure Container Registry
* Criação e exposição pública de aplicações com Azure Container Apps
* Boas práticas de segurança ao documentar comandos

## 👩‍💻 Autora

Milla Regina Lopes Vieira – [LinkedIn](https://www.linkedin.com/in/milla-regina-468020206/)