# ===============================
# 1️⃣ Build da imagem Docker local
# ===============================
# Build inicial da imagem do app
docker build -t NOME_DA_IMAGEM_LOCAL:latest .

# Rebuild da imagem (caso precise atualizar)
docker build -t NOME_DA_IMAGEM_LOCAL:latest .

# ===============================
# 2️⃣ Rodar o container localmente (opcional)
# ===============================
# Rodar a imagem em um container local mapeando porta 80
docker run -d -p 80:80 NOME_DA_IMAGEM_LOCAL:latest

# Listar todas as imagens Docker locais
docker images

# Listar todos os containers ativos
docker ps

# Listar todos os containers (ativos ou parados)
docker ps -a

# Parar um container específico pelo ID
docker stop ID_DO_CONTAINER

# Verificar conexões na porta 80 no Windows (PowerShell)
Get-NetTCPConnection -LocalPort 80

# ===============================
# 3️⃣ Login no Azure
# ===============================
# Fazer login na sua conta do Azure
az login

# ===============================
# 4️⃣ Criar recursos no Azure
# ===============================
# Criar Resource Group
az group create --name NOME_DO_RESOURCE_GROUP --location LOCALIZACAO_EX_EASTUS

# Criar Azure Container Registry (ACR)
az acr create --resource-group NOME_DO_RESOURCE_GROUP --name NOME_DO_ACR --sku Basic

# Login no ACR
az acr login --name NOME_DO_ACR

# ===============================
# 5️⃣ Preparar e enviar a imagem para o ACR
# ===============================
# Taguear a imagem local para o formato do ACR
docker tag NOME_DA_IMAGEM_LOCAL:latest NOME_DO_ACR.azurecr.io/NOME_DO_REPOSITORIO:latest

# Enviar a imagem para o ACR
docker push NOME_DO_ACR.azurecr.io/NOME_DO_REPOSITORIO:latest

# ===============================
# 6️⃣ Limpeza local de imagens (opcional)
# ===============================
# Remover a imagem do Docker local
docker rmi NOME_DO_ACR.azurecr.io/NOME_DO_REPOSITORIO:latest

# Remover a imagem forçadamente
docker rmi -f NOME_DO_ACR.azurecr.io/NOME_DO_REPOSITORIO:latest

# ===============================
# 7️⃣ Criar ambiente para o Container App no Azure
# ===============================
az containerapp env create --name NOME_DO_AMBIENTE `
--resource-group NOME_DO_RESOURCE_GROUP `
--location LOCALIZACAO

# ===============================
# 1️⃣ Criar o Container App no Azure
# ===============================
# Cria o Container App apontando para a imagem no ACR
az containerapp create --name NOME_DO_APP `
    --resource-group NOME_DO_RESOURCE_GROUP `
    --environment NOME_DO_AMBIENTE `
    --image NOME_DO_ACR.azurecr.io/NOME_DO_REPOSITORIO:latest `
    --target-port 80 `
    --ingress external `
    --registry-username NOME_DO_ACR `
    --registry-password SUA_SENHA_DO_ACR `
    --registry-server NOME_DO_ACR.azurecr.io

# ===============================
# 2️⃣ Obter detalhes do Container App
# ===============================
# Obter detalhes resumidos do app específico
az containerapp show --name NOME_DO_APP --resource-group NOME_DO_RESOURCE_GROUP

# ===============================
# 3️⃣ Listar todos os Container Apps do Resource Group
# ===============================
az containerapp list --resource-group NOME_DO_RESOURCE_GROUP

# ===============================
# 4️⃣ Obter apenas a URL pública (FQDN) do Container App
# ===============================
az containerapp show --name NOME_DO_APP --resource-group NOME_DO_RESOURCE_GROUP --query properties.configuration.ingress.fqdn

# ===============================
# 5️⃣ Obter todos os detalhes completos do Container App em JSON
# ===============================
az containerapp show --name NOME_DO_APP --resource-group NOME_DO_RESOURCE_GROUP --output json