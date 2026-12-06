// sessão: o login grava e-mail, nome e prefeitura no sessionStorage.
// Sem eles, volta para o login. Devolve true quando a sessão é válida.
function validarSessao() {
    var email = sessionStorage.EMAIL_USUARIO;
    var nome = sessionStorage.NOME_USUARIO;
    var idPrefeitura = sessionStorage.ID_PREFEITURA;

    if (email == null || nome == null || idPrefeitura == null) {
        window.location = "../login.html";
        return false;
    }

    // nem toda página mostra o nome do usuário
    var b_usuario = document.getElementById("b_usuario");
    if (b_usuario) {
        b_usuario.innerHTML = nome;
    }
    return true;
}

function limparSessao() {
    sessionStorage.clear();
    window.location = "../login.html";
}

// carregamento (loading)
function aguardar() {
    var divAguardar = document.getElementById("div_aguardar");
    divAguardar.style.display = "flex";
}

function finalizarAguardar(texto) {
    var divAguardar = document.getElementById("div_aguardar");
    divAguardar.style.display = "none";

    var divErrosLogin = document.getElementById("div_erros_login");
    if (texto) {
        divErrosLogin.style.display = "flex";
        divErrosLogin.innerHTML = texto;
    }
}

