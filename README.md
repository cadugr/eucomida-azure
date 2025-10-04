# Infraestrutura Azure com Terraform 

Este projeto fornece uma solução baseada em Terraform para provisionar um cluster do Serviço de Kubernetes do Azure (AKS) e um Registro de Contêiner do Azure (ACR).

## 🎯 Objetivo

O principal objetivo deste projeto é automatizar a criação de uma infraestrutura completa e funcional no Azure, usando o Terraform como código. Isso inclui um registro de contêiner privado e um cluster Kubernetes pronto para implantar aplicativos.

## 📋 Pré-requisitos

Antes de começar, certifique-se de ter os seguintes pré-requisitos instalados e configurados:

*   **Conta do Azure:** Você precisa de uma conta do Azure com uma assinatura ativa. Você pode criar uma [conta gratuita](https://azure.microsoft.com/free/).
*   **Azure CLI:** A interface de linha de comando do Azure. Você pode baixar e instalar a partir [daqui](https://docs.microsoft.com/cli/azure/install-azure-cli).
*   **Terraform:** A ferramenta de infraestrutura como código. Você pode baixar e instalar a partir [daqui](https://www.terraform.io/downloads.html).
*   **Login no Azure:** Faça o login na sua conta do Azure usando a Azure CLI:
    ```bash
    az login
    ```
*   **Variável de Ambiente:** Defina a variável de ambiente `TF_VAR_az_subscription_id` com o ID da sua assinatura do Azure.

    *   **Unix/Linux/macOS:**
        ```bash
        export TF_VAR_az_subscription_id="your_subscription_id"
        ```
    *   **Windows (PowerShell):**
        ```powershell
        $env:TF_VAR_az_subscription_id="your_subscription_id"
        ```

## 📂 Estrutura do Projeto

O projeto está organizado da seguinte forma:

```bash
.
├── 📜 main.tf
├── 📜 acr.tf
├── 📜 aks.tf
├── 📜 network.tf
├── 📜 variables.tf
└── 📜 terraform.tfvars
```

*   `main.tf`: Arquivo principal que define o provedor do Azure e o grupo de recursos.
*   `acr.tf`: Define o Registro de Contêiner do Azure (ACR) e suas configurações.
*   `aks.tf`: Define o cluster do Serviço de Kubernetes do Azure (AKS), pools de nós e configurações relacionadas.
*   `network.tf`: Define a rede virtual, sub-redes e outros recursos de rede necessários para o cluster AKS.
*   `variables.tf`: Contém as definições de variáveis usadas no projeto.
*   `terraform.tfvars`: (Opcional) Onde você pode fornecer valores para as variáveis definidas em `variables.tf`. Este arquivo não deve ser versionado.

## 🚀 Como Executar

Para executar o projeto e criar a infraestrutura, siga estas etapas:

1.  **Inicialize o Terraform:**
    ```bash
    terraform init
    ```
    Este comando inicializa o diretório de trabalho do Terraform, baixando os provedores necessários.

2.  **Crie um Plano do Terraform:**
    ```bash
    terraform plan
    ```
    Este comando cria um plano de execução, mostrando os recursos que serão criados, modificados ou destruídos.

3.  **Aplique a Configuração do Terraform:**
    ```bash
    terraform apply
    ```
    Este comando aplica as alterações definidas no plano, criando efetivamente os recursos em sua assinatura do Azure. Você será solicitado a confirmar a ação antes que os recursos sejam criados.

## 💣 Removendo a Infraestrutura

Para remover toda a infraestrutura criada por este projeto, execute o seguinte comando:

```bash
terraform destroy
```

Este comando irá destruir todos os recursos que foram criados na sua assinatura do Azure, evitando custos desnecessários. Você será solicitado a confirmar a ação antes que os recursos sejam destruídos.

## 🔗 Referência do Projeto

Este projeto de infraestrutura foi construído para provisionar os recursos necessários para o projeto [eucomida](https://github.com/cadugr/eucomida).

---
