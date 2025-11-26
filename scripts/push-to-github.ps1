<#
Script para inicializar repositório Git e enviar para o GitHub.
- Executar no diretório do projeto (ex.: c:\Users\saras\projeto-automacao-cypress)
- Para executar: `powershell -ExecutionPolicy Bypass -File .\scripts\push-to-github.ps1`
#>

# detecta diretório do script e muda para o root do projeto
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
Set-Location $scriptDir
Set-Location ..
$projectRoot = Get-Location
Write-Host "Diretório do projeto: $projectRoot"

# checar se git existe
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Error "Git não está instalado ou não está no PATH. Instale Git antes de continuar. https://git-scm.com/downloads"
    exit 1
}

# obter URL remota padrão (se houver)
$defaultRemote = 'https://github.com/soariix/projeto-automacao-cypress-uninassau.git'
$inputRemote = Read-Host "Informe a URL do remoto (enter para usar: $defaultRemote)"
if ([string]::IsNullOrWhiteSpace($inputRemote)) { $remoteUrl = $defaultRemote } else { $remoteUrl = $inputRemote }

# inicializar repositório se necessário
if (-not (Test-Path .git)) {
    Write-Host "Inicializando repositório git..."
    git init
} else {
    Write-Host "Repositório git já inicializado."
}

# adicionar .gitignore (se não existir)
if (-not (Test-Path .gitignore)) {
    Write-Host "Aviso: .gitignore não encontrado no projeto. (Um .gitignore foi sugerido no repo local.)"
}

# adicionar remote origin ou atualizar
$hasOrigin = $false
try {
    $existing = git remote get-url origin 2>$null
    if ($existing) { $hasOrigin = $true }
} catch {
    $hasOrigin = $false
}

if (-not $hasOrigin) {
    Write-Host "Adicionando remote origin -> $remoteUrl"
    git remote add origin $remoteUrl
} else {
    Write-Host "Remote origin já existe: $existing"
    $choice = Read-Host "Deseja substituir a URL do origin por $remoteUrl ? (s/n)"
    if ($choice -match '^[sS]') {
        git remote set-url origin $remoteUrl
        Write-Host "Remote origin atualizado."
    } else {
        Write-Host "Mantendo remote origin atual."
    }
}

# adicionar e commitar
Write-Host "Adicionando arquivos ao stage..."
git add .

# tentar commitar normalmente, caso não haja mudanças cria um commit vazio para garantir histórico
try {
    git commit -m "Initial commit"
} catch {
    Write-Host "Nenhuma mudança para commitar — criando commit vazio 'Initial commit'"
    git commit --allow-empty -m "Initial commit"
}

# definir branch principal
try {
    git branch -M main
} catch {
    Write-Host "Falha ao renomear branch (talvez já esteja em main). Continuando..."
}

# push para remoto
Write-Host "Enviando (push) para origin main..."
try {
    git push -u origin main
    Write-Host "Push realizado com sucesso. Verifique o repositório no GitHub: $remoteUrl"
} catch {
    Write-Error "Falha no push. Verifique autenticação (use PAT para HTTPS ou configure SSH). Mensagem: $_"
    Write-Host "Se for HTTPS e pedir usuário/senha, use seu usuário GitHub e um Personal Access Token como senha (scopes: repo)."
    Write-Host "Para configurar SSH: https://docs.github.com/en/authentication/connecting-to-github-with-ssh"
    exit 1
}

Write-Host "Concluído."
