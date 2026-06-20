//Buscar pedidos entregues
db.pedidos.find({
   status: "ENTREGUE"
})

// Buscar pedidos acima de R$ 3.000
db.pedidos.find({
   valorTotal: { $gt: 3000 }
})

// Encontrar pedidos contendo notebooks
db.pedidos.find({
   "itens.categoria": "Notebook"
})

// Calcular faturamento total
db.pedidos.aggregate([
  {
    $group: {
      _id: null,
      faturamentoTotal: {
        $sum: "$valorTotal"
      }
    }
  }
])

//Faturamento por cliente
db.pedidos.aggregate([
  {
    $group: {
      _id: "$cliente.nome",
      total: {
        $sum: "$valorTotal"
      }
    }
  },
  {
    $sort: {
      total: -1
    }
  }
])