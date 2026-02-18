# Define a imagem base a ser usada (nginx versão alpine)
FROM nginx:alpine

# Copia arquivos do diretório local para o container
COPY Blog/html/ /usr/share/nginx/html/

# Expõe a porta 80 para acesso ao nginx
EXPOSE 80