void main() {
  List<Produto> produtos = [];
  produtos.add(
    criarProduto(nome: "Mouse Gamer:King 4k PRO", preco: 320.00, quantidade: 5),
  );
  produtos.add(
    criarProduto(nome: "Monitor 144hz", preco: 1420.00, quantidade: 2),
  );
  produtos.add(
    criarProduto(nome: "Teclado Alloy Fps", preco: 750.00, quantidade: 3),
  );

  produtos.add(Produto.promocional("Caderno", 10.00));

  for (var produto in produtos) {
    double total = calcularTotal(produto);
    print("========== INFORMAÇÕES DO PRODUTO ===========");
    print("NOME: ${produto.nome}");
    print("PREÇO: ${produto.preco}");
    print("QUANTIDADE: ${produto.quantidade}");
    print("DESCRIÇÃO: ${produto.descricao ?? "Sem descrição"}");
    print("");
    print("Valor Total: R\$ ${calcularTotal(produto).toStringAsFixed(2)}");
    print("=============================================");

    if (total > 100) {
      print("PRODUTO CARO!");
    } else {
      print("PRODUTO ACESSÍVEL");
    }
    print("");
    print("=============================================");
  }

  double totalEstoque = calcularTotalGeral(produtos);

  print("VALOR TOTAL GERAL DO ESTOQUE: R\$ ${totalEstoque.toStringAsFixed(2)}");
}

class Produto {
  String nome;
  double preco;
  int quantidade;
  String? descricao;

  Produto(this.nome, this.preco, this.quantidade);

  Produto.promocional(this.nome, this.preco) : quantidade = 1;
}

double calcularTotal(Produto p) => p.preco * p.quantidade;

Produto criarProduto({
  required String nome,
  required double preco,
  int quantidade = 1,
  String? descricao,
}) {
  Produto produto = Produto(nome, preco, quantidade);
  produto.descricao = descricao;
  return produto;
}

double calcularTotalGeral(List<Produto> produtos) {
  double totalGeral = 0.0;

  for (Produto produto in produtos) {
    totalGeral += calcularTotal(produto);
  }

  return totalGeral;
}
